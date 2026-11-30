#!/usr/bin/env python3
"""Keep raw GPIO coverage and a separately justified conditional scope audit."""
import argparse
from collections import Counter, defaultdict
import csv
import json
from pathlib import Path
import shutil
import struct

from elftools.elf.elffile import ELFFile

from gpio_campaign import PROJECT, ROOT, SCOPE, native_sequence, save_json, write_csv
from trustdrive_edge_coverage import Firmware, base, make_scope, number, sha256, target

RULES = ROOT / 'revision_artifacts/gpio_contract_audit_rules.json'


def binary_checks(path, rules):
    checked = {'symbols': {}, 'words': {}}
    with path.open('rb') as handle:
        elf = ELFFile(handle)
        symbols = {sym.name: sym['st_value'] for sym in elf.get_section_by_name('.symtab').iter_symbols()}
        for name, value in rules['required_symbols'].items():
            actual = symbols.get(name)
            if actual is None or actual & ~1 != number(value) & ~1 or (
                    name.startswith('CONFIG_') and actual != number(value)):
                raise ValueError('Audit symbol does not match: ' + name)
            checked['symbols'][name] = hex(actual)
        sections = list(elf.iter_sections())
        for address, value in rules['required_words'].items():
            start = number(address)
            matches = [section for section in sections if section['sh_flags'] & 2
                       and section['sh_type'] != 'SHT_NOBITS'
                       and section['sh_addr'] <= start and start + 4 <= section['sh_addr'] + section['sh_size']]
            if len(matches) != 1:
                raise ValueError('Audit word does not have a unique allocated section: ' + address)
            offset = start - matches[0]['sh_addr']
            actual = struct.unpack('<I', matches[0].data()[offset:offset + 4])[0]
            if actual != number(value):
                raise ValueError('Audit word does not match: ' + address)
            checked['words'][address] = hex(actual)
    return checked


def exclusion_map(rules, allowed):
    result, seen = {}, set()
    for rule in rules['rules']:
        if rule['id'] in seen or not rule.get('reason') or not rule.get('evidence_pcs'):
            raise ValueError('Duplicate or undocumented audit rule')
        if not set(rule.get('depends_on', [])).issubset(seen):
            raise ValueError('Unresolved audit rule dependency')
        seen.add(rule['id'])
        for source, destination in rule['edges']:
            edge = (number(source), number(destination))
            if edge not in allowed or edge in result:
                raise ValueError('Duplicate or out-of-scope audited edge')
            result[edge] = rule
    return result


def classify(rows, allowed, rules):
    excluded = exclusion_map(rules, allowed)
    result, seen = [], set()
    for row in rows:
        edge = (number(row['source']), number(row['destination']))
        if edge in seen or row.get('exclusion') != 'none':
            raise ValueError('Raw scope was changed or contains duplicate edges')
        seen.add(edge)
        observations = [row[key] for key in ('recorder_observed', 'target_observed', 'paired_agreement_observed')]
        if any(value not in ('True', 'False') for value in observations):
            raise ValueError('Missing/ambiguous raw observation')
        if edge in excluded and 'True' in observations:
            raise ValueError('Observed edge contradicts manual exclusion: %#x -> %#x' % edge)
        rule = excluded.get(edge)
        if rule:
            status, reason = 'contract_excluded_manual_audit', rule['reason']
        elif observations[2] == 'True':
            status, reason = 'paired_hardware_observed', 'Completed paired target/recorder branch witness.'
        else:
            status = 'not_observed_not_excluded'
            reason = next_steps(row)
        result.append(dict(row, audit_status=status, rule_id=rule['id'] if rule else '',
                           audit_reason=reason))
    if seen != allowed:
        raise ValueError('Raw inventory differs from independently rebuilt scope')
    return result


