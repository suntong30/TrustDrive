#!/usr/bin/env python3
"""Link bounded candidate windows to physical predicates and a fixed ELF edge.

This intentionally does not treat every predicate as a validated path, or every
lookahead state as a distinct covered branch. Only the selected one-branch
window, its full-word validation, actual execution and native witness are linked.
"""
import argparse
import json
from pathlib import Path
import shutil

from check_mpu6050_connection import PROJECT, ELF_HASH
from run_tfm_probe import ROOT, digest
from summarize_revision import describe, write_csv, write_json
from trustdrive_edge_coverage import Firmware, CONDITIONS, base, target, report


def selected_edge(firmware, events):
    paths = [e['path'] for e in events if e['kind'] == 'symbolic_path']
    if not paths:
        return None
    if len(paths) != 1:
        raise ValueError('Multiple path results in one window')
    addresses = [int(item, 16) & ~1 for item in paths[0] if item.startswith('0x')]
    if len(addresses) != 2:
        raise ValueError('Only a one-branch window is supported by this evidence mapper')
    pc, destination = addresses
    for _ in range(16):
        insn = firmware.instructions[pc]
        if base(insn) in CONDITIONS:
            if destination not in (target(insn), pc + insn.size):
                raise ValueError('Candidate successor does not match ELF instruction')
            return (hex(pc), hex(destination))
        if base(insn) in ('b', 'bl', 'blx', 'bx', 'pop'):
            raise ValueError('Unresolved control flow before candidate branch')
        pc += insn.size
    raise ValueError('No conditional branch in bounded window')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    campaign = args.campaign.resolve()
    manifest = json.loads((campaign / 'manifest.json').read_text())
    if (not manifest['restored'] or not all(run['passed'] for run in manifest['runs']) or
            len(manifest['runs']) != manifest['repeats'] * len(manifest['cases'])):
        raise ValueError('Incomplete campaign')
    if digest(PROJECT / 'zephyr.elf') != manifest['elf_sha256'] or manifest['elf_sha256'] != ELF_HASH:
        raise ValueError('Fixed ELF mismatch')
    if digest(campaign / 'scope.json') != manifest['scope_sha256']:
        raise ValueError('Scope mismatch')
    for name, expected in manifest['sources'].items():
        if digest(campaign / 'sources' / name) != expected:
            raise ValueError('Archived source mismatch: ' + name)
    firmware = Firmware(PROJECT / 'zephyr.elf')
    windows, case_rows, union, selected, validated = [], [], set(), set(), set()
    for run in manifest['runs']:
        directory = campaign / ('%s-r%02d' % (run['case'], run['repeat']))
        recording = directory / 'recorder'
        trace = recording / 'trustdrive_trace.jsonl'
        if digest(trace) != run['recorder']['trace_sha256']:
            raise ValueError('Trace hash mismatch')
        coverage = report(PROJECT / 'zephyr.elf', campaign / 'scope.json', recording)
        if coverage != json.loads((directory / 'coverage.json').read_text()):
            raise ValueError('Coverage recomputation differs')
        observed = {tuple(e) for e in coverage['details'][0]['observed_edges']}
        native = {tuple(e) for e in run['native'].get('branch_witnesses', [])}
        union.update(observed)
        events = [json.loads(line) for line in trace.read_text().splitlines()]
        starts = [i for i,e in enumerate(events) if e['kind'] == 'symbolic_input'] + [len(events)]
        current_rows = []
        for number, (lo, hi) in enumerate(zip(starts, starts[1:]), 1):
            group = events[lo:hi]
            edge = selected_edge(firmware, group)
            predicates = [e for e in group if e['kind'] == 'validate_status']
            candidates = [e for e in group if e['kind'] == 'symbolic_read']
            limits = [e for e in group if e['kind'] == 'symbolic_window_limit']
            if len(predicates) > 1 or len(candidates) > 1 or len(limits) > 1:
                raise ValueError('Ambiguous window lineage')
            if predicates and (not candidates or predicates[0]['addr'] != candidates[0]['addr'] or
                               predicates[0]['pc'] != candidates[0]['pc'] or
                               predicates[0]['expected'] != candidates[0]['value']):
                raise ValueError('Predicate/candidate lineage mismatch')
            passed = bool(predicates and predicates[0]['ok'] is True)
            if passed and predicates[0]['mask'] != 0xffffffff:
                raise ValueError('This campaign requires full-word validation')
            if candidates and not predicates:
                raise ValueError('Candidate lacks physical predicate check')
            if not candidates and not limits:
                raise ValueError('Unclassified unfinished window')
            linked = bool(passed and edge and edge in observed and edge in native)
            if passed and not linked:
                raise ValueError('Passed predicate lacks executed-edge/native witness linkage')
            if edge:
                selected.add(edge)
            if linked:
                validated.add(edge)
            row = dict(window_id='%s/%d' % (directory.name, number), case=run['case'], repeat=run['repeat'],
                trace_begin_index=lo, trace_end_index_exclusive=hi, read_pc=hex(group[0]['pc'] & ~1),
                register=hex(group[0]['addr']), selected_edge=list(edge) if edge else None,
                candidate_value=candidates[0]['value'] if candidates else None,
                physical_validation=predicates[0] if predicates else None,
                budget_limit=limits[0] if limits else None,
                result='validated_observation_and_edge' if linked else 'rejected_candidate' if candidates else 'budget_hardware_fallback',
                candidate_edge_executed=bool(edge in observed) if edge else False,
                native_edge_witness=bool(edge in native) if edge else False)
            windows.append(row); current_rows.append(row)
        case_rows.append(dict(case=run['case'], repeat=run['repeat'], paired_oracle_passed=True,
            windows=len(current_rows), candidates=sum(r['candidate_value'] is not None for r in current_rows),
            validated=sum(r['result']=='validated_observation_and_edge' for r in current_rows),
            rejected=sum(r['result']=='rejected_candidate' for r in current_rows),
            budget_fallbacks=sum(r['result']=='budget_hardware_fallback' for r in current_rows),
            recording_elapsed_s=run['recorder']['host_elapsed_s'], observed_edges=len(observed)))
    previous = set()
    for path in (ROOT / 'revision_artifacts/mpu6050_campaign/20261016T063229Z').glob('*/coverage.json'):
        data = json.loads(path.read_text())
        if data['elf_sha256'] != manifest['elf_sha256'] or data['scope_sha256'] != manifest['scope_sha256']:
            raise ValueError('Prior physical scope differs')
        previous.update(tuple(e) for e in data['details'][0]['observed_edges'])
    if len(previous) != 135:
        raise ValueError('Prior physical union must be verified before claiming a coverage delta')
    args.output.mkdir(parents=True, exist_ok=False)
    result = dict(campaign=str(campaign.relative_to(ROOT)), manifest_sha256=digest(campaign / 'manifest.json'),
        pairs=len(case_rows), all_passed=True, restored=True, windows=len(windows),
        candidates=sum(r['candidates'] for r in case_rows), validated_observations=sum(r['validated'] for r in case_rows),
        rejected_candidates=sum(r['rejected'] for r in case_rows), budget_fallbacks=sum(r['budget_fallbacks'] for r in case_rows),
        selected_candidate_edges=sorted(selected), physically_validated_executed_native_witnessed_edges=sorted(validated),
        actual_observed_edges=len(union), previous_raw_coverage=[len(previous),344],
        combined_raw_coverage=[len(previous|union),344], new_edges=sorted(union-previous),
        recording_seconds_by_case={name:describe([r['recording_elapsed_s'] for r in case_rows if r['case']==name])
                                   for name in manifest['cases']},
        limitations=['Full-word equality plus the linked immediate branch is not whole-path feasibility.',
                     'Only ERRORSRC at one fixed read site; other controls and five prior hardware-dependent gaps remain unvalidated.',
                     'The time limit is cooperative with per-solver timeout, not a hard real-time host deadline.',
                     'Physical error states are induced by the case setup; symbolic exploration does not force arbitrary device states.',
                     'Candidate values are not device output bytes. The IRQ token deployment uses its separate normal capture.'])
    write_json(args.output / 'summary.json', result)
    write_json(args.output / 'windows.json', windows)
    write_csv(args.output / 'cases.csv', case_rows)
    write_csv(args.output / 'windows.csv', [dict(window_id=r['window_id'],case=r['case'],repeat=r['repeat'],
        read_pc=r['read_pc'],register=r['register'],selected_edge=r['selected_edge'],candidate_value=r['candidate_value'],
        hardware_values=[o['hardware'] for o in r['physical_validation']['observations']] if r['physical_validation'] else [],
        attempts=r['physical_validation']['attempts'] if r['physical_validation'] else 0,
        result=r['result'],native_edge_witness=r['native_edge_witness']) for r in windows])
    shutil.copy2(str(Path(__file__)), str(args.output / Path(__file__).name))
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
