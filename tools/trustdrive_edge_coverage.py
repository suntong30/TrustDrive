#!/usr/bin/env python3
"""Conditional edges in an explicit ELF scope from single-step QEMU execution.

Translation-only logs are rejected. Counts describe the instrumented recorder,
not physical CPU coverage, symbolic feasibility, or successful TF-M synthesis.
"""
import argparse
import csv
import hashlib
import json
import re
from pathlib import Path

import capstone
from capstone.arm import ARM_OP_IMM, ARM_REG_LR, ARM_REG_PC
from elftools.elf.elffile import ELFFile

CONDITIONS = {"beq", "bne", "bcs", "bcc", "bhs", "blo", "bmi", "bpl",
              "bvs", "bvc", "bhi", "bls", "bge", "blt", "bgt", "ble", "cbz", "cbnz"}


def number(value):
    return int(value, 0) if isinstance(value, str) else int(value)


def sha256(path):
    digest = hashlib.sha256()
    with open(str(path), "rb") as handle:
        for data in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(data)
    return digest.hexdigest()


class Firmware:
    def __init__(self, path):
        self.functions = {}
        self.instructions = {}
        self.predicated = set()
        self.decode_gaps = []
        with open(str(path), "rb") as handle:
            elf = ELFFile(handle)
            if elf['e_machine'] != 'EM_ARM':
                raise ValueError("Only ARM ELF images are supported")
            table = elf.get_section_by_name('.symtab')
            if table is None:
                raise ValueError("An ELF symbol table is required")
            symbols = list(table.iter_symbols())
            for sym in symbols:
                if sym['st_info']['type'] == 'STT_FUNC' and sym['st_size']:
                    addr = sym['st_value'] & ~1
                    self.functions.setdefault(addr, {
                        'names': [], 'start': addr, 'end': addr + sym['st_size']})
                    self.functions[addr]['names'].append(sym.name)
            for index, section in enumerate(elf.iter_sections()):
                if not section['sh_flags'] & 4 or not section['sh_size']:
                    continue
                start = section['sh_addr']
                stop = start + section['sh_size']
                mappings = sorted({(s['st_value'], s.name[:2]) for s in symbols
                                   if s['st_shndx'] == index
                                   and s.name[:2] in {'$t', '$a', '$d'}})
                if not mappings or mappings[0][0] != start:
                    raise ValueError("Missing ARM mapping symbols for " + section.name)
                mappings.append((stop, '$d'))
                data = section.data()
                for (lo, mode), (hi, _) in zip(mappings, mappings[1:]):
                    if mode == '$d':
                        continue
                    decoder = capstone.Cs(capstone.CS_ARCH_ARM,
                                          capstone.CS_MODE_THUMB | capstone.CS_MODE_MCLASS if mode == '$t'
                                          else capstone.CS_MODE_ARM)
                    decoder.detail = True
                    remaining_it = 0
                    decoded_end = lo
                    for insn in decoder.disasm(data[lo-start:hi-start], lo):
                        decoded_end = insn.address + insn.size
                        self.instructions[insn.address] = insn
                        if remaining_it:
                            self.predicated.add(insn.address)
                            remaining_it -= 1
                        if insn.mnemonic.startswith('it'):
                            remaining_it = len(insn.mnemonic) - 1
                    if decoded_end != hi:
                        self.decode_gaps.append((decoded_end, hi))

    def resolve(self, value):
        if isinstance(value, int) or value.startswith('0x'):
            return number(value) & ~1
        if '@' in value:
            name, addr = value.rsplit('@', 1)
            addr = number(addr) & ~1
            if name not in self.functions.get(addr, {}).get('names', []):
                raise ValueError("Symbol/address mismatch: " + value)
            return addr
        matches = [addr for addr, f in self.functions.items() if value in f['names']]
        if len(matches) != 1:
            raise ValueError("Missing/ambiguous symbol; use name@0xaddr: " + value)
        return matches[0]

    def owner(self, pc):
        for addr, function in self.functions.items():
            if addr <= pc < function['end']:
                return addr
        return None


