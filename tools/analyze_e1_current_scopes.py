#!/usr/bin/env python3
"""Enumerate current E1 binaries independently of any successful execution.

Raw denominators retain unobserved edges, IT blocks and unresolved transfers.
No missing observation is converted to a physical-validation pass or exclusion.
"""
import argparse
import bisect
import csv
import json
from pathlib import Path

from elftools.elf.elffile import ELFFile
from run_tfm_probe import ROOT, digest
from trustdrive_edge_coverage import Firmware, make_scope

BASE = ROOT / 'revision_artifacts/e1_current_20261017'


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def write_csv(path, rows):
    if not rows:
        path.write_text('')
        return
    with path.open('w', newline='') as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader(); writer.writerows(rows)


def decode(value):
    return value.decode('utf-8', errors='replace') if isinstance(value, bytes) else str(value)


class SourceLines:
    def __init__(self, path):
        self.intervals = []
        with path.open('rb') as stream:
            elf = ELFFile(stream)
            dwarf = elf.get_dwarf_info()
            for unit in dwarf.iter_CUs():
                program = dwarf.line_program_for_CU(unit)
                if program is None:
                    continue
                dirs = program['include_directory']
                files = program['file_entry']
                prev = None
                for entry in program.get_entries():
                    state = entry.state
                    if state is None:
                        continue
                    if prev is not None and state.address > prev.address:
                        file = files[prev.file - 1]
                        directory = decode(dirs[file.dir_index - 1]) if file.dir_index else ''
                        self.intervals.append((prev.address, state.address,
                                               str(Path(directory) / decode(file.name)), prev.line))
                    prev = None if state.end_sequence else state
        self.intervals.sort()
        self.starts = [row[0] for row in self.intervals]

    def at(self, pc):
        index = bisect.bisect_right(self.starts, pc) - 1
        if index >= 0:
            lo, hi, path, line = self.intervals[index]
            if lo <= pc < hi:
                return path, line
        return '', None


