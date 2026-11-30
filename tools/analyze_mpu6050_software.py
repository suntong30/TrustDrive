#!/usr/bin/env python3
"""Report software-only gains separately from a rechecked physical campaign."""
import argparse
import csv
import json
from pathlib import Path

from concolic import mpu_revision as mpu
from concolic.mpu_software_fault import EVIDENCE_CLASS, SPECS, output_oracle
from analyze_mpu6050_campaign import analyze as analyze_physical
from audit_gpio_contract import binary_checks, exclusion_map
from audit_mpu6050_contract import RULES, classify, counts, expanded_rules
from check_mpu6050_connection import PROJECT, ELF_HASH, BIN_HASH
from run_mpu6050_revision import check_capture
from summarize_revision import describe, write_csv, write_json
from trustdrive_edge_coverage import Firmware, execution_stream, make_scope, observe_edges, report, sha256


def fault_phase_edges(stream, states, fault, allowed, terminal):
    matches = [i for i, state in enumerate(states) if state == fault.get('backing_state_at_arm')]
    entries = [i for i, (_, pc) in enumerate(stream) if pc == mpu.IRQ]
    if len(matches) != 1 or len(entries) != len(states):
        raise ValueError('Cannot align the injected phase with the recorded ISR entries')
    ordinal = matches[0]
    edges, starts, ends, active = observe_edges(stream[entries[ordinal]:], mpu.IRQ,
                                               {mpu.EXIT}, allowed, terminal)
    if starts != 1 or ends != 1 or active:
        raise ValueError('Injected phase did not reach the transaction exit')
    return edges, ordinal


def inspect_pair(location, case, scope):
    native = json.loads((location / 'native.json').read_text())
    manifest = json.loads((location / 'recorder/capture_manifest.json').read_text())
    capture = check_capture(location / 'recorder')
    coverage = report(PROJECT / 'zephyr.elf', scope, location / 'recorder')
    edges = {tuple(int(p, 0) for p in edge) for edge in coverage['details'][0]['observed_edges']}
    ends = [row for row in manifest['boundaries'] if row['name'] == 'recorder_end']
    drain = manifest.get('twim_irq_drain', [])
    recorder = output_oracle(case, manifest['mpu_before'], manifest['mpu_after'],
        mpu.signed(ends[-1]['r0']), manifest['mpu_driver_result'], manifest.get('software_fault', {}),
        drain[-1] if drain else {})
    native_oracle = output_oracle(case, native['before'], native['after'], native['return_value'],
        native['driver_result'], native.get('software_fault', {}), native.get('backing_pending_at_exit', {}))
    native_edges = {tuple(int(p, 0) for p in edge) for edge in native.get('branch_witnesses', [])}
    required = set(SPECS[case]['edges'])
    source_pcs = {a for a, _ in required}
    allowed = edges | {tuple(int(p, 0) for p in e) for e in coverage['details'][0]['unobserved_edges']}
    with (location / 'recorder/qemu_err.txt').open() as handle:
        stream = execution_stream(handle)
    phase_edges, ordinal = fault_phase_edges(stream, manifest['mpu_hardware_events'],
        manifest['software_fault'], allowed, int(manifest['terminal_pc'], 0))
    native_states = native.get('hardware_events', [])
    native_phase = [i for i, state in enumerate(native_states)
                    if state == native.get('software_fault', {}).get('backing_state_at_arm')]
    checks = {
        'identities_verified': native.get('hardware_image_verified') is True and
            native.get('elf_sha256') == ELF_HASH and native.get('binary_sha256') == BIN_HASH and
            ((native.get('cpuid', 0) >> 4) & 0xfff) == 0xd21 and capture['identity_verified'],
        'explicit_evidence_class': native.get('evidence_class') == EVIDENCE_CLASS and
            manifest.get('evidence_class') == EVIDENCE_CLASS,
        'native_oracle': native.get('complete') is True and native_oracle['passed'],
        'recorder_oracle': recorder['passed'],
        'same_injection_log': native.get('software_fault', {}).get('events') ==
                              manifest.get('software_fault', {}).get('events'),
        'same_fault_phase': native_phase == [ordinal] and ordinal == SPECS[case]['transfer_type'],
        'required_native_and_recorder_edges': native_edges == required and
            required <= edges and {edge for edge in phase_edges if edge[0] in source_pcs} == required,
        'bounded_irq_drain': bool(drain) and len(drain) <= 8 and not drain[-1]['pending'],
        'recording_complete': capture['recording_complete'] and capture['recording_failures'] == 0 and
            coverage['rows'][0]['execution_status'] == 'completed' and
            coverage['whole_capture_validation']['recording_failures'] == 0,
    }
    return dict(checks, passed=all(checks.values()), native_return=native['return_value'],
                recorder_return=mpu.signed(ends[-1]['r0']), driver_result=hex(manifest['mpu_driver_result']),
                observed_edges=len(edges), fault_isr_ordinal=ordinal + 1,
                fault_phase_witnesses=[[hex(a), hex(b)] for a, b in sorted(phase_edges)
                                      if a in source_pcs], evidence_class=EVIDENCE_CLASS), coverage


