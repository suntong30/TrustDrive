#!/usr/bin/env python3
"""Verify native SDA recovery witnesses without inflating recorder coverage."""
import argparse
import csv
import json
from pathlib import Path
import shutil

from concolic import mpu_revision as mpu
from check_mpu6050_connection import BIN_HASH, ELF_HASH
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json

CASES = ('control', 'release_after_nine', 'held_through_final_read')


def validate_native(data):
    case = data['case']
    if case not in CASES or data.get('error'):
        raise ValueError('Unknown or failed native case')
    if (data['elf_sha256'] != ELF_HASH or data['binary_sha256'] != BIN_HASH or
            not all(data.get(k) is True for k in
                    ('completed', 'hardware_image_verified', 'cache_disabled', 'timeout_observed', 'output_unchanged')) or
            data['wait_return'] != -11 or data['return_value'] != -5 or data['before'] != data['after']):
        raise ValueError('Native identity, timeout, completion or output oracle failed')
    events = data['stimulus']['events']
    loops = 1 if case == 'control' else 9
    if ([int(e['pc'], 0) for e in events] != [0x42b2] * loops + [0x4310] or
            not data['stimulus']['complete'] or data['stimulus']['case'] != case):
        raise ValueError('Incomplete physical SDA observation sequence')
    for index, event in enumerate(events):
        high = case == 'control' or (case == 'release_after_nine' and index == loops)
        if (event['pin_configuration'] & 0x70f != 0x60d or
                event['expected_sda'] != int(high) or
                any(((event[k] >> 2) & 1) != int(high) for k in ('pad_after_setup', 'actual_gpio_load'))):
            raise ValueError('Real pad, original CPU load and expected stimulus disagree')
    expected_clock = [] if case == 'control' else [(0, 0), (1, 0)] * 9
    if [(e['scl'], e['sda']) for e in data['clock_levels']] != expected_clock:
        raise ValueError('Nine physical recovery-clock pairs not witnessed')
    edges = []
    for event in data['branch_witnesses']:
        pc, dest, flags = int(event['pc'], 0), int(event['next_pc'], 0), event['xpsr']
        if pc == 0x42b8:
            expected = 0x42e4 if flags & (1 << 31) else 0x42ba  # BMI
        elif pc == 0x42e2:
            expected = 0x42e4 if flags & (1 << 30) else 0x42a8  # BNE
        else:
            raise ValueError('Unexpected witness branch')
        if dest != expected:
            raise ValueError('CPU branch outcome contradicts recorded flags')
        edges.append((hex(pc), hex(dest)))
    expected_edges = [('0x42b8', '0x42e4')] if case == 'control' else [
        pair for n in range(9) for pair in
        [('0x42b8', '0x42ba'), ('0x42e2', '0x42a8' if n < 8 else '0x42e4')]]
    if edges != expected_edges:
        raise ValueError('Recovery loop trace differs from the declared case')
    # This compiler only defines the low byte of the bool return register.
    if int(data['bus_recovery_return'], 0) & 0xff != int(case == 'held_through_final_read'):
        raise ValueError('Bus-recovery result disagrees with the final pad level')
    post = data['post_fault']
    oracle = mpu.output_oracle('normal', post['before'], post['after'], post['return_value'],
                              post['payloads'], post['hardware_events'])
    if not post['returned'] or not oracle['passed'] or oracle != post['oracle']:
        raise ValueError('Same-boot post-fault physical payload verification failed')
    return set(edges)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    campaign, out = args.campaign.resolve(), args.output.resolve()
    manifest = json.loads((campaign / 'manifest.json').read_text())
    inputs = {}

    def pin(path, expected=None):
        actual = digest(path)
        if expected is not None and actual != expected:
            raise ValueError('Changed evidence: ' + str(path))
        inputs[str(path.relative_to(ROOT))] = actual
        return actual

    pin(campaign / 'manifest.json')
    if (not manifest['restored'] or manifest.get('error') or manifest['repeat'] != 3 or
            set(manifest['cases']) != set(CASES) or manifest['paired_recording']):
        raise ValueError('Requires complete three-repeat native-only campaign')
    pin(campaign / 'original_flash.bin', manifest['original_flash_sha256'])
    pin(campaign / 'restore.log')
    if 'Verify successful.' not in (campaign / 'restore.log').read_text():
        raise ValueError('Missing physical flash restoration verification')
    for name, expected in manifest['source_sha256'].items():
        pin(campaign / 'sources' / Path(name).name, expected)
    baseline = ROOT / 'revision_artifacts/mpu6050_hardware_coverage_20261016'
    raw_path = baseline / 'contract_audit/edge_audit.csv'
    hw_path = baseline / 'hardware_branch_outcomes.csv'
    for p in (raw_path, hw_path, baseline / 'summary.json'):
        pin(p)
    raw = list(csv.DictReader(raw_path.open()))
    hw = list(csv.DictReader(hw_path.open()))
    allowed = {(r['source'], r['destination']) for r in raw}
    recorded = {(r['source'], r['destination']) for r in raw if r['raw_observed'] == 'True'}
    if len(allowed) != 344 or len(recorded) != 135:
        raise ValueError('Baseline raw scope changed')
    union, seen, rows = set(), set(), []
    for item in manifest['runs']:
        key = (item['case'], item['repeat'])
        if key in seen or item.get('error') or not item['completed']:
            raise ValueError('Duplicate or failed run')
        seen.add(key)
        path = ROOT / item['directory'] / 'native.json'
        if path.parent.parent != campaign:
            raise ValueError('Run outside the declared campaign')
        pin(path, item['native_sha256'])
        data = json.loads(path.read_text())
        if data['case'] != item['case']:
            raise ValueError('Case label mismatch')
        edges = validate_native(data)
        if not edges <= allowed:
            raise ValueError('Witness outside frozen conditional-outcome scope')
        union |= edges
        rows.append(dict(case=key[0], repeat=key[1], loop_reads=data['stimulus']['loop_reads'],
            recovery_clock_pairs=len(data['clock_levels']) // 2, timeout_return=data['return_value'],
            recovery_failed=bool(int(data['bus_recovery_return'], 0) & 0xff),
            output_unchanged=True, post_fault_return=0, post_fault_payload_verified=True,
            unique_native_edges=len(edges)))
    if seen != {(c, r) for c in CASES for r in range(1, 4)}:
        raise ValueError('Missing repeated cases')
    new = union - recorded
    hw_retained = {(r['source'], r['destination']) for r in hw
                   if not r['rule_id'] and r['category'] != 'lifecycle_derived'}
    hw_recorded = recorded & hw_retained
    out.mkdir(parents=True, exist_ok=False)
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    write_csv(out / 'runs.csv', rows)
    write_csv(out / 'native_branch_witnesses.csv', [dict(source=a, destination=b,
        previously_recorded=(a, b) in recorded, in_hardware_completion_subset=(a, b) in hw_retained)
        for a, b in sorted(union)])
    summary = dict(campaign=str(campaign.relative_to(ROOT)), native_runs=len(rows),
        native_oracles_passed=len(rows), post_fault_reads_passed=len(rows), restored=True,
        elf_sha256=ELF_HASH, evidence_class='physical_onchip_gpio_fault_stimulus',
        native_unique_edges=len(union), new_native_edges=[list(e) for e in sorted(new)],
        recorder_raw_coverage=[len(recorded), len(allowed)],
        recorder_hardware_completion_coverage=[len(hw_recorded), len(hw_retained)],
        recorder_plus_separate_native_witnesses=[len(recorded | union), len(allowed)],
        hardware_completion_plus_separate_native_witnesses=[len((recorded | union) & hw_retained), len(hw_retained)],
        scope='Selected physical CPU branch witnesses. No increase in paired-recorder/template coverage; no symbolic feasibility or generated-service claim.',
        stimulus_limit='Open-drain output of the attached MCU drives its real SDA pad. Not an independently faulty external sensor.',
        timing_limit='Debugger single stepping; not native-speed timing or performance data.',
        input_sha256=inputs, analyzer_sha256=digest(Path(__file__)))
    write_json(out / 'summary.json', summary)
    print(json.dumps({k: v for k, v in summary.items() if k != 'input_sha256'}, indent=2))


if __name__ == '__main__':
    main()