def verify_build(directory):
    build = json.loads((directory / 'build.json').read_text())
    if build['build_status'] != 'passed':
        raise ValueError('Build incomplete: ' + str(directory))
    for name, record in build['binaries'].items():
        if digest(directory / name) != record['sha256']:
            raise ValueError('Binary changed: ' + name)
    for name, expected in build['sources'].items():
        if digest(directory / 'sources' / name) != expected:
            raise ValueError('Build source changed: ' + name)
    identity = directory / 'sources/subject_identity.json'
    if identity.exists():
        for row in json.loads(identity.read_text())['implementation_files_copied_unchanged']:
            if (digest(directory / 'sources' / row['copy']) != row['sha256'] or
                    digest(ROOT / row['original']) != row['sha256']):
                raise ValueError('Archived implementation bytes changed')
    return build


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=BASE / 'binary_scopes')
    args = parser.parse_args()
    out = args.output.resolve(); out.mkdir(parents=True, exist_ok=False)
    subjects = []
    for row in json.loads((BASE / 'build_index.json').read_text()):
        directory = ROOT / row['build_directory']
        subjects.append((row['subject'], directory, 'tfm_s.elf', [
            ('read', ['tfm_sensor_read']), ('init', ['tfm_sensor_init'])]))
    for suffix in ('nrf', 'lpc'):
        matches = sorted((ROOT / 'revision_artifacts/extensions').glob('*_e1_current_native_' + suffix))
        if len(matches) != 1:
            raise ValueError('Select an unambiguous current native build')
        if suffix == 'nrf':
            gpio = ['gpio_nrfx_pin_configure', 'gpio_nrfx_port_toggle_bits']
            bus = ['i2c_nrfx_twim_transfer', 'nrfx_twim_1_irq_handler']
        else:
            gpio = ['gpio_mcux_lpc_configure', 'gpio_mcux_lpc_port_toggle_bits']
            bus = ['mcux_flexcomm_transfer', 'I2C_MasterTransferHandleIRQ',
                   'mcux_flexcomm_master_transfer_callback']
        subjects.append(('native_' + suffix, matches[0], 'zephyr.elf', [
            ('gpio_configure', ['e1_gpio_configure', gpio[0]]),
            ('gpio_toggle', ['e1_gpio_toggle', gpio[1]]),
            ('ov2640_configure', ['e1_camera_configure', 'ov2640_set_fmt'] + bus),
            ('ov2640_enqueue_api', ['e1_camera_enqueue_probe'])]))
    table, source_index = [], {}
    for name, directory, elf_name, transactions in subjects:
        build = verify_build(directory)
        elf = directory / elf_name
        fw, lines = Firmware(elf), SourceLines(elf)
        source_index[str(directory.relative_to(ROOT))] = dict(
            build_sha256=digest(directory / 'build.json'), elf_sha256=digest(elf),
            source_files=len(build['sources']), board=build['board'])
        for transaction, roots in transactions:
            spec = dict(name=name + '_' + transaction, entry=roots[0], functions=roots,
                        excluded_functions={}, indirect_targets={})
            selected, edges, unresolved = make_scope(fw, spec)
            owners = sorted({fw.owner(pc) for pc in selected if fw.owner(pc) is not None})
            return_sites = [pc for pc in selected if fw.owner(pc) == fw.resolve(roots[0])
                            and (fw.instructions[pc].mnemonic.split('.')[0] in ('bx', 'pop', 'ldmia'))]
            edge_rows = []
            for source, dest in sorted(edges):
                path, line = lines.at(source)
                insn = fw.instructions[source]
                edge_rows.append(dict(source=hex(source), destination=hex(dest),
                    function='/'.join(fw.functions[fw.owner(source)]['names']),
                    instruction=insn.mnemonic + ' ' + insn.op_str,
                    instruction_bytes=bytes(insn.bytes).hex(), source_file=path,
                    source_line=line, observation='not_collected_for_this_build'))
            summary = dict(subject=name, transaction=transaction, spec=spec,
                elf=str(elf.relative_to(ROOT)), elf_sha256=digest(elf),
                entry_address=hex(fw.resolve(roots[0])),
                possible_root_return_sites=[hex(pc) for pc in return_sites],
                sites=len({source for source, _ in edges}), outcomes=len(edges),
                included_functions=[fw.functions[a] for a in owners],
                unresolved_transfers=[dict(pc=hex(pc), function='/'.join(fw.functions[fw.owner(pc)]['names']),
                    instruction=fw.instructions[pc].mnemonic + ' ' + fw.instructions[pc].op_str)
                    for pc in sorted(unresolved)],
                it_blocks=[hex(pc) for pc in sorted(selected) if fw.instructions[pc].mnemonic.startswith('it')],
                edges=[[hex(a),hex(b)] for a,b in sorted(edges)],
                contract_exclusions=[], recorded_outcomes=None, symbolically_validated_outcomes=None,
                physically_witnessed_outcomes=None,
                method='Conservative direct-callee closure plus explicit listed native driver/ISR roots; unresolved dynamic targets retained.',
                scope_limits=['Conditional edges only; IT blocks separately reported.',
                    'IPC/kernel and dynamic callback continuations are not established by an unresolved transfer.',
                    'Native driver/ISR roots are declared separately; inclusion does not prove every caller-target mapping.',
                    'Static inventory alone proves no state feasibility, physical validation or runtime bound.'])
            prefix = name + '_' + transaction
            write_json(out / (prefix + '.json'), summary)
            write_csv(out / (prefix + '.csv'), edge_rows)
            table.append(dict(subject=name, transaction=transaction, board=build['board'],
                elf_sha256=digest(elf), branch_sites=summary['sites'], branch_outcomes=summary['outcomes'],
                unresolved_transfers=len(unresolved), it_blocks=len(summary['it_blocks']),
                excluded_outcomes=0, scope_json=str((out / (prefix + '.json')).relative_to(ROOT)),
                scope_sha256=digest(out / (prefix + '.json'))))
            print(prefix, summary['sites'], summary['outcomes'], 'unresolved',len(unresolved),flush=True)
    write_csv(out / 'scopes.csv', table)
    write_json(out / 'summary.json', dict(current_source_evaluation=True,
        submission_identity_required=False, builds=source_index, transactions=table,
        new_hardware_observations=0, whole_e1_complete=False, script_sha256=digest(Path(__file__))))


if __name__ == '__main__':
    main()
