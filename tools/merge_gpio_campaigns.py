#!/usr/bin/env python3
"""Merge declared completed GPIO campaigns without changing the edge scope."""
import argparse
from collections import defaultdict
import csv
import json
from pathlib import Path

from analyze_gpio_campaign import analyze
from gpio_campaign import ROOT, save_json, write_csv
from trustdrive_edge_coverage import sha256

OBSERVATIONS = ('recorder_observed', 'target_observed', 'paired_agreement_observed')


def cpu_identity(manifest):
    cpus = tuple(manifest.get(key) for key in ('qemu_cpuid', 'hardware_cpuid'))
    if any(not isinstance(value, int) or ((value >> 4) & 0xfff) != 0xd21 for value in cpus):
        raise ValueError('Combined post-fix evidence requires measured M33 CPUIDs')
    digest = manifest.get('qemu_sha256')
    if not isinstance(digest, str) or len(digest) != 64:
        raise ValueError('QEMU binary identity is missing')
    return cpus + (digest,)


def inventory(rows):
    result = {}
    for row in rows:
        edge = (int(row['source'], 0), int(row['destination'], 0))
        if edge in result or row['exclusion'] != 'none':
            raise ValueError('Duplicate or excluded edge in campaign inventory')
        if any(row[field] not in ('True', 'False') for field in OBSERVATIONS):
            raise ValueError('Ambiguous edge observation')
        result[edge] = row
    return result


def merge_inventories(all_rows):
    inputs = [inventory(rows) for rows in all_rows]
    if not inputs or not inputs[0]:
        raise ValueError('No edge scope')
    if any(set(rows) != set(inputs[0]) for rows in inputs[1:]):
        raise ValueError('Campaign denominators differ')
    merged = []
    for edge in sorted(inputs[0]):
        rows = [data[edge] for data in inputs]
        first = rows[0]
        if any((row['function'], row['instruction']) != (first['function'], first['instruction'])
               for row in rows[1:]):
            raise ValueError('Campaign instruction metadata differs')
        result = dict(first)
        result.update({field: any(row[field] == 'True' for row in rows) for field in OBSERVATIONS})
        merged.append(result)
    return merged


