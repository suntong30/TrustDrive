#!/usr/bin/env python3
"""Audit paired SDA captures under a separately declared Table 1 HW policy."""
import argparse
import copy
import csv
import json
from pathlib import Path
import runpy
import shutil

from analyze_mpu_sda_recovery import CASES, validate_native
from check_mpu6050_connection import BIN_HASH, ELF_HASH, PROJECT
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json
from trustdrive_edge_coverage import report


def check_trace(records, stimulus):
    """Require actual, ordered hardware writes/reads, not only success labels."""
    if any(r.get('kind') in ('read_default_zero', 'recording_failure',
                            'control_validation_hardware_fallback_failed') for r in records):
        raise ValueError('Failed physical recording cannot contribute coverage')
    reads = [(i, r) for i, r in enumerate(records)
             if r.get('kind') == 'hardware_read' and r.get('addr') == 0x50842810
             and r.get('pc', 0) & ~1 in (0x42b2, 0x4310)]
    witnesses = [(i, r) for i, r in enumerate(records)
                 if r.get('kind') == 'experimental_gpio_fault_stimulus']
    events = stimulus['events']
    if not stimulus.get('complete') or len(reads) != len(events) or len(witnesses) != len(events):
        raise ValueError('Incomplete physical GPIO trace')
    first = reads[0][0]
    enables = [(i, r) for i, r in enumerate(records[:first])
               if r.get('kind') == 'hardware_write' and r.get('addr') == 0x50009500]
    if not enables or enables[-1][1].get('value') != 0:
        raise ValueError('Physical TWIM disable must precede the first GPIO observation')
    commit_index, commit = enables[-1]
    if commit.get('pc') != 0x3d3e or commit.get('role') != 'config_write':
        raise ValueError('Different source instruction or register classification')
    choices = [r for r in records[:commit_index] if r.get('kind') == 'placement_decision'
               and r.get('addr') == 0x50009500 and r.get('pc') == 0x3d3e]
    if not choices or choices[-1].get('backend') != 'hardware':
        raise ValueError('Declared hardware placement was not exercised')
    for (read_index, read), (witness_index, witness), event in zip(reads, witnesses, events):
        pc = int(event['pc'], 0)
        if read_index >= witness_index or read.get('pc', 0) & ~1 != pc:
            raise ValueError('Physical observation order differs from stimulus')
        if read.get('value') != event['actual_gpio_load']:
            raise ValueError('Stimulus value is not the recorded physical read')
        if any(witness.get(k) != v for k, v in event.items()):
            raise ValueError('Trace witness differs from stimulus evidence')
        expected = event['expected_sda']
        if (event['pin_configuration'] & 0x70f != 0x60d or
                any((event[k] >> 2) & 1 != expected
                    for k in ('pad_after_setup', 'actual_gpio_load'))):
            raise ValueError('Observed SDA pad and CPU load disagree')
        if any(r.get('kind') == 'hardware_write' and r.get('addr') == 0x50009500
               and r.get('value') != 0 for r in records[commit_index + 1:read_index]):
            raise ValueError('TWIM was re-enabled before a recovery read')
    return dict(disable_trace_index=commit_index, first_gpio_read_index=first,
                physical_gpio_reads=len(reads), additional_manual_placement_rules=1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    campaign = args.campaign.resolve()
    manifest = json.loads((campaign / 'manifest.json').read_text())
    inputs = {}

    def pin(path, expected=None):
        actual = digest(path)
        if expected is not None and actual != expected:
            raise ValueError('Changed evidence: ' + str(path))
        inputs[str(path.relative_to(ROOT))] = actual
        return actual

    pin(campaign / 'manifest.json')
    if (not manifest.get('restored') or manifest.get('error') or manifest['repeat'] != 3
            or set(manifest['cases']) != set(CASES) or not manifest['paired_recording']):
        raise ValueError('Requires all three cases, three repetitions and verified restoration')
    pin(campaign / 'original_flash.bin', manifest['original_flash_sha256'])
    pin(campaign / 'restore.log')
    if 'Verify successful.' not in (campaign / 'restore.log').read_text():
        raise ValueError('Physical flash restoration was not verified')
    for name, expected in manifest['source_sha256'].items():
        pin(campaign / 'sources' / Path(name).name, expected)
    frozen_path = ROOT / 'revision_artifacts/unchanged_technique_20261016/subject_manifest.json'
    pin(frozen_path)
    frozen = json.loads(frozen_path.read_text())
    for name, expected in frozen['files'].items():
        if digest(ROOT / name) != expected:
            raise ValueError('Frozen implementation changed: ' + name)
    policy_path = ROOT / manifest['selected_policy']
    pin(policy_path, manifest['selected_policy_sha256'])
    pin(PROJECT / 'placement_policy.py', manifest['default_policy_unchanged'])
    base = runpy.run_path(str(PROJECT / 'placement_policy.py'))['PLACEMENT_POLICY']
    policy = runpy.run_path(str(policy_path))['PLACEMENT_POLICY']
    expected = copy.deepcopy(base)
    expected.setdefault('placement_overrides', []).append(
        dict(kind='mmio_write', addr=0x50009500, backend='hardware'))
    if policy != expected:
        raise ValueError('Policy differs by more than the declared one-register HW choice')
    pin(campaign / 'scope.json', manifest['scope_sha256'])
    baseline = ROOT / 'revision_artifacts/mpu6050_hardware_coverage_20261016'
    raw_path = baseline / 'contract_audit/edge_audit.csv'
    hw_path = baseline / 'hardware_branch_outcomes.csv'
    pin(raw_path); pin(hw_path)
    raw = list(csv.DictReader(raw_path.open()))
    hw = list(csv.DictReader(hw_path.open()))
    allowed = {(r['source'], r['destination']) for r in raw}
    recorded = {(r['source'], r['destination']) for r in raw if r['raw_observed'] == 'True'}
    retained_hw = {(r['source'], r['destination']) for r in hw
                   if not r['rule_id'] and r['category'] != 'lifecycle_derived'}
    raw_hw = {(r['source'], r['destination']) for r in hw if r['category'] != 'lifecycle_derived'}
    if (len(allowed), len(recorded), len(retained_hw), len(raw_hw)) != (344, 135, 34, 54):
        raise ValueError('Baseline denominator changed')
    seen, union, native_union, rows = set(), set(), set(), []
    for item in manifest['runs']:
        key = (item['case'], item['repeat'])
        if key in seen or item.get('error') or not item.get('paired_recording_passed'):
            raise ValueError('Duplicate or unsuccessful pair')
        seen.add(key)
        directory = ROOT / item['directory']
        if directory.parent != campaign:
            raise ValueError('Run outside campaign')
        pin(directory / 'native.json', item['native_sha256'])
        native = json.loads((directory / 'native.json').read_text())
        if native['case'] != key[0]:
            raise ValueError('Native case label mismatch')
        native_edges = validate_native(native)
        native_union |= native_edges
        pin(directory / 'recorded.json', item['recorded_sha256'])
        recorded_run = json.loads((directory / 'recorded.json').read_text())
        rec = directory / 'recorder'
        for filename, field in [('sda-stimulus.json', 'stimulus_sha256'),
                                ('capture_manifest.json', 'capture_manifest_sha256'),
                                ('trustdrive_trace.jsonl', 'trace_sha256'),
                                ('qemu_err.txt', 'qemu_log_sha256')]:
            pin(rec / filename, recorded_run[field])
        capture = json.loads((rec / 'capture_manifest.json').read_text())
        capture_policy = dict(capture['policy'])
        trace_file = capture_policy.pop('trace_file', None)
        if capture_policy != json.loads(json.dumps(policy)) or trace_file != str(rec / 'trustdrive_trace.jsonl'):
            raise ValueError('Capture did not use the declared policy')
        if (capture['elf_sha256'] != ELF_HASH or capture['binary_sha256'] != BIN_HASH
                or not all(capture.get(k) is True for k in ('recording_complete',
                           'hardware_image_verified', 'hardware_read_cache_disabled'))):
            raise ValueError('Capture identity or completion failed')
        exits = [b for b in capture['boundaries'] if b['name'] == 'recorder_end']
        if (len(exits) != 1 or exits[0]['r0'] & 0xffffffff != 0xfffffffb
                or capture['mpu_before'] != capture['mpu_after']):
            raise ValueError('Recorded return/output differs from the original transaction')
        stimulus = json.loads((rec / 'sda-stimulus.json').read_text())
        if (stimulus['case'] != key[0] or
                [(x['pc'], x['expected_sda']) for x in stimulus['events']] !=
                [(x['pc'], x['expected_sda']) for x in native['stimulus']['events']]):
            raise ValueError('Native and recorder received different stimulus sequences')
        records = [json.loads(s) for s in (rec / 'trustdrive_trace.jsonl').open() if s.strip()]
        ordering = check_trace(records, stimulus)
        coverage = report(PROJECT / 'zephyr.elf', campaign / 'scope.json', rec)
        stored = json.loads((directory / 'coverage.json').read_text())
        if coverage != stored:
            raise ValueError('Saved coverage differs from fresh raw-trace recomputation')
        pin(directory / 'coverage.json')
        edges = {tuple(e) for e in coverage['details'][0]['observed_edges']}
        denominator = edges | {tuple(e) for e in coverage['details'][0]['unobserved_edges']}
        if (denominator != allowed or not native_edges <= edges or
                coverage['rows'][0]['completed_executions'] != 1 or
                coverage['whole_capture_validation']['recording_failures']):
            raise ValueError('Paired edges, denominator or capture completeness differ')
        union |= edges
        rows.append(dict(case=key[0], repeat=key[1], recorded_edges=len(edges),
                         native_witnesses_in_recorder=len(native_edges),
                         output_unchanged=True, return_value=-5, **ordering))
    if seen != {(case, n) for case in CASES for n in range(1, 4)}:
        raise ValueError('Missing formal repeated cases')
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=False)
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    for script in ['analyze_mpu_sda_recovery.py', 'trustdrive_edge_coverage.py']:
        pin(ROOT / 'tools' / script)
    pin(ROOT / 'tools/tests/test_e1_sda_evidence.py')
    pin(ROOT / 'revision_artifacts/e1_closure_20261017/evidence_tests.log')
    write_csv(out / 'runs.csv', rows)
    write_csv(out / 'new_paired_edges.csv', [dict(source=a, destination=b,
        in_hardware_completion_subset=(a, b) in retained_hw,
        additionally_witnessed_on_native_cpu=(a, b) in native_union)
        for a, b in sorted(union - recorded)])
    summary = dict(paired_runs=len(rows), restored=True,
        original_flash_sha256=manifest['original_flash_sha256'],
        unchanged_frozen_files=len(frozen['files']), elf_sha256=ELF_HASH,
        default_policy_raw_coverage=[len(recorded), len(allowed)],
        variant_only_raw_coverage=[len(union), len(allowed)],
        union_across_declared_policies_raw_coverage=[len(recorded | union), len(allowed)],
        default_policy_hardware_completion_raw=[len(recorded & raw_hw), len(raw_hw)],
        union_across_policies_hardware_completion_raw=[len((recorded | union) & raw_hw), len(raw_hw)],
        default_policy_hardware_completion_retained=[len(recorded & retained_hw), len(retained_hw)],
        union_across_policies_hardware_completion_retained=[len((recorded | union) & retained_hw), len(retained_hw)],
        additional_manual_placement_rules=1,
        new_paired_edges=[list(e) for e in sorted(union - recorded)],
        new_edges_with_selected_native_cpu_witness=[list(e) for e in sorted((union - recorded) & native_union)],
        new_recorder_edges_without_selected_native_cpu_witness=[list(e) for e in sorted(union - recorded - native_union)],
        remaining_unobserved_hardware_outcomes=[list(e) for e in sorted(retained_hw - (recorded | union))],
        symbolic_candidate_validations_added=0, secure_template_deployments_added=0,
        technique_mapping='Original paper Table 1 permits HW for configuration writes. Existing override interface selects HW for TWIM.ENABLE only. Default frozen implementation/policy preserved.',
        limits=['Explicit manual policy variant; default-policy failure remains a result.',
                'Paired recorder and selected native branches, not generated-service coverage.',
                'Debug-stepped real MCU GPIO stimulus, not a faulty external sensor or a latency measurement.'],
        campaign=str(campaign.relative_to(ROOT)), input_sha256=inputs,
        analyzer_sha256=digest(Path(__file__)))
    write_json(out / 'summary.json', summary)
    print(json.dumps({k: v for k, v in summary.items() if k != 'input_sha256'}, indent=2))


if __name__ == '__main__':
    main()
