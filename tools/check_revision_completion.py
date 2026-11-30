#!/usr/bin/env python3
"""Audit the current revision evidence without claiming the whole plan is done."""
import csv
import datetime
import json
from pathlib import Path
import re
import shutil

from run_tfm_probe import digest
from summarize_revision import write_json
from freeze_revision_subjects import digest as source_digest

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'revision_artifacts'


def main():
    plan_path = BASE / 'revision_plan_experiments_2026-10-16.json'
    plan = json.loads(plan_path.read_text())
    rows = list(csv.DictReader(plan_path.with_suffix('.csv').open()))
    if len(rows) != 7 or len(plan['work_packages']) != 7:
        raise ValueError('Plan must have seven work packages')
    for row, original in zip(rows, plan['work_packages']):
        for field, value in row.items():
            expected = '; '.join(original[field]) if field == 'evidence_paths' else str(original[field])
            if value != expected:
                raise ValueError('CSV and JSON disagree: ' + field)
        for relative in original['evidence_paths']:
            if not (BASE / relative).exists():
                raise ValueError('Missing plan evidence: ' + relative)
    docs = ['README.md', 'response_to_shepherd.md', 'irq_revision_2026-10-16.md',
            'mpu6050_symbolic_validation_2026-10-16.md', 'extensions_2026-10-16.md',
            'mpu6050_hardware_coverage_2026-10-16.md',
            'revision_experiment_report_2026-10-16.md', 'original_mpu_unchanged_2026-10-16.md',
            'extension_control_flow_2026-10-16.md', 'completion_audit_20261016/README.md']
    links = 0
    for relative in docs:
        source = BASE / relative
        for link in re.findall(r'\]\(([^)]+)\)', source.read_text()):
            if '://' in link or link.startswith('#'):
                continue
            path = link.split('#')[0]
            if not (source.parent / path).exists():
                raise ValueError('Missing link in %s: %s' % (relative, link))
            links += 1
    irq_path = BASE / 'irq/analysis_20261016_verified/summary.json'
    irq = json.loads(irq_path.read_text())
    for name, value in irq['campaigns'].items():
        path = ROOT / value['directory'] / 'manifest.json'
        manifest = json.loads(path.read_text())
        if digest(path) != value['manifest_sha256'] or not manifest['restored']:
            raise ValueError('IRQ campaign evidence changed: ' + name)
        if value['calls'] != value['passed']:
            raise ValueError('Unresolved IRQ check failure: ' + name)
    sym_path = BASE / 'mpu6050_symbolic_analysis_20261016/summary.json'
    sym = json.loads(sym_path.read_text())
    sym_manifest_path = ROOT / sym['campaign'] / 'manifest.json'
    sym_manifest = json.loads(sym_manifest_path.read_text())
    if (digest(sym_manifest_path) != sym['manifest_sha256'] or not sym_manifest['restored'] or
            not sym['all_passed'] or sym['pairs'] != 9):
        raise ValueError('Symbolic campaign not fully verified')
    for name, value in sym_manifest['sources'].items():
        path = ROOT / name.replace('__', '/')
        if digest(path) != value:
            raise ValueError('Current measured recorder source differs: ' + name)
    host_path = BASE / 'host_tests/20261016T111335Z/results.json'
    host = json.loads(host_path.read_text())
    if not all(row['exit_code'] == 0 for row in host['results']):
        raise ValueError('Host tests failed')
    log = (host_path.parent / 'step-0.log').read_text()
    tests = int(re.search(r'Ran (\d+) tests', log).group(1))
    frozen_path = BASE / 'unchanged_technique_20261016/subject_manifest.json'
    frozen = json.loads(frozen_path.read_text())
    for name, expected in frozen['files'].items():
        if not (ROOT/name).is_file() or source_digest(ROOT/name) != expected:
            raise ValueError('Implementation changed after freeze: ' + name)
    original_path = BASE / 'original_mpu_analysis_20261016_verified/summary.json'
    original = json.loads(original_path.read_text())
    for name, value in original['campaigns'].items():
        path = ROOT/value['path']/'manifest.json'
        campaign = json.loads(path.read_text())
        if digest(path) != value['manifest_sha256'] or not campaign['restored']:
            raise ValueError('Archived service campaign changed: ' + name)
        for run in campaign['runs']:
            directory = Path(run['directory'])
            if digest(directory/'measurements.bin') != run['ram_sha256']:
                raise ValueError('Archived service raw measurement changed')
            if 'fault_sha256' in run and digest(directory/'exception_info.bin') != run['fault_sha256']:
                raise ValueError('Saved exception changed')
            if 'before_sha256' in run and digest(directory/'before.bin') != run['before_sha256']:
                raise ValueError('NACK same-boot positive control changed')
    if (not original['negative_security_results'] or original['malformed_accepted'] != 12 or
            sum(r['second_fetch_returned'] for r in original['nack']) != 0 or
            sum(r['verified_precise_fault'] for r in original['ns_mmio']) != 3):
        raise ValueError('Do not drop or relabel the archived negative results')
    extension_path=BASE/'extension_coverage_20261016/summary.json'
    extension=json.loads(extension_path.read_text())
    for name,expected in extension['input_sha256'].items():
        if digest(ROOT/name)!=expected:raise ValueError('Extension coverage input changed: '+name)
    native_path=BASE/'extension_native_edges_20261016_verified/summary.json'
    native=json.loads(native_path.read_text())
    native_manifest_path=ROOT/native['campaign']/'manifest.json'
    native_manifest=json.loads(native_manifest_path.read_text())
    if (digest(native_manifest_path)!=native['campaign_sha256'] or not native_manifest['restored'] or
            digest(extension_path)!=native['recorded_summary_sha256'] or native['native_runs']!=native['passed']):
        raise ValueError('Extension native witness evidence inconsistent')
    for row in native_manifest['runs']:
        if digest(Path(row['directory'])/'result.json')!=row['result_sha256']:
            raise ValueError('Raw native witness changed')
    pdf_path = BASE/'TrustDrive-Revision-Experiment-Report-20261016-v2.pdf'
    pdf_meta_path = pdf_path.with_suffix('.provenance.json')
    pdf_meta = json.loads(pdf_meta_path.read_text())
    if (digest(pdf_path) != pdf_meta['pdf_sha256'] or digest(original_path) != pdf_meta['summary_sha256'] or
            digest(plan_path) != pdf_meta['plan_sha256'] or digest(extension_path)!=pdf_meta['extension_coverage_sha256'] or
            digest(native_path)!=pdf_meta['extension_native_witness_sha256']):
        raise ValueError('Standalone PDF report is stale')
    audit_path = BASE/'completion_audit_20261016/summary.json'
    audit = json.loads(audit_path.read_text())
    audit_csv = audit_path.parent/'requirements.csv'
    if (audit['plan_complete'] or audit['additional_experimental_samples'] != 0 or
            digest(audit_csv) != audit['requirements_csv_sha256'] or
            digest(ROOT/'tools/audit_revision_prerequisites.py') != audit['audit_script_sha256']):
        raise ValueError('Completion audit inconsistent')
    for name, expected in audit['source_sha256'].items():
        if digest(ROOT/name) != expected:
            raise ValueError('Completion audit input changed: '+name)
    if {r['id']:r['status'] for r in audit['work_packages']} != {r['id']:r['status'] for r in plan['work_packages']}:
        raise ValueError('Completion audit and plan statuses disagree')
    paths = [plan_path, plan_path.with_suffix('.csv'), irq_path, sym_path, sym_manifest_path, host_path,
             BASE / 'manuscript_replacements_2026-10-16.tex'] + [BASE / name for name in docs]
    paths += [frozen_path, original_path, pdf_path, pdf_meta_path,extension_path,native_path,native_manifest_path]
    paths += [audit_path, audit_csv, audit_path.parent/'environment.json', audit_path.parent/'source_refs.json']
    paths += [BASE / name for name in (
        'extensions/analysis_20261016_verified/summary.json',
        'extensions/recording_cost_20261016_30emit/summary.json',
        'extensions/engineering_20261016/summary.json',
        'mpu6050_hardware_coverage_20261016/summary.json')]
    result = dict(checked_utc=datetime.datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
        artifact_links_and_checklist_consistent=True, local_document_links_checked=links,
        new_recording_pairs=21, fresh_mpu_error_campaign_pairs=21,
        native_timing_calls=630, secure_timing_calls=630, growth_secure_calls=1350,
        recognizer_emitter_repetitions=240,
        irq_functional_calls=irq['campaigns']['irq']['calls'],
        irq_polling_control_calls=irq['campaigns']['poll']['calls'],
        irq_stress_calls=irq['campaigns']['stress']['calls'],
        irq_over_poll_latency_ratio=irq['irq_over_poll_latency_ratio'],
        symbolic_recording_pairs=sym['pairs'],symbolic_windows=sym['windows'],
        symbolic_candidates=sym['candidates'],symbolic_physical_passes=sym['validated_observations'],
        symbolic_rejections=sym['rejected_candidates'],symbolic_budget_fallbacks=sym['budget_fallbacks'],
        combined_raw_mpu_coverage=sym['combined_raw_coverage'],python_host_tests=tests,
        latest_original_flash_restored_and_verified=native_manifest['restored'],
        original_flash_sha256=native_manifest['original_flash_sha256'],
        extension_adc_recorded_scope=[extension['operations']['5']['raw_observed'],extension['operations']['5']['raw_outcomes']],
        extension_spi_recorded_scope=[extension['operations']['6']['raw_observed'],extension['operations']['6']['raw_outcomes']],
        extension_native_witness_runs=native['native_runs'],extension_native_branch_observations=native['native_branch_observations'],
        frozen_implementation_files_checked=len(frozen['files']), frozen_implementation_unchanged=True,
        archived_service_unchanged_source_files=original['unchanged_subject_files'],
        archived_service_recorded_psa_calls=original['psa_recorded_calls'],
        archived_service_malformed_accepted=original['malformed_accepted'],
        archived_service_malformed_rejected=original['malformed_rejected'],
        archived_service_nack_no_return_within_8s=3, archived_service_precise_mmio_faults=3,
        archived_service_paper_version_equivalence='unverified',
        plan_complete=False, submitted_manuscript_edited=False, completion_prerequisites_audited=True,
        statuses={r['id']:r['status'] for r in plan['work_packages']},
        remaining=['DAC hardware and analog output measurement',
                   'Actual redirected-helper return interface',
                   'Remaining original peripheral/platform coverage and repeated measurements',
                   'Historical full generator and editable manuscript/figure sources',
                   'Confirm archived service version and reconcile claims with observed failures without changing technique'],
        files={str(path.relative_to(ROOT)):digest(path) for path in paths})
    followup_path = BASE / 'followup_audit_20261017/summary.json'
    if followup_path.exists():
        followup = json.loads(followup_path.read_text())
        if (not followup['evidence_consistent'] or followup['plan_complete'] or
                digest(ROOT/'tools/check_revision_followup.py') != followup['auditor_sha256']):
            raise ValueError('Follow-up audit inconsistent or stale')
        for name, expected in followup['input_sha256'].items():
            if source_digest(ROOT/name) != expected:
                raise ValueError('Follow-up evidence changed: '+name)
        result['latest_followup'] = {key:value for key,value in followup.items() if key != 'input_sha256'}
        result['baseline_statuses'] = result['statuses']
        result['statuses'] = followup['statuses']
        result['remaining'] = followup['remaining']
        result['latest_original_flash_restored_and_verified'] = followup['latest_flash_restoration_verified']
        result['current_report'] = 'revision_artifacts/revision_experiment_report_2026-10-17.md'
        result['files'][str(followup_path.relative_to(ROOT))] = digest(followup_path)
    path = BASE / ('revision_completion_check_' + datetime.datetime.utcnow().strftime('%Y-%m-%d') + '.json')
    if path.exists():
        previous = json.loads(path.read_text())
        stamp = previous['checked_utc'].replace('-', '').replace(':', '')
        backup = BASE / ('revision_completion_check_' + stamp + '.json')
        if not backup.exists():
            shutil.copy2(str(path), str(backup))
    write_json(path, result)
    print(json.dumps({k:v for k,v in result.items() if k != 'files'}, indent=2))


if __name__ == '__main__':
    main()