def merge(directories, output):
    directories = [directory.resolve() for directory in directories]
    if len(set(directories)) != len(directories):
        raise ValueError('A campaign was supplied more than once')
    plans, branch_sets, datasets, repetition_rows, cpu_identities = [], [], [], [], set()
    for directory in directories:
        plan = json.loads((directory / 'plan.json').read_text())
        results = json.loads((directory / 'results.json').read_text())
        if not results['restored'] or len(results['cases']) != len(plan['cases']):
            raise ValueError('Campaign is still incomplete or restoration is unverified')
        if results['cases'] and [(row['name'], row['flags']) for row in results['cases']] != [
                (row['name'], row['flags']) for row in plan['cases']]:
            raise ValueError('Attempted cases do not match the declared plan')
        for name, digest in plan.get('source_archive_sha256', {}).items():
            if sha256(directory / 'sources' / name) != digest:
                raise ValueError('Campaign source archive identity mismatch')
        analysis = analyze(directory)
        summary = analysis['paired_results']
        plans.append(plan)
        with (directory / 'branch_inventory.csv').open() as handle:
            branch_sets.append(list(csv.DictReader(handle)))
        datasets.append({
            'directory': str(directory.relative_to(ROOT)), 'preparation': plan.get('preparation', 'reset'),
            'planned_pairs': len(plan['cases']), 'fully_agreeing_pairs': summary['fully_agreeing_cases'],
            'native_register_oracle_passed': analysis['native_register_oracle_passed'],
            'recorder_register_oracle_passed': analysis['recorder_register_oracle_passed'],
            'extra_resource_oracle_cases': analysis['extra_resource_oracle_cases'],
            'native_resource_oracle_passed': analysis['native_resource_oracle_passed'],
            'recorder_resource_oracle_passed': analysis['recorder_resource_oracle_passed'],
            'static_edges': summary['static_edges'], 'recorder_edges': summary['recorder_union_edges'],
            'paired_agreement_edges': summary['paired_agreement_union_edges'],
            'coverage_pct': summary['recorder_coverage_pct'],
            'agreement_fields': summary['agreement_fields'],
            'plan_sha256': sha256(directory / 'plan.json'),
            'analysis_sha256': sha256(directory / 'analysis.json')})
        by_input = defaultdict(list)
        rows = json.loads((directory / 'summary.json').read_text())['rows']
        datasets[-1]['successful_returns'] = sum(row['status'] == 'compared' and row['native_return'] == 0 for row in rows)
        datasets[-1]['matched_error_returns'] = sum(row['status'] == 'compared' and row['same_return']
                                                   and row['native_return'] < 0 for row in rows)
        for row in rows:
            by_input[row['flags']].append(row)
        for flags, grouped in sorted(by_input.items()):
            signatures = set()
            for row in grouped:
                path = directory / row['case'] / 'comparison.json'
                if row['status'] == 'compared' and path.is_file():
                    manifest = json.loads((path.parent / 'recorder/capture_manifest.json').read_text())
                    cpu_identities.add(cpu_identity(manifest))
                    comparison = json.loads(path.read_text())
                    native = json.loads((path.parent / 'native.json').read_text())
                    signatures.add(json.dumps({'edges': comparison['target_sequence'],
                                               'return': native['return_value'], 'after': native['after']}, sort_keys=True))
            repetition_rows.append({
                'dataset': directory.name, 'preparation': plan.get('preparation', 'reset'),
                'flags': flags, 'attempts': len(grouped),
                'fully_agreeing': sum(row['status'] == 'compared' and
                                     all(row[field] for field in summary['agreement_fields']) for row in grouped),
                'distinct_native_branch_return_pin_outcomes': len(signatures)})
    if len({(plan['elf_sha256'], plan['scope_sha256'], plan['serial']) for plan in plans}) != 1:
        raise ValueError('Campaign ELF, scope, or board differs')
    if len(cpu_identities) != 1:
        raise ValueError('Campaigns differ in actual CPU identity or QEMU executable')
    branches = merge_inventories(branch_sets)
    functions = defaultdict(lambda: dict(static_edges=0, recorder_edges=0, target_edges=0, paired_edges=0))
    for row in branches:
        counts = functions[row['function']]
        counts['static_edges'] += 1
        for field, key in zip(OBSERVATIONS, ('recorder_edges', 'target_edges', 'paired_edges')):
            counts[key] += row[field]
    observed = sum(row['recorder_observed'] for row in branches)
    observed_set = {(int(row['source'], 0), int(row['destination'], 0)) for row in branches if row['recorder_observed']}
    baseline_edges = set()
    for relative, digest in analysis['baseline_sources_sha256'].items():
        path = ROOT / relative
        if sha256(path) != digest:
            raise ValueError('Baseline evidence changed during analysis')
        baseline = json.loads(path.read_text())
        baseline_edges.update((int(source, 0), int(destination, 0))
                              for source, destination in baseline['details'][0]['observed_edges'])
    first = inventory(branch_sets[0])
    added_to_first = [row for row in branches if row['recorder_observed']
                      and first[(int(row['source'], 0), int(row['destination'], 0))]['recorder_observed'] == 'False']
    output.mkdir(parents=True, exist_ok=True)
    report = {
        'datasets': datasets, 'static_edges': len(branches), 'recorder_union_edges': observed,
        'target_union_edges': sum(row['target_observed'] for row in branches),
        'paired_agreement_union_edges': sum(row['paired_agreement_observed'] for row in branches),
        'coverage_pct': 100 * observed / len(branches), 'unobserved_edges': len(branches) - observed,
        'planned_pairs': sum(row['planned_pairs'] for row in datasets),
        'fully_agreeing_pairs': sum(row['fully_agreeing_pairs'] for row in datasets),
        'distinct_input_state_combinations': len({(plan.get('preparation', 'reset'), case['flags'])
                                                 for plan in plans for case in plan['cases']}),
        'successful_returns': sum(row['successful_returns'] for row in datasets),
        'matched_error_returns': sum(row['matched_error_returns'] for row in datasets),
        'native_register_oracle_passed': sum(row['native_register_oracle_passed'] for row in datasets),
        'recorder_register_oracle_passed': sum(row['recorder_register_oracle_passed'] for row in datasets),
        'extra_resource_oracle_cases': sum(row['extra_resource_oracle_cases'] for row in datasets),
        'native_resource_oracle_passed': sum(row['native_resource_oracle_passed'] for row in datasets),
        'recorder_resource_oracle_passed': sum(row['recorder_resource_oracle_passed'] for row in datasets),
        'denominator_changed': False, 'exclusions_added': 0,
        'original_recorder_symbolic_gain': None, 'generated_driver_deployment': 'not_tested',
        'hardware_oracle_validated_symbolic_branch_edges': None,
        'original_flash_restored_all_campaigns': True,
        'baseline_comparison': {'observed_edges': len(baseline_edges),
                                'retained_edges': len(baseline_edges & observed_set),
                                'additional_edges': len(observed_set - baseline_edges),
                                'baseline_edges_not_observed': len(baseline_edges - observed_set),
                                'sources_sha256': analysis['baseline_sources_sha256']},
        'additional_edges_vs_first_campaign': len(added_to_first),
        'cpu_identity': dict(zip(('qemu_cpuid', 'hardware_cpuid', 'qemu_sha256'), next(iter(cpu_identities)))),
        'analysis_source_sha256': {path.name: sha256(path) for path in
                                  [Path(__file__), ROOT / 'tools/analyze_gpio_campaign.py',
                                   ROOT / 'tools/gpio_campaign.py', ROOT / 'tools/trustdrive_edge_coverage.py']},
        'notes': ['Expanded callback inputs and physical initial states, not symbolic exploration gain.',
                  'Prepared-state and reset-state campaigns have distinct, explicitly recorded preconditions.',
                  'Comparison criteria are listed per campaign; only actually captured fields are scored.',
                  'Debug-stepped physical traces do not establish native timing or interrupt race behavior.',
                  'Input cases and branch observations are not independent samples of deployment reliability.']}
    write_csv(output / 'branch_inventory.csv', branches)
    write_csv(output / 'additional_edges_vs_first_campaign.csv', added_to_first)
    write_csv(output / 'function_coverage.csv', [dict(function=name, **counts) for name, counts in sorted(functions.items())])
    write_csv(output / 'repeatability.csv', repetition_rows)
    save_json(output / 'summary.json', report)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directories', nargs='+', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    print(json.dumps(merge(args.directories, args.output), indent=2))


if __name__ == '__main__':
    main()