def analyze(directory):
    output = directory / 'analysis'
    output.mkdir(exist_ok=True)
    plan = json.loads((directory / 'plan.json').read_text())
    if plan.get('evidence_class') != EVIDENCE_CLASS:
        raise ValueError('This analyzer only accepts explicit software-injection campaigns')
    if (sha256(directory / 'scope.json') != plan['scope_sha256'] or
            sha256(PROJECT / 'zephyr.elf') != ELF_HASH or sha256(PROJECT / 'zephyr.bin') != BIN_HASH):
        raise ValueError('Pinned scope/image mismatch')
    for name, digest in plan['source_sha256'].items():
        if sha256(directory / 'sources' / name) != digest:
            raise ValueError('Archived source mismatch: ' + name)
    runs = json.loads((directory / 'results.json').read_text())
    wanted = {(case, repeat) for case in plan['cases'] for repeat in range(1, plan['repeat'] + 1)}
    actual = [(row['case'], row['repeat']) for row in runs]
    if len(set(actual)) != len(actual) or not set(actual) <= wanted:
        raise ValueError('Duplicate or unexpected runs')
    rows, software_edges, by_case = [], set(), {}
    for run in runs:
        location = directory / ('%s-r%02d' % (run['case'], run['repeat']))
        check, coverage = inspect_pair(location, run['case'], directory / 'scope.json')
        if coverage != json.loads((location / 'coverage.json').read_text()):
            raise ValueError('Recomputed software coverage mismatch')
        edges = {tuple(int(p, 0) for p in e) for e in coverage['details'][0]['observed_edges']}
        if check['passed']:
            software_edges.update(edges)
        by_case.setdefault(run['case'], []).append(edges)
        rows.append(dict(check, case=run['case'], repeat=run['repeat'],
            native_host_s=run['native']['instrumented_host_elapsed_s'],
            recorder_host_s=run['recorder']['host_elapsed_s']))
    write_csv(output / 'pair_checks.csv', rows)
    recorded_pass = all(r.get('passed') is True for r in runs) and not plan.get('error')
    complete = (set(actual) == wanted and recorded_pass and all(r['passed'] for r in rows)
                and plan['original_flash_restored'])

    baseline = Path(plan['physical_baseline'])
    if sha256(baseline / 'scope.json') != plan['scope_sha256']:
        raise ValueError('Physical and software scopes differ')
    physical_result = analyze_physical(baseline, output / 'physical_baseline_recheck')
    if not physical_result['all_pairs_passed']:
        raise ValueError('Physical baseline failed independent recheck')
    with (output / 'physical_baseline_recheck/branch_inventory.csv').open() as handle:
        physical_edges = {(int(r['source'], 0), int(r['destination'], 0))
                          for r in csv.DictReader(handle) if r['observed'] == 'True'}
    firmware = Firmware(PROJECT / 'zephyr.elf')
    spec = json.loads((directory / 'scope.json').read_text())['transactions'][0]
    selected, allowed, unresolved = make_scope(firmware, spec)
    rules = json.loads((directory / 'sources/mpu6050_contract_audit_rules.json').read_text())
    binary_checks(PROJECT / 'zephyr.elf', rules)
    excluded = exclusion_map(expanded_rules(rules, firmware, allowed, selected), allowed)
    physical_audit = classify(allowed, physical_edges, excluded, firmware)
    # An incomplete campaign can be inspected, but must not publish a combined gain.
    combined = physical_edges | software_edges if complete else physical_edges
    combined_audit = classify(allowed, combined, excluded, firmware)
    for row in combined_audit:
        edge = (int(row['source'], 0), int(row['destination'], 0))
        row.update(physical_campaign_observed=edge in physical_edges,
                   software_injection_observed=edge in software_edges,
                   new_software_only=edge in software_edges - physical_edges,
                   evidence_label='both' if edge in physical_edges & software_edges else
                       'physical_campaign_only' if edge in physical_edges else
                       'software_injection_only' if edge in software_edges else 'not_observed')
    write_csv(output / 'edge_inventory.csv', combined_audit)
    write_csv(output / 'new_software_edges.csv', [r for r in combined_audit if r['new_software_only']])
    write_csv(output / 'remaining_driver_edges.csv', [r for r in combined_audit
        if r['layer'] == 'transaction_driver' and r['audit_status'] == 'unobserved_not_excluded'])
    def layers(audit):
        return dict(counts(audit), layers={layer: counts([r for r in audit if r['layer'] == layer])
                    for layer in ('transaction_driver', 'shared_support')})
    summary = dict(evidence_class=EVIDENCE_CLASS, all_pairs_passed=complete, pairs=len(rows),
        recorded_campaign_passed=recorded_pass, rechecked_pairs_passed=all(r['passed'] for r in rows),
        physical_baseline=str(baseline), raw_scope_unchanged=True, physical_fault_coverage_increased=False,
        physical_campaign=layers(physical_audit), combined_under_fault_model=layers(combined_audit),
        new_software_only_edges=len(software_edges - physical_edges) if complete else 0,
        hardware_infeasibility_proven=False, symbolic_coverage_measured=False, generated_service_tested=False,
        native_witness_note='Native CPU also receives software substitutions; not physical fault validation.',
        unresolved_indirect_sites=[hex(pc) for pc in sorted(unresolved)], by_case={},
        source_directory=str(directory), analysis_script_sha256=sha256(Path(__file__)),
        plan_sha256=sha256(directory / 'plan.json'), results_sha256=sha256(directory / 'results.json'))
    for case in plan['cases']:
        group = [r for r in rows if r['case'] == case]
        summary['by_case'][case] = dict(n=len(group), passed=sum(r['passed'] for r in group),
            identical_recorder_edge_sets=bool(by_case.get(case)) and
                all(e == by_case[case][0] for e in by_case[case]),
            observed_edge_count=describe(r['observed_edges'] for r in group),
            native_instrumented_host_s=describe(r['native_host_s'] for r in group),
            recorder_instrumented_host_s=describe(r['recorder_host_s'] for r in group))
    write_json(output / 'summary.json', summary)
    return summary


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    result = analyze(args.directory.resolve())
    print(json.dumps(result, indent=2, sort_keys=True))
    raise SystemExit(int(not result['all_pairs_passed']))