def base(insn):
    return insn.mnemonic.split('.')[0]


def target(insn):
    if insn.operands and insn.operands[-1].type == ARM_OP_IMM:
        return insn.operands[-1].imm & ~1
    return None


def is_return(insn):
    return (base(insn) == 'bx' and insn.operands[0].reg == ARM_REG_LR or
            base(insn) in {'pop', 'ldm', 'ldmia'} and
            any(op.reg == ARM_REG_PC for op in insn.operands))


def make_scope(firmware, spec):
    """Conservative function closure, independent of dynamic observations."""
    selected = set()
    for lo, hi in spec.get('ranges', []):
        lo, hi = number(lo), number(hi)
        if any(a < hi and lo < b for a, b in firmware.decode_gaps):
            raise ValueError("Undecoded code in requested range %#x..%#x" % (lo, hi))
        selected.update(pc for pc in firmware.instructions if lo <= pc < hi)
    pending = [firmware.resolve(s) for s in spec.get('functions', [])]
    overrides = {number(pc): [firmware.resolve(s) for s in targets]
                 for pc, targets in spec.get('indirect_targets', {}).items()}
    excluded = {firmware.resolve(s) for s in spec.get('excluded_functions', {})}
    processed = set()
    expanded = set()
    unresolved = set()
    while pending or selected - processed:
        while pending:
            start = pending.pop()
            if start in excluded or start in expanded:
                continue
            expanded.add(start)
            function = firmware.functions.get(start)
            if function is None:
                raise ValueError("No function at %#x" % start)
            if any(a < function['end'] and start < b for a, b in firmware.decode_gaps):
                raise ValueError("Undecoded instructions in " + '/'.join(function['names']))
            selected.update(pc for pc in firmware.instructions
                            if start <= pc < function['end'])
        for pc in list(selected - processed):
            processed.add(pc)
            insn = firmware.instructions[pc]
            name = base(insn)
            dest = target(insn)
            if name in {'bl', 'blx', 'b'} or name in CONDITIONS:
                if dest is not None:
                    owner = firmware.owner(dest)
                    if owner != firmware.owner(pc):
                        if owner is None:
                            unresolved.add(pc)
                        elif owner not in excluded:
                            pending.append(owner)
                elif not is_return(insn):
                    if pc in overrides:
                        pending.extend(overrides[pc])
                    else:
                        unresolved.add(pc)
            elif (insn.group(capstone.CS_GRP_JUMP) or name in {'tbb', 'tbh'}) and not is_return(insn):
                if pc in overrides:
                    pending.extend(overrides[pc])
                else:
                    unresolved.add(pc)
    if not selected:
        raise ValueError("Empty scope")
    edges = set()
    for pc in selected:
        insn = firmware.instructions[pc]
        if base(insn) in CONDITIONS and pc not in firmware.predicated:
            dest = target(insn)
            if dest is None:
                unresolved.add(pc)
            else:
                edges.update({(pc, dest), (pc, pc + insn.size)})
    return selected, edges, unresolved


TRACE = re.compile(r'^Trace (\d+): (\S+) \[([0-9a-fA-F]+)/([0-9a-fA-F]+)/(0x[0-9a-fA-F]+|[0-9]+)\]')
ASM = re.compile(r'^0x([0-9a-fA-F]+):')