def next_steps(row):
    function = row['function']
    if function == 'nrfx_flag32_free':
        return 'Resource error or exclusive-operation retry: retained; requires a separate justified fault/interleaving experiment.'
    if function.startswith('release_handler'):
        return 'Prepare an existing per-pin handler, alone or shared, using NRFX APIs; then disconnect within the measured window.'
    if function in ('pin_uninit', 'pin_trigger_disable', 'nrf_gpio_reconfigure'):
        return 'Prepare an initialized non-channel output or an allocated task output, then disconnect.'
    return 'Prepare prior output/task state and change direction; retain until witnessed or independently justified.'


def paired_witnesses(directory, allowed):
    summary = json.loads((directory / 'summary.json').read_text())
    directories = [ROOT / row['directory'] for row in summary['datasets']] if 'datasets' in summary else [directory]
    witnesses = {}
    for campaign in directories:
        plan = json.loads((campaign / 'plan.json').read_text())
        for case in plan['cases']:
            location = campaign / case['name']
            path = location / 'comparison.json'
            if not path.is_file():
                continue
            comparison = json.loads(path.read_text())
            row = comparison['row']
            checks = [value for key, value in row.items() if key.startswith('same_')]
            if row['status'] != 'compared' or not checks or not all(value is True for value in checks):
                continue
            native_path = location / 'native.json'
            native = json.loads(native_path.read_text())
            trace_path = location / 'native_steps.jsonl'
            if native['trace_sha256'] != sha256(trace_path) or not native['complete']:
                raise ValueError('Paired witness lacks an intact completed native trace')
            sequence = native_sequence([json.loads(line) for line in trace_path.read_text().splitlines()], allowed)
            if [list(edge) for edge in sequence] != comparison['target_sequence'] or comparison['target_sequence'] != comparison['recorder_sequence']:
                raise ValueError('Paired witness disagrees with its native trace or recorder sequence')
            for source, destination in set(sequence):
                key = (source, destination)
                if key not in witnesses:
                    witnesses[key] = {
                        'source': hex(source), 'destination': hex(destination),
                        'first_paired_case': str(location.relative_to(ROOT)),
                        'flags': hex(case['flags']), 'preparation': plan.get('preparation', 'reset'),
                        'native_return': native['return_value'], 'paired_case_count': 0,
                        'native_trace_sha256': native['trace_sha256'],
                        'comparison_sha256': sha256(path),
                        'native_manifest_sha256': sha256(native_path),
                        'recorder_manifest_sha256': sha256(location / 'recorder/capture_manifest.json')}
                witnesses[key]['paired_case_count'] += 1
    return witnesses


