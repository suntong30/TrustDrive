#!/usr/bin/env python3
"""Supplement paired GPIO traces with a declared register-level conformance oracle."""
import argparse
from collections import defaultdict
import json
from pathlib import Path
import struct

from gpio_campaign import ROOT, cases, save_json, summarize, write_csv
from trustdrive_edge_coverage import sha256

DRIVE_ENCODINGS = {0x000: 0, 0x100: 1, 0x200: 2, 0x300: 3,
                   0x002: 4, 0x202: 5, 0x006: 6, 0x106: 7}
INITIAL_PIN = {'pin': 28, 'pin_cnf': 2, 'out_bit': 0, 'dir_bit': 0}


def register_oracle(flags, preparation='reset'):
    """Backend callback semantics for the campaign's reset-seeded P0.28 cases.

    These mappings follow gpio_nrfx_pin_configure's mode dispatch and the Nordic
    PIN_CNF fields; this does not model arbitrary pin/GPIOTE state or public API
    argument validation. No hardware-dependent branch is declared infeasible.
    """
    if flags not in {row['flags'] for row in cases()}:
        raise ValueError('Flags are outside the declared register-oracle cases')
    initial = initial_pin(preparation)
    drive = DRIVE_ENCODINGS.get(flags & 0x306)
    if drive is None:
        return {'return_value': -22, 'after': initial}
    output = bool(flags & 0x20000)
    input_enabled = bool(flags & 0x10000)
    if preparation == 'task_output' and input_enabled and not output:
        return {'return_value': -22, 'after': initial}
    pull = 3 if flags & 0x10 else 1 if flags & 0x20 else 0
    out_bit = 1 if flags & 0x80000 else 0 if flags & 0x40000 else initial['out_bit']
    if not output and not input_enabled:
        pin_cnf = 2
    elif output:
        pin_cnf = 1 | (0 if input_enabled else 2) | (pull << 2) | (drive << 8)
    else:
        pin_cnf = pull << 2
    return {'return_value': 0,
            'after': {'pin': 28, 'pin_cnf': pin_cnf, 'out_bit': out_bit, 'dir_bit': int(output)}}


def initial_pin(preparation):
    if preparation not in ('reset', 'irq_disabled', 'output_high', 'task_output',
                            'input_handler', 'input_handler_shared'):
        raise ValueError('Unknown GPIO precondition')
    if preparation in ('output_high', 'task_output'):
        return dict(INITIAL_PIN, pin_cnf=3, out_bit=1, dir_bit=1)
    return dict(INITIAL_PIN, pin_cnf=2 if preparation == 'reset' else 12)


def resource_conformance(before, after, resources_before, resources_after, flags, preparation, verified):
    """Independent expected effects for the three declared extra-history cases."""
    if preparation not in ('task_output', 'input_handler', 'input_handler_shared'):
        return None
    if flags not in (0x60004, 0x10000, 0):
        raise ValueError('Extra resource oracle requires its declared three input cases')
    if not verified:
        return False
    expected = bytearray.fromhex(before['gpiote_control_block'])
    if len(expected) != 132:
        return False
    configurations = list(resources_before['gpiote_config'])
    if flags == 0:
        struct.pack_into('<H', expected, 16 + 2 * 28, 0)
        if preparation == 'task_output':
            original_flags = struct.unpack_from('<H', bytes.fromhex(before['gpiote_control_block']), 16 + 2 * 28)[0]
            channel = original_flags >> 13
            struct.pack_into('<I', expected, 0x74, struct.unpack_from('<I', expected, 0x74)[0] | (1 << channel))
            configurations[channel] = 0
        elif preparation == 'input_handler':
            struct.pack_into('<I', expected, 0, 0)
            struct.pack_into('<I', expected, 0x78, 1)
    expected_resources = dict(resources_before, gpiote_config=configurations)
    return after.get('gpiote_control_block') == expected.hex() and resources_after == expected_resources