def execution_stream(lines):
    """One instruction per TB; stopped-before-execution and empty TBs are barriers."""
    translations = {}
    pointers = {}
    assembly = None
    data_directive = False
    invalid_sources = {}
    dispatches = []
    trace_count = 0
    for line in lines:
        line = line.strip()
        if line.startswith('IN:'):
            assembly = []
            data_directive = False
            continue
        match = ASM.match(line)
        if match and assembly is not None:
            assembly.append(int(match.group(1), 16))
            data_directive |= bool(re.search(r'\.(byte|short|word)\b', line))
            continue
        match = TRACE.match(line)
        if match:
            trace_count += 1
            cpu, pointer, _, pc, flags = match.groups()
            pc = int(pc, 16)
            if assembly is not None:
                if assembly:
                    translations[assembly[0]] = tuple(assembly)
                    if assembly[0] != pc:
                        raise ValueError("Translation/dispatch mismatch at %#x" % pc)
                    pointers[pointer] = tuple(assembly)
                else:
                    pointers[pointer] = ()
                invalid_sources[pointer] = data_directive
                assembly = None
            code = pointers.get(pointer, translations.get(pc))
            if code is None:
                raise ValueError("Dispatch without disassembly at %#x" % pc)
            if len(code) > 1:
                if invalid_sources.get(pointer):
                    # Old QEMU disassembly can print one unknown Thumb-2 word as
                    # two halfwords. Treat the entire dispatch as a barrier.
                    dispatches.append((int(cpu), None))
                    continue
                raise ValueError("Multi-instruction TB: enable TRUSTDRIVE_EDGE_TRACE=1")
            if code and code[0] != pc:
                raise ValueError("Reused TB pointer without matching disassembly at %#x" % pc)
            dispatches.append((int(cpu), pc if code else None))
            if invalid_sources.get(pointer):
                # A debugger breakpoint may arrive here without executing the instruction.
                dispatches.append((int(cpu), None))
        elif line.startswith('Stopped execution of TB chain before'):
            if dispatches:
                dispatches[-1] = (dispatches[-1][0], None)
    if not trace_count:
        raise ValueError("No execution trace: in_asm-only logs are NOT coverage evidence")
    return dispatches


def observe_edges(stream, entry, exits, allowed, terminal=None):
    active = False
    previous = None
    observed = set()
    completed = 0
    entries = 0
    if terminal is not None:
        stream = list(stream) + [(0, terminal)]
    for cpu, pc in stream:
        if pc == entry and not active:
            active = True
            entries += 1
        if active and previous is not None and pc is not None:
            prior_cpu, prior_pc = previous
            if cpu == prior_cpu and (prior_pc, pc) in allowed:
                observed.add((prior_pc, pc))
        if active and pc in exits:
            completed += 1
            active = False
        previous = (cpu, pc) if active and pc is not None else None
    return observed, entries, completed, active


def read_trace(path):
    with open(str(path)) as handle:
        return [json.loads(line) for line in handle if line.strip()]


def validation_summary(records):
    checks = [r for r in records if r.get('kind') == 'validate_status']
    return {
        'predicate_checks': len(checks),
        'predicate_passes': sum(r.get('ok') is True for r in checks),
        'predicate_failures': sum(r.get('ok') is False for r in checks),
        'predicate_io_errors': sum(r.get('ok') is None for r in checks),
        'fallback_reads_succeeded': sum(r.get('kind') == 'mmio_read_result'
                                      and 'fallback' in (r.get('reason') or '')
                                      and r.get('backend') == 'hardware' for r in records),
        # Existing symbolic records lack source edges and validation lineage.
        'symbolic_edges': None,
        'hardware_validated_branch_edges': None,
        'recording_failures': sum(r.get('kind') in {'recording_failure', 'read_default_zero',
                                  'control_validation_hardware_fallback_failed'} for r in records),
    }


def transaction_records(records, selected, window):
    """Attribute shared callees using per-peripheral transaction boundary events."""
    if window is None:
        return None
    active = set()
    result = []
    for record in records:
        peripheral = record.get('peripheral_base')
        if record.get('kind') == 'stats':
            reason = record.get('reason')
            if reason == window['start_reason']:
                active.add(peripheral)
            elif reason in window['end_reasons']:
                active.discard(peripheral)
        if (peripheral in active and isinstance(record.get('pc'), int)
                and record['pc'] & ~1 in selected):
            result.append(record)
    return result


