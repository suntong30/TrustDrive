#!/usr/bin/env python3
"""Separate fixed-argument exclusions from still-unobserved MPU control edges."""
import argparse
from collections import Counter
import csv
import json
from pathlib import Path
import shutil

from analyze_mpu6050_campaign import analyze
from audit_gpio_contract import binary_checks, exclusion_map
from check_mpu6050_connection import PROJECT
from run_tfm_probe import ROOT
from summarize_revision import write_csv, write_json
from trustdrive_edge_coverage import Firmware, base, make_scope, number, sha256, target

RULES = ROOT / 'revision_artifacts/mpu6050_contract_audit_rules.json'
DRIVER_FUNCTIONS = {
    'mpu6050_sample_fetch', 'i2c_nrfx_twim_transfer', 'i2c_nrfx_twim_msg_transfer',
    'nrfx_twim_xfer', 'nrfx_twim_1_irq_handler', 'event_handler',
    'xfer_completeness_check', '__nrfy_internal_twim_event_handle.isra.0',
}


def expanded_rules(rules, firmware, allowed, selected):
    result = json.loads(json.dumps(rules))
    for rule in result['rules']:
        additions = set()
        for lo, hi in rule.get('unreachable_ranges', []):
            additions.update(edge for edge in allowed if number(lo) <= edge[0] < number(hi))
        for name in rule.get('unreachable_functions', []):
            owner = firmware.resolve(name)
            callers = {pc for pc in selected if base(firmware.instructions[pc]) in ('bl', 'b')
                       and target(firmware.instructions[pc]) == owner}
            if name != 'memcpy' or callers != {0x24aa, 0x2536}:
                raise ValueError('Unreachable-callee audit has unreviewed callers: ' + name)
            additions.update(edge for edge in allowed if firmware.owner(edge[0]) == owner)
        rule['edges'].extend([[hex(a), hex(b)] for a, b in sorted(additions)])
    exclusion_map(result, allowed)
    return result


def classify(allowed, observed, excluded, firmware):
    if not observed <= allowed:
        raise ValueError('Observation outside the unchanged raw scope')
    if observed & set(excluded):
        raise ValueError('Observed edge contradicts manual exclusion')
    rows = []
    for source, destination in sorted(allowed):
        edge = (source, destination)
        owner = firmware.owner(source)
        names = firmware.functions[owner]['names']
        rule = excluded.get(edge)
        status = ('contract_excluded_manual_audit' if rule else
                  'recorder_observed' if edge in observed else 'unobserved_not_excluded')
        rows.append({'source': hex(source), 'destination': hex(destination),
                     'function': '/'.join(names), 'function_start': hex(owner),
                     'layer': 'transaction_driver' if set(names) & DRIVER_FUNCTIONS else 'shared_support',
                     'raw_observed': edge in observed, 'audit_status': status,
                     'rule_id': rule['id'] if rule else '', 'reason': rule['reason'] if rule else ''})
    return rows


def counts(rows):
    statuses = Counter(row['audit_status'] for row in rows)
    excluded = statuses['contract_excluded_manual_audit']
    observed = statuses['recorder_observed']
    retained = len(rows) - excluded
    return {'raw_edges': len(rows), 'observed_edges': observed,
            'contract_excluded_manual_audit': excluded, 'retained_conservative_edges': retained,
            'unobserved_not_excluded': statuses['unobserved_not_excluded'],
            'raw_coverage_pct': 100 * observed / len(rows) if rows else None,
            'conditional_coverage_pct': 100 * observed / retained if retained else None}


def audit(directory, output, rules_path=RULES):
    directory = directory.resolve()
    rules = json.loads(rules_path.read_text())
    if sha256(PROJECT / 'zephyr.elf') != rules['elf_sha256'] or sha256(directory / 'scope.json') != rules['scope_sha256']:
        raise ValueError('Contract applies only to its pinned ELF and unchanged scope')
    checked = binary_checks(PROJECT / 'zephyr.elf', rules)
    analysis = analyze(directory)
    if not analysis['all_pairs_passed']:
        raise ValueError('Contract audit requires complete v2 hardware-oracle campaign')
    firmware = Firmware(PROJECT / 'zephyr.elf')
    spec = json.loads((directory / 'scope.json').read_text())['transactions'][0]
    selected, allowed, unresolved = make_scope(firmware, spec)
    full_rules = expanded_rules(rules, firmware, allowed, selected)
    excluded = exclusion_map(full_rules, allowed)
    with (directory / 'analysis/branch_inventory.csv').open() as handle:
        inventory = list(csv.DictReader(handle))
    if len(inventory) != len(allowed) or {(number(r['source']), number(r['destination'])) for r in inventory} != allowed:
        raise ValueError('Independent raw inventory mismatch')
    if any(r['observed'] not in ('True', 'False') for r in inventory):
        raise ValueError('Ambiguous observation status')
    observed = {(number(r['source']), number(r['destination'])) for r in inventory if r['observed'] == 'True'}
    rows = classify(allowed, observed, excluded, firmware)
    anchors = []
    for rule in full_rules['rules']:
        for address in rule['evidence_pcs']:
            pc = number(address)
            if pc not in firmware.instructions:
                raise ValueError('Missing instruction anchor: ' + address)
            insn = firmware.instructions[pc]
            anchors.append({'rule': rule['id'], 'pc': hex(pc), 'bytes': bytes(insn.bytes).hex(),
                            'instruction': insn.mnemonic + ' ' + insn.op_str})
    summary = dict(counts(rows), method=rules['method'], contract_id=rules['contract_id'],
                   assumptions=rules['assumptions'], raw_scope_unchanged=True, binary_checks=checked,
                   layers={name: counts([r for r in rows if r['layer'] == name])
                           for name in ('transaction_driver', 'shared_support')},
                   unresolved_indirect_sites=[hex(pc) for pc in sorted(unresolved)],
                   native_edges_measured=False, symbolic_coverage_measured=False,
                   hardware_infeasibility_proven=False, generated_runtime_guards_verified=False,
                   all_retained_edges_proven_reachable=False,
                   rules_sha256=sha256(rules_path), script_sha256=sha256(Path(__file__)),
                   scope_sha256=sha256(directory / 'scope.json'), elf_sha256=sha256(PROJECT / 'zephyr.elf'),
                   analysis_sha256=sha256(directory / 'analysis/summary.json'),
                   raw_source_directory=str(directory))
    summary['per_rule_counts'] = dict(Counter(r['rule_id'] for r in rows if r['rule_id']))
    output.mkdir(parents=True, exist_ok=True)
    write_json(output / 'summary.json', summary)
    write_json(output / 'rules.json', full_rules)
    write_csv(output / 'edge_audit.csv', rows)
    write_csv(output / 'unresolved_edges.csv', [r for r in rows if r['audit_status'] == 'unobserved_not_excluded'])
    write_csv(output / 'binary_anchors.csv', anchors)
    functions = []
    for owner in sorted({row['function_start'] for row in rows}, key=number):
        group = [r for r in rows if r['function_start'] == owner]
        functions.append(dict(counts(group), function=group[0]['function'], function_start=owner,
                              layer=group[0]['layer']))
    write_csv(output / 'function_audit.csv', functions)
    sources = output / 'sources'
    sources.mkdir(exist_ok=True)
    for source in (Path(__file__), rules_path, ROOT / 'tools/audit_gpio_contract.py',
                   ROOT / 'tools/trustdrive_edge_coverage.py', ROOT / 'tools/analyze_mpu6050_campaign.py'):
        shutil.copy2(source, sources / source.name)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    print(json.dumps(audit(args.directory, args.output), indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