def conformance(native, recorder, flags, preparation='reset'):
    expected = register_oracle(flags, preparation)
    initial_ok = native.get('before') == recorder.get('gpio_before') == initial_pin(preparation)
    if preparation != 'reset':
        initial_ok &= bool(native.get('preparation', {}).get('verified')
                           and recorder.get('gpio_preparation', {}).get('verified'))
    boundaries = recorder.get('boundaries', [])
    r0 = boundaries[-1]['r0'] if boundaries else None
    if r0 is not None and r0 >= 2**31:
        r0 -= 2**32
    result = {'precondition_met': initial_ok,
            'expected_return': expected['return_value'], 'expected_pin_cnf': expected['after']['pin_cnf'],
            'native_matches_register_oracle': initial_ok and native.get('return_value') == expected['return_value']
                and native.get('after') == expected['after'],
            'recorder_matches_register_oracle': initial_ok and r0 == expected['return_value']
                and recorder.get('gpio_after') == expected['after']}
    result['native_matches_resource_oracle'] = resource_conformance(
        native.get('software_before', {}), native.get('software_after', {}),
        native.get('resources_before', {}), native.get('resources_after', {}), flags, preparation, initial_ok)
    result['recorder_matches_resource_oracle'] = resource_conformance(
        recorder.get('gpio_software_before', {}), recorder.get('gpio_software_after', {}),
        recorder.get('gpio_resources_before', {}), recorder.get('gpio_resources_after', {}), flags, preparation, initial_ok)
    return result


def analyze(directory):
    summary = summarize(directory)
    plan = json.loads((directory / 'plan.json').read_text())
    preparation = plan.get('preparation', 'reset')
    baseline = ROOT / 'revision_artifacts/runs/20260909T180704Z'
    baseline_edges = set()
    baseline_sources = {}
    for path in sorted(baseline.glob('*/coverage.json')):
        data = json.loads(path.read_text())
        detail = data['details'][0]
        baseline_sources[str(path.relative_to(ROOT))] = sha256(path)
        baseline_edges.update(tuple(edge) for edge in detail['observed_edges'])
    rows = []
    for row in summary['rows']:
        location = directory / row['case']
        native = json.loads((location / 'native.json').read_text())
        manifest = location / 'recorder/capture_manifest.json'
        if row['status'] == 'compared' and manifest.is_file():
            result = conformance(native, json.loads(manifest.read_text()), int(row['flags'], 0), preparation)
        else:
            result = {'precondition_met': False, 'expected_return': register_oracle(int(row['flags'], 0), preparation)['return_value'],
                      'expected_pin_cnf': None, 'native_matches_register_oracle': False,
                      'recorder_matches_register_oracle': False,
                      'native_matches_resource_oracle': None, 'recorder_matches_resource_oracle': None}
        rows.append(dict(case=row['case'], flags=row['flags'], **result))
    import csv
    with (directory / 'branch_inventory.csv').open() as handle:
        branches = list(csv.DictReader(handle))
    by_function = defaultdict(lambda: {'static_edges': 0, 'old_observed_edges': 0,
                                        'new_observed_edges': 0, 'new_target_observed_edges': 0})
    newly_observed = []
    for branch in branches:
        group = by_function[branch['function']]
        edge = (branch['source'], branch['destination'])
        group['static_edges'] += 1
        group['old_observed_edges'] += edge in baseline_edges
        group['new_observed_edges'] += branch['recorder_observed'] == 'True'
        group['new_target_observed_edges'] += branch['target_observed'] == 'True'
        if edge not in baseline_edges and branch['recorder_observed'] == 'True':
            newly_observed.append(branch)
    functions = [dict(function=name, **counts) for name, counts in sorted(by_function.items())]
    report = {'paired_results': {key: value for key, value in summary.items() if key != 'rows'},
              'old_observed_edges': len(baseline_edges), 'additional_observed_edges': len(newly_observed),
              'baseline_sources_sha256': baseline_sources,
              'denominator_policy': 'Original ELF-bound 130-edge scope; zero exclusions added.',
              'input_coverage_not_symbolic_gain': True,
              'native_register_oracle_passed': sum(row['native_matches_register_oracle'] for row in rows),
              'recorder_register_oracle_passed': sum(row['recorder_matches_register_oracle'] for row in rows),
              'extra_resource_oracle_cases': len(rows) if preparation in ('task_output', 'input_handler', 'input_handler_shared') else 0,
              'native_resource_oracle_passed': sum(row['native_matches_resource_oracle'] is True for row in rows),
              'recorder_resource_oracle_passed': sum(row['recorder_matches_resource_oracle'] is True for row in rows),
              'register_oracle_cases': len(rows), 'function_coverage': functions,
              'notes': ['One target and recorder execution per declared case/repetition; no performance claims.',
                        'Native target is debug stepped, so these tests do not establish interrupt timing.',
                        'Backend arguments are injected after public API checks; this is not API fuzzing.',
                        'No synthesis/deployment or hardware-dependent symbolic-path completeness claim.']}
    write_csv(directory / 'register_conformance.csv', rows)
    write_csv(directory / 'function_coverage.csv', functions)
    write_csv(directory / 'additional_edges.csv', newly_observed)
    save_json(directory / 'analysis.json', report)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    result = analyze(args.directory)
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
