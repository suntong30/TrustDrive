#!/usr/bin/env python3
"""Recheck paired MPU artifacts, critical error decisions, and repeat variance."""
import argparse
import json
from pathlib import Path

from concolic import mpu_revision as mpu
from check_mpu6050_connection import PROJECT, ELF_HASH, BIN_HASH
from mpu6050_campaign import recorder_result
from summarize_revision import describe, write_csv, write_json
from trustdrive_edge_coverage import Firmware, make_scope, report, sha256


def completion_checks(case, native, rec, manifest):
    drain = manifest.get('twim_irq_drain', [])
    events = manifest.get('mpu_hardware_events', [])
    completed = mpu.driver_completion_matches(case, native.get('driver_result'), rec.get('driver_result'),
        native.get('state_preparation'), manifest.get('mpu_state_preparation'))
    if case == 'irq_timeout':
        deliveries = manifest.get('physical_rtc_deliveries', [])
        real_rtc = bool(deliveries) and all(
            d.get('overflow') and d.get('enabled', 0) & 2 or
            any(event and d.get('enabled', 0) & (1 << (16+i))
                for i, event in enumerate(d.get('compare_events', []))) for d in deliveries)
        prepared_masks = [native.get('fault_setup', {}), manifest.get('mpu_fault_setup', {})]
        masks_match = all(p.get('after_nvic_enable', 0) & (1 << 21)
                          and not p.get('after_nvic_enable', 0) & (1 << 9) for p in prepared_masks)
        return {'driver_completion_matches': completed,
                'context_verified': manifest.get('mpu_context_restore', {}).get('verified') is True,
                'irq_masked': masks_match and manifest.get('twim_irq_intentionally_masked') is True and not drain,
                'real_rtc_delivered': real_rtc}
    if case == 'held_busy':
        failures = manifest.get('twim_start_failures', [])
        return {'driver_completion_matches': completed,
                'no_irq_for_rejected_start': not drain and not events and not native['hardware_events'],
                'start_rejected_before_wait': len(failures) == 1 and failures[0]['return_value'] == -16
                    and not failures[0]['pending']['pending']}
    return {
        'driver_completion_matches': completed,
        'bounded_irq_drain_recorded': bool(drain and len(drain) == len(events) and len(drain) <= 8),
        'no_enabled_pending_irq_at_exit': bool(drain and not drain[-1]['pending']),
        'nack_stop_followup_executed': (case not in ('address_nack', 'receive_nack') or
            any(item['pending'] and item['enabled'] & 2 and item['events']['stopped'] for item in drain)),
    }


