#!/usr/bin/env python3
"""Check October 17 evidence, including negative outcomes, without claiming plan completion."""
import csv
import datetime
import json
from pathlib import Path
import re
import subprocess

from freeze_revision_subjects import digest
from summarize_revision import write_json

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'revision_artifacts'
FAILED_SDA = BASE / 'mpu_sda_recovery/20261017T083524Z'


def validate_failed_recording(manifest, result, stimulus, capture, events):
    if (not manifest['restored'] or not manifest.get('error') or len(manifest['runs']) != 1 or
            manifest['runs'][0].get('paired_recording_passed') or result['passed'] or
            not result.get('error') or stimulus['complete'] or capture.get('recording_complete')):
        raise ValueError('Failed paired recording was incorrectly accepted')
    diag = stimulus['diagnostics']['after']
    if diag['twim_enable'] != 6 or diag['gpio_out'] & 4 or not diag['gpio_in'] & 4:
        raise ValueError('Physical SDA/TWIM discrepancy not present')
    failure = next((i for i, e in enumerate(events) if e['kind'] == 'read_exception'), None)
    if failure is None:
        raise ValueError('Missing recorder failure trace')
    before = events[:failure]
    pending = [e for e in before if e['kind'] == 'pending_write' and
               e.get('addr') == 0x50009500 and e.get('value') == 0]
    committed = [e for e in before if e['kind'] == 'hardware_write' and
                 e.get('addr') == 0x50009500 and e.get('value') == 0]
    if len(pending) != 1 or committed:
        raise ValueError('Uncommitted TWIM-disable observation not established')
    return dict(paired_capture_accepted=False, coverage_credit=0,
        physical_twim_enable=6, requested_twim_enable=0,
        pending_disable_pc=hex(pending[0]['pc']), failure_pc=stimulus['pc'],
        gpio_out_sda=0, gpio_in_sda=1,
        interpretation='The trace queues TWIM disable without committing it before GPIO recovery; hardware remains enabled and the pad does not follow the low fixture output. This failed capture is excluded.',
        default_zero_fallback_observed=any(e['kind'] == 'read_default_zero' for e in events))


