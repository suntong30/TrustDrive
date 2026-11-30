#!/usr/bin/env python3
"""Report the explicitly reviewed MPU hardware-dependence slice and its limits."""
import argparse
import csv
import json
from pathlib import Path
import shutil
from audit_mpu6050_contract import audit
from check_mpu6050_connection import PROJECT, ELF_HASH
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json
from trustdrive_edge_coverage import Firmware


def analyze(campaign, output):
    scope_path = ROOT / 'revision_artifacts/mpu6050_hardware_branch_scope.json'
    scope = json.loads(scope_path.read_text())
    if digest(PROJECT / 'zephyr.elf') != scope['elf_sha256']:
        raise ValueError('Hardware-dependence classification does not match ELF')
    full = audit(campaign, output / 'contract_audit')
    with (output / 'contract_audit/edge_audit.csv').open() as handle:
        inventory = list(csv.DictReader(handle))
    annotations = {int(s['pc'], 0): s for s in scope['sites']}
    if len(annotations) != len(scope['sites']):
        raise ValueError('Duplicate classified site')
    fw = Firmware(PROJECT / 'zephyr.elf')
    rows = []
    for raw in inventory:
        pc = int(raw['source'], 0)
        if pc not in annotations:
            continue
        insn = fw.instructions[pc]
        rows.append(dict(raw, category=annotations[pc]['category'], origin=annotations[pc]['origin'],
                         instruction=insn.mnemonic + ' ' + insn.op_str,
                         instruction_bytes=bytes(insn.bytes).hex(), observed_cases='', native_witness_cases=''))
    if set(int(row['source'], 0) for row in rows) != set(annotations):
        raise ValueError('Classified site absent from raw conditional-branch inventory')
    observations, witnesses = {}, {}
    symbolic_counts = []
    results = json.loads((campaign / 'results.json').read_text())
    for result in results:
        directory = campaign / ('%s-r%02d' % (result['case'], result['repeat']))
        manifest = json.loads((directory / 'recorder/capture_manifest.json').read_text())
        if not result['passed'] or manifest.get('hardware_read_cache_disabled') is not True:
            raise ValueError('Requires fresh-cache-disabled passing physical campaign')
        coverage = json.loads((directory / 'coverage.json').read_text())
        for edge in coverage['details'][0]['observed_edges']:
            observations.setdefault(tuple(edge), set()).add(result['case'])
        native = json.loads((directory / 'native.json').read_text())
        for edge in native.get('branch_witnesses', []):
            witnesses.setdefault(tuple(edge), set()).add(result['case'])
        symbolic_counts.append(coverage['whole_capture_validation']['predicate_checks'])
    for row in rows:
        key = (row['source'], row['destination'])
        row['observed_cases'] = ';'.join(sorted(observations.get(key, [])))
        row['native_witness_cases'] = ';'.join(sorted(witnesses.get(key, [])))
        row['status'] = ('excluded_by_fixed_contract' if row['rule_id'] else
                         'observed_with_real_hardware' if row['observed_cases'] else 'not_observed_not_validated')
    def counts(group):
        retained = [row for row in group if not row['rule_id']]
        observed = [row for row in retained if row['observed_cases']]
        native = [row for row in retained if row['native_witness_cases']]
        return dict(identified_sites=len(set(row['source'] for row in group)), raw_outcomes=len(group),
            retained_sites=len(set(row['source'] for row in retained)), retained_outcomes=len(retained),
            fixed_contract_excluded=len(group) - len(retained), physically_observed_outcomes=len(observed),
            physically_observed_sites=len(set(row['source'] for row in observed)),
            separately_witnessed_native_outcomes=len(native), unvalidated_outcomes=len(retained) - len(observed),
            retained_coverage_pct=100 * len(observed) / len(retained) if retained else None,
            raw_coverage_pct=100 * len(observed) / len(group) if group else None)
    summary = dict(scope=scope, campaign=str(campaign.resolve()), elf_sha256=ELF_HASH,
        scope_sha256=digest(scope_path), analysis_sha256=digest(Path(__file__)),
        whole_call_closure_raw=dict(outcomes=full['raw_edges'], observed=full['observed_edges'], pct=full['raw_coverage_pct']),
        primary_hardware_and_completion=counts([r for r in rows if r['category'] != 'lifecycle_derived']),
        including_lifecycle=counts(rows),
        categories={k: counts([r for r in rows if r['category'] == k]) for k in
                    ('hardware_direct', 'completion_derived', 'lifecycle_derived')},
        symbolic_predicate_validation_checks=sum(symbolic_counts),
        symbolic_outcomes='No symbolic branch outcomes established by this concrete campaign.',
        validation_meaning='Observed path follows real MMIO/status observations in the hybrid recorder; selected critical edges additionally witnessed on native CPU. Not a symbolic feasibility certificate or complete native instruction trace.',
        absent_states=['Physical DNACK and OVERRUN not induced; software-fault demonstrations stay separate.',
                       'SDA-held-low bus recovery not induced; uncovered outcome retained.',
                       'The fixed register-read API does not inspect MPU FIFO-empty/data-ready status; those are outside this transaction.'],
        runtime_meaning='Coverage is for native/recorder execution. Separately deployed restricted polling wrappers use explicit error, length, timeout and quarantine guards; original IRQ generator remains unverified.')
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / 'hardware_branch_outcomes.csv', rows)
    write_json(output / 'summary.json', summary)
    for source in (scope_path, Path(__file__)):
        shutil.copy2(str(source), str(output / source.name))
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    print(json.dumps(analyze(args.campaign.resolve(), args.output.resolve()), indent=2))


if __name__ == '__main__':
    main()