def report(elf, spec_path, run_dir):
    firmware = Firmware(elf)
    spec_file = json.loads(spec_path.read_text())
    if spec_file.get('elf_sha256') != sha256(elf):
        raise ValueError("Scope was defined for a different ELF")
    manifest = json.loads((run_dir / 'capture_manifest.json').read_text())
    if not manifest.get('recording_complete') or not manifest.get('edge_trace'):
        raise ValueError("A completed, instrumented capture manifest is required")
    if not manifest.get('hardware_image_verified'):
        raise ValueError("Physical flash identity was not verified for this capture")
    if manifest.get('elf_sha256') != sha256(elf):
        raise ValueError("Recorded image and scope ELF mismatch")
    with (run_dir / 'qemu_err.txt').open() as handle:
        stream = execution_stream(handle)
    records = read_trace(run_dir / 'trustdrive_trace.jsonl')
    rows, details = [], []
    for spec in spec_file['transactions']:
        selected, allowed, unresolved = make_scope(firmware, spec)
        entry = number(spec['entry'])
        exits = {number(pc) for pc in spec['exits']}
        observed, entries, completed, active = observe_edges(
            stream, entry, exits, allowed, number(manifest['terminal_pc']))
        local_records = transaction_records(records, selected, spec.get('trace_window'))
        row = {
            'transaction': spec['name'], 'run': str(run_dir),
            'static_conditional_edges': len(allowed),
            'executed_conditional_edges': len(observed),
            'unobserved_conditional_edges': len(allowed - observed),
            'conditional_edge_coverage_pct': round(100 * len(observed) / len(allowed), 2)
                                             if allowed else None,
            'unresolved_indirect_sites': len(unresolved),
            'it_blocks_not_in_edge_metric': sum(base(firmware.instructions[pc]).startswith('it')
                                                for pc in selected),
            'recorded_entries': entries, 'completed_executions': completed,
            'capture_incomplete': active or entries != completed,
            'execution_status': 'incomplete' if active or entries != completed
                                else 'completed' if completed else 'not_reached',
            'synthesis_status': 'not_tested', 'deployment_status': 'not_tested',
        }
        row.update(validation_summary(local_records) if local_records is not None else
                   {key: None for key in validation_summary([])})
        rows.append(row)
        details.append({
            'transaction': spec['name'], 'specification': spec,
            'instructions': ['0x%x' % pc for pc in sorted(selected)],
            'observed_edges': [[hex(a), hex(b)] for a, b in sorted(observed)],
            'unobserved_edges': [[hex(a), hex(b)] for a, b in sorted(allowed - observed)],
            'unresolved_sites': [hex(pc) for pc in sorted(unresolved)],
        })
    return {'method': 'single-instruction-dispatch-edges-v4-mclass', 'elf_sha256': sha256(elf),
            'scope_sha256': sha256(spec_path), 'qemu_log_sha256': sha256(run_dir / 'qemu_err.txt'),
            'mmio_log_sha256': sha256(run_dir / 'trustdrive_trace.jsonl'),
            'manifest_sha256': sha256(run_dir / 'capture_manifest.json'),
            'whole_capture_validation': validation_summary(records),
            'rows': rows, 'details': details,
            'limitations': ['Conditional direct branches only; IT predicates and indirect targets are separate.',
                            'Conservative static function closure, not all feasible paths.',
                            'Hardware predicate checks are NOT branch-validation counts.',
                            'Snapshot-seeded recorder execution, NOT deployed secure-driver execution.']}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--elf', type=Path, required=True)
    parser.add_argument('--scope', type=Path, required=True)
    parser.add_argument('--run-dir', type=Path, required=True)
    parser.add_argument('--json', type=Path)
    parser.add_argument('--csv', type=Path)
    args = parser.parse_args()
    try:
        result = report(args.elf, args.scope, args.run_dir)
    except (ValueError, OSError, KeyError) as error:
        parser.exit(2, 'Coverage rejected: %s\n' % error)
    if args.json:
        args.json.parent.mkdir(parents=True, exist_ok=True)
        args.json.write_text(json.dumps(result, indent=2, sort_keys=True) + '\n')
    if args.csv:
        args.csv.parent.mkdir(parents=True, exist_ok=True)
        with args.csv.open('w', newline='') as handle:
            writer = csv.DictWriter(handle, fieldnames=list(result['rows'][0]))
            writer.writeheader()
            writer.writerows(result['rows'])
    print(json.dumps(result['rows'], indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