def main():
    inputs = {}

    def pin(path, expected=None):
        actual = digest(path)
        if expected is not None and actual != expected:
            raise ValueError('Evidence changed: ' + str(path))
        try:
            name = str(path.relative_to(ROOT))
        except ValueError:
            name = str(path.resolve())
        inputs[name] = actual
        return actual

    summary_paths = {
        'sda': BASE / 'mpu_sda_recovery/analysis_20261017/summary.json',
        'dma': BASE / 'onchip_dma_analysis_20261017/summary.json',
        'pwm': BASE / 'onchip_pwm_analysis_20261017_verified/summary.json'}
    summaries = {}
    for name, path in summary_paths.items():
        pin(path)
        value = json.loads(path.read_text())
        for relative, expected in value['input_sha256'].items():
            pin(ROOT / relative, expected)
        script = {'sda':'analyze_mpu_sda_recovery.py','dma':'analyze_onchip_dma.py','pwm':'analyze_onchip_pwm.py'}[name]
        pin(ROOT / 'tools' / script, value['analyzer_sha256'])
        summaries[name] = value
    frozen = BASE / 'unchanged_technique_20261016/subject_manifest.json'
    pin(frozen)
    subject = json.loads(frozen.read_text())
    for relative, expected in subject['files'].items():
        if digest(ROOT / relative) != expected:
            raise ValueError('Frozen implementation changed: ' + relative)
    f = FAILED_SDA
    pin(f / 'manifest.json')
    failed_manifest = json.loads((f / 'manifest.json').read_text())
    for relative, expected in failed_manifest['source_sha256'].items():
        pin(f / 'sources' / Path(relative).name, expected)
    pin(f / 'original_flash.bin', failed_manifest['original_flash_sha256'])
    pin(f / 'restore.log')
    if 'Verify successful.' not in (f / 'restore.log').read_text():
        raise ValueError('Failed recorder flash restore was not verified')
    run = failed_manifest['runs'][0]
    directory = ROOT / run['directory']
    pin(directory / 'native.json', run['native_sha256'])
    pin(directory / 'recorded.json', run['recorded_sha256'])
    recorded = json.loads((directory / 'recorded.json').read_text())
    rec = directory / 'recorder'
    pin(rec / 'sda-stimulus.json', recorded['stimulus_sha256'])
    pin(rec / 'capture_manifest.json')
    pin(rec / 'trustdrive_trace.jsonl')
    pin(directory / 'recorder-console.log')
    failure = validate_failed_recording(failed_manifest, recorded,
        json.loads((rec / 'sda-stimulus.json').read_text()),
        json.loads((rec / 'capture_manifest.json').read_text()),
        [json.loads(line) for line in (rec / 'trustdrive_trace.jsonl').read_text().splitlines()])
    # Audit the previously unreported software experiment; do not turn it into
    # a new hardware result or claim the simulated callback is a secure helper.
    sim_path = BASE / 'oracle_fault_simulation_20261016/summary.json'
    pin(sim_path)
    sim = json.loads(sim_path.read_text())
    for name, expected in sim['source_sha256'].items():
        pin(ROOT / name, expected)
    categories, observations = {}, 0
    by_case = {}
    for run in sim['runs']:
        path = ROOT / run['path']
        pin(path, run['sha256'])
        pin(path.with_suffix('.log'), run['log_sha256'])
        cases = json.loads(path.read_text())['cases']
        if len(cases) != run['cases']:
            raise ValueError('Incomplete simulation record')
        for case in cases:
            group = categories.setdefault(case['category'], dict(accepted=0, rejected=0, observations=0))
            group['accepted' if case['accepted'] else 'rejected'] += 1
            group['observations'] += 1
            observations += 1
            by_case.setdefault(case['name'], set()).add(case['accepted'])
    if observations != 120 or observations != sim['observations'] or any(len(v) != 1 for v in by_case.values()):
        raise ValueError('Simulation repeats incomplete/inconsistent')
    for category, values in categories.items():
        if any(sim['categories'][category][k] != v for k, v in values.items()):
            raise ValueError('Simulation counts disagree')
    plan_path = BASE / 'revision_plan_experiments_2026-10-17.json'
    pin(plan_path)
    pin(plan_path.with_suffix('.csv'))
    plan = json.loads(plan_path.read_text())
    old_path = BASE / 'revision_plan_experiments_2026-10-16.json'
    pin(old_path, plan['previous_plan_sha256'])
    old = json.loads(old_path.read_text())
    table = list(csv.DictReader(plan_path.with_suffix('.csv').open()))
    if len(table) != 7 or len(plan['work_packages']) != 7:
        raise ValueError('Wrong number of plan work packages')
    for row, item, original in zip(table, plan['work_packages'], old['work_packages']):
        for k, value in row.items():
            if value != ('; '.join(item[k]) if isinstance(item[k], list) else str(item[k])):
                raise ValueError('Plan CSV/JSON mismatch')
        for key in ('id', 'comment', 'pdf_pages', 'commitment_excerpt', 'required_measurements'):
            if item[key] != original[key]:
                raise ValueError('Original plan commitment was changed')
        for name in item['evidence_paths']:
            if not (BASE / name).exists():
                raise ValueError('Missing plan evidence: ' + name)
    generated = {BASE / 'followup_audit_20261017' / name for name in ('summary.json', 'sda_recording_failure.json')}
    for path in (BASE / 'README.md', BASE / 'revision_experiment_report_2026-10-17.md'):
        pin(path)
        for link in re.findall(r'\]\(([^)]+)\)', path.read_text()):
            target = path.parent / link.split('#')[0]
            if '://' not in link and not link.startswith('#') and target not in generated and not target.exists():
                raise ValueError('Broken report link: ' + link)
    out = BASE / 'followup_audit_20261017'
    out.mkdir(exist_ok=True)
    write_json(out / 'sda_recording_failure.json', dict(failure,
        campaign=str(f.relative_to(ROOT)), evidence_class='rejected_capture'))
    command = ['python3', '-m', 'unittest', 'discover', '-s', 'tools/tests', '-p', 'test_followup_evidence.py', '-v']
    tests = subprocess.run(command, cwd=str(ROOT), stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=60)
    (out / 'tests.log').write_bytes(tests.stdout)
    if tests.returncode:
        raise ValueError('Evidence regression checks failed: ' + str(out / 'tests.log'))
    pin(ROOT / 'tools/tests/test_followup_evidence.py')
    pin(out / 'tests.log')
    pin(out / 'sda_recording_failure.json')
    result = dict(checked_utc=datetime.datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
        evidence_consistent=True, plan_complete=False,
        frozen_implementation_files_checked=len(subject['files']), frozen_implementation_unchanged=True,
        formal_new_native_sda_runs=summaries['sda']['native_runs'],
        same_boot_post_fault_reads_passed=summaries['sda']['post_fault_reads_passed'],
        new_native_branch_outcomes=len(summaries['sda']['new_native_edges']),
        recorder_raw_coverage_unchanged=summaries['sda']['recorder_raw_coverage'],
        rejected_sda_recording=failure,
        formal_dma_boots=summaries['dma']['independent_boots'],
        dma_normal_controls=summaries['dma']['normal_controls'],
        dma_physical_spu_denials=summaries['dma']['physical_spu_denials'],
        dma_fatal_handler_outcomes=summaries['dma']['attacks_entered_fatal_handler'],
        prior_pwm_pairs_reaudited=summaries['pwm']['paired_recordings'],
        prior_pwm_native_calls_reaudited=summaries['pwm']['native_calls'],
        pwm_secure_deployment_calls=0, prior_simulated_oracle_observations_reaudited=observations,
        all_formal_campaigns_restored=True, latest_flash_restoration_verified=True,
        original_flash_sha256=failed_manifest['original_flash_sha256'],
        tests_command=command, tests_passed=int(re.search(rb'Ran (\d+) tests', tests.stdout).group(1)),
        statuses={r['id']:r['status'] for r in plan['work_packages']},
        submission_version_identity_required=plan.get('submission_version_identity_required', True),
        remaining=plan['followup_remaining'], input_sha256=inputs,
        auditor_sha256=digest(Path(__file__)))
    e1_root = BASE / 'e1_closure_20261017'
    e1_path = e1_root / 'sda_policy_analysis/summary.json'
    if e1_path.exists():
        pin(e1_path)
        e1 = json.loads(e1_path.read_text())
        for relative, expected in e1['input_sha256'].items():
            pin(ROOT / relative, expected)
        pin(ROOT / 'tools/analyze_e1_sda_policy.py', e1['analyzer_sha256'])
        if (e1['paired_runs'] != 9 or not e1['restored'] or
                e1['additional_manual_placement_rules'] != 1 or
                e1['default_policy_raw_coverage'] != [135, 344] or
                e1['secure_template_deployments_added'] != 0):
            raise ValueError('E1 policy variant is incomplete or mis-scoped')
        corpus_path = e1_root / 'corpus_and_requirements.json'
        pin(corpus_path); pin(e1_root / 'corpus_status.csv')
        corpus = json.loads(corpus_path.read_text())
        if corpus['complete'] or len(corpus['corpus']) != 8 or len(corpus['requirements']) != 6:
            raise ValueError('Original E1 corpus obligations were lost or prematurely closed')
        for item in corpus['corpus']:
            if item['e1_complete'] or item['submitted_version_equivalence'] != 'unverified':
                raise ValueError('Historical corpus record changed; current-source identity is tracked separately')
            for anchor in item['anchors']:
                path = ROOT / anchor['path']
                pin(path, anchor['sha256'])
                if anchor['anchor'] not in path.read_text(errors='replace').splitlines()[anchor['line'] - 1]:
                    raise ValueError('Source finding no longer matches its cited line')
        for item in corpus['existing_separately_scoped_evidence']:
            pin(ROOT / item['summary'], item['summary_sha256'])
        for item in corpus['archive_documentation']:
            pin(ROOT / item['path'], item['sha256'])
        for name, expected in corpus['search_evidence'].items():
            pin(e1_root / name, expected)
        result['e1_policy_variant'] = {k:v for k,v in e1.items() if k != 'input_sha256'}
        result['e1_original_corpus_complete'] = False
        result['e1_original_peripherals_in_scope'] = 8
        result['e1_source_anchors_checked'] = corpus['source_anchors_checked']
        result['latest_flash_restoration_verified'] = e1['restored']
        result['original_flash_sha256'] = e1['original_flash_sha256']
    not_ready_path = e1_root / 'not_ready_analysis/summary.json'
    if not_ready_path.exists():
        pin(not_ready_path)
        not_ready = json.loads(not_ready_path.read_text())
        for relative, expected in not_ready['input_sha256'].items():
            pin(ROOT / relative, expected)
        pin(ROOT / 'tools/analyze_original_mpu_not_ready.py', not_ready['analyzer_sha256'])
        if (not_ready['formal_boots'] != 9 or not not_ready['restored'] or
                not_ready['not_ready_no_return_within_8s'] != 3 or
                not_ready['same_call_returns_after_wake'] != 6 or
                not_ready['physical_payload_oracles_passed'] != 9 or
                not_ready['recorded_or_symbolically_validated_edges_added'] != 0 or
                not_ready['submitted_version_equivalence'] != 'unverified'):
            raise ValueError('Not-ready result is incomplete or promoted beyond its measured scope')
        not_ready_test_command = ['python3', '-m', 'unittest', 'discover', '-s', 'tools/tests',
                                  '-p', 'test_e1_not_ready_evidence.py', '-v']
        tests = subprocess.run(not_ready_test_command, cwd=str(ROOT), stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT, timeout=60)
        log_path = e1_root / 'not_ready_evidence_tests.log'
        log_path.write_bytes(tests.stdout)
        if tests.returncode:
            raise ValueError('Not-ready evidence mutation tests failed')
        pin(ROOT / 'tools/tests/test_e1_not_ready_evidence.py'); pin(log_path)
        result['e1_not_ready_followup'] = {k:v for k,v in not_ready.items() if k != 'input_sha256'}
        result['e1_not_ready_evidence_tests_passed'] = int(re.search(rb'Ran (\d+) tests', tests.stdout).group(1))
        result['latest_flash_restoration_verified'] = not_ready['restored']
        result['original_flash_sha256'] = not_ready['original_flash_sha256']
    current_root = BASE / 'e1_current_20261017'
    current_path = current_root / 'evidence_analysis/summary.json'
    if current_path.exists():
        pin(current_path)
        current = json.loads(current_path.read_text())
        for relative, expected in current['input_sha256'].items():
            pin(ROOT / relative, expected)
        pin(ROOT / 'tools/analyze_e1_current_evidence.py', current['script_sha256'])
        for name, expected in current['outputs'].items():
            pin(current_root / 'evidence_analysis' / name, expected)
        if (not current['evidence_consistent'] or current['formal_boots_total'] != 30 or
                not current['all_formal_campaigns_restored'] or current['whole_e1_complete'] or
                current['submission_version_identity_required'] or
                current['new_recorder_outcomes'] or current['new_symbolically_validated_outcomes']):
            raise ValueError('Current-source E1 result has invalid scope or completion status')
        result['e1_current_source_followup'] = {k:v for k,v in current.items() if k != 'input_sha256'}
        result['latest_flash_restoration_verified'] = current['all_formal_campaigns_restored']
    simulation_root = BASE / 'e1_simulation_20261017'
    simulation_path = simulation_root / 'analysis_v2/summary.json'
    if simulation_path.exists():
        pin(simulation_path)
        simulation = json.loads(simulation_path.read_text())
        for relative, expected in simulation['inputs_sha256'].items():
            pin(ROOT / relative, expected)
        pin(ROOT / 'tools/analyze_e1_sensor_simulation.py', simulation['analyzer_sha256'])
        if (not simulation['evidence_consistent'] or simulation['cases'] != 68 or
                not simulation['simulation_campaign_complete'] or simulation['whole_e1_complete'] or
                not simulation['all_strict_playbacks_match'] or
                any(simulation[k] for k in ['physical_validations_added', 'recorder_edges_added',
                    'symbolic_validations_added', 'secure_template_validations_added'])):
            raise ValueError('Peripheral simulation has invalid status or evidence scope')
        command = ['python3', '-m', 'unittest', 'tools.tests.test_e1_sensor_simulation', '-v']
        tests = subprocess.run(command, cwd=str(ROOT), stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=60)
        simulation_log = simulation_root / 'evidence_tests.log'
        simulation_log.write_bytes(tests.stdout)
        if tests.returncode:raise ValueError('Peripheral simulation evidence tests failed')
        pin(ROOT / 'tools/tests/test_e1_sensor_simulation.py');pin(simulation_log)
        result['e1_sensor_simulation_followup'] = {k:v for k,v in simulation.items() if k != 'inputs_sha256'}
        result['e1_sensor_simulation_tests_passed'] = int(re.search(rb'Ran (\d+) tests', tests.stdout).group(1))
    camera_root = BASE / 'e1_camera_20261017'
    camera_path = camera_root / 'analysis/summary.json'
    if camera_path.exists():
        pin(camera_path)
        camera = json.loads(camera_path.read_text())
        for relative, expected in camera['inputs'].items():
            pin(ROOT / relative, expected)
        if (camera['model_cases'] != 206 or camera['strict_api_playbacks'] != 206 or
                not camera['all_playbacks_match'] or camera['advertised_format_checks'] != 42 or
                camera['advertised_format_register_matches'] != 42 or camera['whole_e1_complete'] or
                any(camera[k] for k in ['frames_captured','physical_validations_added','recorder_edges_added',
                    'symbolic_explorations_added','generated_service_deployments_added'])):
            raise ValueError('Camera evidence was mis-scoped or incorrectly promoted')
        command = ['python3','-m','unittest','discover','-s','tools/tests','-p','test_e1_camera_simulation.py','-v']
        tests = subprocess.run(command,cwd=str(ROOT),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=60)
        log_path = out / 'camera_tests.log';log_path.write_bytes(tests.stdout)
        if tests.returncode:raise ValueError('Camera model/evidence regression failed')
        pin(ROOT/'tools/tests/test_e1_camera_simulation.py');pin(log_path)
        result['e1_camera_tests_passed'] = int(re.search(rb'Ran (\d+) tests', tests.stdout).group(1))
        result['e1_camera_followup'] = {k:v for k,v in camera.items() if k!='inputs'}
    integrated_root = BASE / 'e1_integrated_20261017'
    if (integrated_root / 'completion.json').exists():
        path = integrated_root / 'completion.json';pin(path)
        integrated = json.loads(path.read_text())
        for relative, expected in integrated['provenance'].items():pin(ROOT/relative,expected)
        gpio = json.loads((integrated_root/'gpio_predicate_summary.json').read_text())
        for relative, expected in gpio['inputs'].items():pin(ROOT/relative,expected)
        if (gpio['raw_sites']!=65 or gpio['raw_outcomes']!=130 or gpio['paired_observed']!=85 or
                gpio['peripheral_value_dependent_sites']!=0 or gpio['new_exclusions']!=0):
            raise ValueError('Pinned GPIO predicate inventory changed')
        if (integrated['whole_e1_complete'] or integrated['submission_version_identity_required'] or
                integrated['total_model_cases']!=274 or integrated['total_strict_transcript_playbacks']!=274 or
                len(integrated['requirements'])!=6):
            raise ValueError('Integrated E1 status inconsistent')
        for name in ['README.md','coverage_ledger.csv','coverage_ledger.json','state_oracle_runtime.csv',
                     'state_oracle_runtime.json','gpio_predicate_outcomes.csv','gpio_predicate_summary.json',
                     'document_data.json','E1_consolidated_evidence.pdf','e1_consolidated_insert.tex']:
            pin(integrated_root/name)
        if len(json.loads((integrated_root/'state_oracle_runtime.json').read_text()))!=8:
            raise ValueError('Original peripheral class lost from integrated ledger')
        result['e1_integrated_materials'] = {k:v for k,v in integrated.items() if k!='provenance'}
    bridge_root = BASE / 'e1_bridge_completion_20261017'
    if (bridge_root / 'summary.json').exists():
        pin(bridge_root / 'summary.json')
        bridge = json.loads((bridge_root / 'summary.json').read_text())
        for relative, expected in bridge['inputs'].items():pin(ROOT/relative, expected)
        pin(ROOT/'tools/analyze_e1_bridges.py', bridge['analyzer_sha256'])
        if (not bridge['software_and_available_board_campaign_complete'] or
                bridge['whole_original_E1_claim_verified'] or
                bridge['physical_peripheral_validations_added'] or
                bridge['original_generated_service_lineage_added'] or
                bridge['camera']['tfm_calls'] != 246 or bridge['camera']['arm_cases'] != 84 or
                bridge['sensors']['tfm_calls'] != 78 or bridge['sensors']['nominal_all_fields_correct'] != 7 or
                bridge['frozen_files_unchanged'] != 978):
            raise ValueError('New capture/source-service evidence classes are inconsistent')
        for name in ['new_sensor_scopes.json','capture_coverage.csv','sensor_deployment.csv',
                     'state_oracle_runtime.json','manual_engineering.json','camera_mode_contract.json',
                     'document_data.json','E1_capture_and_deployment_addendum.pdf','e1_bridge_insert.tex']:
            pin(bridge_root/name)
        result['e1_new_capture_and_source_deployments'] = {k:v for k,v in bridge.items() if k!='inputs'}
    coverage_root = BASE / 'e1_coverage_complete_20261017'
    if (coverage_root / 'summary.json').exists():
        pin(coverage_root / 'summary.json')
        coverage = json.loads((coverage_root / 'summary.json').read_text())
        for relative, expected in coverage['input_sha256'].items():
            pin(Path(relative) if Path(relative).is_absolute() else ROOT / relative, expected)
        if (not coverage['coverage_reporting_complete'] or
                coverage['whole_original_E1_claim_verified'] or
                coverage['scope_rows'] != 28 or coverage['outcome_rows'] != 1868 or
                coverage['new_native_model_edge_witnesses'] != 76 or
                coverage['new_camera_raw_union_per_elf'] != [78, 80] or
                coverage['new_sensor_physical_peripheral_validations'] or
                coverage['new_camera_physical_peripheral_validations'] or
                coverage['frozen_files_unchanged'] != 978):
            raise ValueError('E1 completed coverage reporting has inconsistent evidence classes')
        for name in ['coverage.csv', 'coverage.json', 'branch_outcomes.csv',
                     'hardware_unvalidated_outcomes.csv', 'scopes.json',
                     'requirement_completion.json', 'E1_coverage_report.pdf', 'e1_coverage_insert.tex']:
            pin(coverage_root / name)
        result['e1_completed_coverage_reporting'] = {k:v for k,v in coverage.items() if k != 'input_sha256'}
    response_root = BASE / 'revision_response_ready_20261017'
    if (BASE / 'revision_completed_20261017/audit.json').exists():
        response_root = BASE / 'revision_completed_20261017'
    if (response_root / 'audit.json').exists():
        for name in ['completion.json', 'audit.json', 'artifact_manifest.json']:
            pin(response_root / name)
        completion = json.loads((response_root / 'completion.json').read_text())
        audit = json.loads((response_root / 'audit.json').read_text())
        for relative, expected in json.loads((response_root / 'artifact_manifest.json').read_text()).items():
            pin(response_root / relative, expected)
        if (not audit['passed'] or not completion['revision_materials_ready'] or
                completion['physical_validation_is_gate'] or
                completion['original_full_system_experiment_claim_verified'] or
                completion['review_groups_addressed'] != 8 or completion['work_packages_reported'] != 7):
            raise ValueError('Current response-readiness scope is inconsistent')
        result['current_revision_materials'] = completion
        result['revision_experiments_complete_in_user_scope'] = completion.get('remaining_experiments_executed', False)
        result['original_claim_statuses'] = result['statuses']
        result['original_claim_remaining'] = result['remaining']
        result['current_scope_remaining'] = ['Integrate the supplied replacement passages and figures into editable manuscript sources; submit the reviewed response.']
        result['scope_note'] = 'plan_complete and original statuses assess old broad claims. New physical validation and submission reconstruction are not gates for the user-directed response package.'
    write_json(out / 'summary.json', result)
    if any(not path.exists() for path in generated):
        raise ValueError('Missing generated follow-up output')
    print(json.dumps({k:v for k,v in result.items() if k != 'input_sha256'}, indent=2))


if __name__ == '__main__':
    main()