def analyze(directory, output=None):
    directory = directory.resolve()
    output = directory / 'analysis' if output is None else output
    output.mkdir(exist_ok=True)
    plan = json.loads((directory / 'plan.json').read_text())
    if plan['scope_sha256'] != sha256(directory / 'scope.json'):
        raise ValueError('Scope hash mismatch')
    if sha256(PROJECT / 'zephyr.elf') != ELF_HASH or sha256(PROJECT / 'zephyr.bin') != BIN_HASH:
        raise ValueError('Firmware hash mismatch')
    for name, digest in plan['source_sha256'].items():
        if sha256(directory / 'sources' / name) != digest:
            raise ValueError('Archived source hash mismatch: ' + name)
    firmware = Firmware(PROJECT / 'zephyr.elf')
    _, allowed, unresolved = make_scope(firmware, plan['scope']['transactions'][0])
    runs = json.loads((directory / 'results.json').read_text())
    expected_pairs = {(case, repeat) for case in plan['cases'] for repeat in range(1, plan['repeat'] + 1)}
    actual_pairs = [(run['case'], run['repeat']) for run in runs]
    if len(set(actual_pairs)) != len(actual_pairs) or not set(actual_pairs) <= expected_pairs:
        raise ValueError('Duplicate or unplanned case/repetition')
    rows, observed, normal, case_sets = [], set(), set(), {}
    witnesses = []
    for run in runs:
        location = directory / ('%s-r%02d' % (run['case'], run['repeat']))
        native = json.loads((location / 'native.json').read_text())
        rec = recorder_result(location / 'recorder', run['case'])
        manifest = json.loads((location / 'recorder/capture_manifest.json').read_text())
        if manifest.get('software_fault'):
            raise ValueError('Software-injected captures cannot enter the physical-fault analysis')
        completion = completion_checks(run['case'], native, rec, manifest)
        fresh = report(PROJECT / 'zephyr.elf', directory / 'scope.json', location / 'recorder')
        original = json.loads((location / 'coverage.json').read_text())
        if fresh != original:
            raise ValueError('Recomputed coverage differs from archived result')
        edges = {tuple(int(pc, 0) for pc in edge) for edge in fresh['details'][0]['observed_edges']}
        if not edges <= allowed:
            raise ValueError('Unexpected edge outside scope')
        native_pass = (native['complete'] and native['hardware_image_verified']
            and native['elf_sha256'] == ELF_HASH and native['binary_sha256'] == BIN_HASH
            and (native['cpuid'] >> 4) & 0xfff == 0xd21
            and mpu.output_oracle(run['case'], native['before'], native['after'],
                native['return_value'], native['payloads'], native['hardware_events'])['passed'])
        sample_edge = (0x69da, 0x69dc if run['case'] == 'normal' else 0x6a1a)
        i2c_error_edge = ((0x24e6, 0x24e8) if run['case'] == 'irq_timeout' else
                         (0x24d8, 0x24f2) if run['case'] == 'held_busy' else
                          (0x2510, 0x2512 if run['case'] == 'normal' else 0x24ee))
        decisions_pass = (sample_edge in edges and i2c_error_edge in edges
                          and (0x24e6, 0x250a) in edges and (0x24e6, 0x24e8) not in edges)
        if run['case'] == 'held_busy':
            decisions_pass = (sample_edge in edges and i2c_error_edge in edges
                and (0x3db0, 0x3db2) in edges and (0x25e0, 0x25e2) in edges
                and not any(source == 0x24e6 for source, _ in edges))
        if run['case'] == 'irq_timeout':
            decisions_pass = sample_edge in edges and i2c_error_edge in edges and (0x24d8, 0x24da) in edges
        if run['case'] in ('address_nack', 'receive_nack', 'coalesced_nack'):
            decisions_pass &= (0x417c, 0x4214) in edges and (0x23de, 0x23f2) in edges
        if run['case'] == 'coalesced_nack':
            decisions_pass &= (0x40c6, 0x4102) in edges
        if run['case'] == 'short_rx':
            decisions_pass &= (0x6ec6, 0x6ec8) in edges and (0x23e4, 0x23fa) in edges
        native_edges = {tuple(int(pc, 0) for pc in edge) for edge in native.get('branch_witnesses', [])}
        wanted_sources = set(mpu.NATIVE_EDGE_TARGETS[run['case']])
        branch_witnesses_pass = (not plan.get('native_branch_witnesses_required') or
            {a for a, _ in native_edges} == wanted_sources and native_edges <= edges and
            native_edges == {edge for edge in edges if edge[0] in wanted_sources})
        for source, destination in sorted(native_edges):
            witnesses.append({'case': run['case'], 'repeat': run['repeat'],
                'source': hex(source), 'destination': hex(destination),
                'recorder_observed_same_edge': (source, destination) in edges})
        passed = bool(native_pass and rec['oracle']['passed'] and decisions_pass
                      and branch_witnesses_pass
                      and all(completion.values())
                      and fresh['rows'][0]['execution_status'] == 'completed'
                      and fresh['whole_capture_validation']['recording_failures'] == 0)
        rows.append({'case': run['case'], 'repeat': run['repeat'], 'passed': passed,
                     'native_return': native['return_value'], 'recorder_return': rec['return_value'],
                     'native_driver_result': hex(native.get('driver_result', 0)),
                     'recorder_driver_result': hex(rec.get('driver_result') or 0),
                     'driver_completion_matches': completion['driver_completion_matches'],
                     'irq_drain_passed': all(completion.values()),
                     'selected_native_branch_witnesses': len(native_edges),
                     'selected_native_branches_match': branch_witnesses_pass,
                     'sample_edge': '%#x->%#x' % sample_edge,
                     'i2c_result_edge': '%#x->%#x' % i2c_error_edge,
                     'semaphore_timeout_edge_absent': (0x24e6, 0x24e8) not in edges,
                     'observed_conditional_edges': len(edges),
                     'symbolic_predicate_checks': fresh['whole_capture_validation']['predicate_checks'],
                     'host_recorder_s': run['recorder']['host_elapsed_s']})
        observed.update(edges)
        case_sets.setdefault(run['case'], []).append(edges)
        if run['case'] == 'normal':
            normal.update(edges)
    write_csv(output / 'pair_checks.csv', rows)
    write_csv(output / 'native_edge_witnesses.csv', witnesses)
    inventory, functions = [], []
    for address, function in sorted(firmware.functions.items()):
        local = {edge for edge in allowed if firmware.owner(edge[0]) == address}
        if not local:
            continue
        functions.append({'function': '/'.join(function['names']), 'start': hex(address),
                          'total_edges': len(local), 'normal_observed': len(local & normal),
                          'observed_edges': len(local & observed)})
        for source, destination in sorted(local):
            inventory.append({'function': '/'.join(function['names']), 'function_start': hex(address),
                              'source': hex(source), 'destination': hex(destination),
                              'observed': (source, destination) in observed,
                              'normal_observed': (source, destination) in normal})
    write_csv(output / 'function_coverage.csv', functions)
    write_csv(output / 'branch_inventory.csv', inventory)
    result = {'all_pairs_passed': bool(set(actual_pairs) == expected_pairs and all(r['passed'] for r in rows)
                                      and plan['original_flash_restored']),
              'oracle_version': ('physical-fault-completion-native-edge-witness-v3'
                                 if plan.get('native_branch_witnesses_required') else
                                 'return-payload-physical-fault-driver-completion-irq-drain-v2'),
              'analysis_script_sha256': sha256(Path(__file__)),
              'coverage_script_sha256': sha256(Path(__file__).with_name('trustdrive_edge_coverage.py')),
              'plan_sha256': sha256(directory / 'plan.json'),
              'results_sha256': sha256(directory / 'results.json'),
              'pairs': len(rows), 'conditional_edges': len(allowed), 'observed_edges': len(observed),
              'selected_native_branch_witnesses_required': plan.get('native_branch_witnesses_required', False),
              'selected_native_branch_observations': len(witnesses),
              'selected_native_unique_edges': len({(w['source'], w['destination']) for w in witnesses}),
              'native_coverage_scope': 'Selected critical branches only; not a whole-transaction native trace.',
              'unobserved_edges': len(allowed - observed), 'raw_coverage_pct': 100*len(observed)/len(allowed),
              'normal_edges': len(normal), 'additional_error_case_edges': len(observed-normal),
              'contract_exclusions': 0, 'unresolved_indirect_sites': len(unresolved),
              'sample_fetch_function_only': next(f for f in functions if f['start'] == '0x69b8'),
              'by_case': {}, 'native_edges_measured': False, 'symbolic_branch_validation_measured': False,
              'generated_service_tested': False}
    for case in plan['cases']:
        group = [r for r in rows if r['case'] == case]
        result['by_case'][case] = {'native_and_recorder_oracle_passes': sum(r['passed'] for r in group),
            'n': len(group), 'identical_recorder_edge_sets': bool(case_sets.get(case)) and
                all(s == case_sets[case][0] for s in case_sets[case]),
            'instrumented_recorder_seconds': describe(r['host_recorder_s'] for r in group),
            'observed_edge_count': describe(r['observed_conditional_edges'] for r in group),
            'warning': 'Instrumented offline recording, not service performance.'}
    write_json(output / 'summary.json', result)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    result = analyze(args.directory)
    print(json.dumps(result, indent=2, sort_keys=True))
    return int(not result['all_pairs_passed'])


if __name__ == '__main__':
    raise SystemExit(main())