def audit(directory, output, rules_path=RULES):
    rules = json.loads(rules_path.read_text())
    elf_path = PROJECT / 'zephyr.elf'
    if sha256(elf_path) != rules['elf_sha256'] or sha256(SCOPE) != rules['scope_sha256']:
        raise ValueError('Manual audit applies only to its exact ELF and scope')
    checked = binary_checks(elf_path, rules)
    firmware = Firmware(elf_path)
    spec = json.loads(SCOPE.read_text())['transactions'][0]
    selected, allowed, unresolved = make_scope(firmware, spec)
    if unresolved:
        raise ValueError('Resolve indirect targets before applying a callsite audit')
    allocation_calls = {pc for pc in selected if base(firmware.instructions[pc]) in ('bl', 'b')
                        and target(firmware.instructions[pc]) == 0x2608}
    if allocation_calls != {0x2bd6}:
        raise ValueError('Handler allocation has another in-scope caller')
    checked['in_scope_allocation_callers'] = [hex(pc) for pc in sorted(allocation_calls)]
    with (directory / 'branch_inventory.csv').open() as handle:
        rows = list(csv.DictReader(handle))
    classified = classify(rows, allowed, rules)
    witnesses = paired_witnesses(directory, allowed)
    declared_paired = {(number(row['source']), number(row['destination'])) for row in rows
                       if row['paired_agreement_observed'] == 'True'}
    if set(witnesses) != declared_paired:
        raise ValueError('Paired edge inventory disagrees with individually checked witnesses')
    counts = Counter(row['audit_status'] for row in classified)
    raw_observed = sum(row['recorder_observed'] == 'True' for row in rows)
    retained = len(allowed) - counts['contract_excluded_manual_audit']
    anchors = []
    for rule in rules['rules']:
        for address in rule['evidence_pcs']:
            pc = number(address)
            if pc not in firmware.instructions:
                raise ValueError('Audit anchor is not an instruction: ' + address)
            insn = firmware.instructions[pc]
            anchors.append({'rule': rule['id'], 'pc': address, 'bytes': bytes(insn.bytes).hex(),
                            'instruction': insn.mnemonic + ' ' + insn.op_str})
    result = {
        'method': rules['method'], 'contract_id': rules['contract_id'], 'assumptions': rules['assumptions'],
        'raw_static_edges': len(allowed), 'raw_recorder_observed_edges': raw_observed,
        'raw_coverage_pct': 100 * raw_observed / len(allowed), 'raw_scope_unchanged': True,
        'contract_excluded_manual_audit': counts['contract_excluded_manual_audit'],
        'retained_conservative_edges': retained, 'paired_hardware_observed_edges': counts['paired_hardware_observed'],
        'not_observed_not_excluded': counts['not_observed_not_excluded'],
        'coverage_pct_of_retained_conservative_edges': 100 * counts['paired_hardware_observed'] / retained,
        'hardware_infeasibility_claim': False, 'all_retained_edges_proven_reachable': False,
        'generated_runtime_guards_verified': False, 'binary_checks': checked,
        'individually_linked_paired_edge_witnesses': len(witnesses),
        'rules_sha256': sha256(rules_path), 'elf_sha256': sha256(elf_path), 'scope_sha256': sha256(SCOPE),
        'raw_inventory_sha256': sha256(directory / 'branch_inventory.csv'),
        'script_sha256': sha256(Path(__file__)),
        'raw_source_directory': str(directory.resolve()),
        'per_rule_counts': dict(Counter(row['rule_id'] for row in classified if row['rule_id']))}
    output.mkdir(parents=True, exist_ok=True)
    save_json(output / 'summary.json', result)
    save_json(output / 'rules.json', rules)
    write_csv(output / 'edge_audit.csv', classified)
    write_csv(output / 'unresolved_edges.csv', [row for row in classified if row['audit_status'] == 'not_observed_not_excluded'])
    write_csv(output / 'binary_anchors.csv', anchors)
    write_csv(output / 'edge_witnesses.csv', [witnesses[edge] for edge in sorted(witnesses)])
    functions = defaultdict(Counter)
    for row in classified:
        functions[row['function']]['raw_edges'] += 1
        functions[row['function']][row['audit_status']] += 1
    function_rows = []
    for name, counts in sorted(functions.items()):
        eligible = counts['raw_edges'] - counts['contract_excluded_manual_audit']
        function_rows.append({
            'function': name, 'raw_edges': counts['raw_edges'],
            'paired_observed': counts['paired_hardware_observed'],
            'conditionally_excluded': counts['contract_excluded_manual_audit'],
            'retained_conservative_edges': eligible,
            'retained_unobserved': counts['not_observed_not_excluded'],
            'conditional_coverage_pct': 100 * counts['paired_hardware_observed'] / eligible if eligible else 'N/A'})
    write_csv(output / 'function_audit.csv', function_rows)
    sources = output / 'sources'
    sources.mkdir(exist_ok=True)
    for source in (Path(__file__), ROOT / 'tools/trustdrive_edge_coverage.py',
                   ROOT / 'tools/gpio_campaign.py', ROOT / 'tools/analyze_gpio_campaign.py',
                   ROOT / 'tools/merge_gpio_campaigns.py'):
        shutil.copy2(source, sources / source.name)
    disassembly = ['%08x: %-12s %s %s' % (pc, bytes(firmware.instructions[pc].bytes).hex(),
                                         firmware.instructions[pc].mnemonic, firmware.instructions[pc].op_str)
                   for pc in sorted(selected)]
    (output / 'scope_disassembly.txt').write_text('\n'.join(disassembly) + '\n')
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    print(json.dumps(audit(args.directory, args.output), indent=2))


if __name__ == '__main__':
    main()
