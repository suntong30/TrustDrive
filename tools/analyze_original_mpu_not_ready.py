#!/usr/bin/env python3
"""Verify physical not-ready and same-call wake-up evidence without changing scope."""
import argparse
import csv
import json
from pathlib import Path
import shutil

from run_original_mpu_subject import decode
from run_original_mpu_not_ready import CASES, BUILD
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json
from trustdrive_edge_coverage import Firmware, make_scope

HARDWARE_SITES = {
    0x2d7c: 'MPU INT_STATUS.DATA_RDY_INT read through the real I2C transfer',
    0x2d8c: 'I2C sample-read return determines retry versus publishing output',
    0x31c2: 'TWIM EVENTS_SUSPENDED wait',
    0x3278: 'TWIM EVENTS_STOPPED wait',
    0x329a: 'TWIM RXD.AMOUNT versus requested length',
}


def validate_run(row, before_bytes, during_bytes, after_bytes):
    case = row['case']
    if case not in CASES or row.get('error') or row.get('cleanup_error'):
        raise ValueError('Failed or unknown physical case')
    if not all(row.get(k) is True for k in ('completed', 'evidence_cleared', 'normal_prefix_passed',
                                           'sensor_power_restored', 'stack_restored',
                                           'output_matches_physical_payload')):
        raise ValueError('Missing completed physical control/recovery evidence')
    before, after = decode(before_bytes), decode(after_bytes)
    if (not before['initialized'] or before['count'] != 1 or after['count'] != 2
            or not after['initialized'] or before['rows'][0] != after['rows'][0]
            or row['client_count_after_return'] != 2
            or any(r['operation'] != 0 or r['psa_status'] != 0 or r['sensor_status'] != 0
                   for r in after['rows'])):
        raise ValueError('Raw client evidence does not prove two successful original fetches')
    if row['who_am_i'] != 0x68 or row['power_before'] & 0x60:
        raise ValueError('Wrong physical sensor identity/initial power mode')
    power = row['power_before']
    expected = [('read', 0x75, 0x68), ('read', 0x6b, power)]
    if CASES[case]:
        expected += [('write', 0x6b, power | 0x40), ('read', 0x6b, power | 0x40)]
    expected += [('read', 0x3a, row['clear_status_read'])]
    if CASES[case]:
        expected += [('write', 0x6b, power), ('read', 0x6b, power)]
    actual = []
    for transfer in row['fixture_transfers']:
        if (not all(transfer.get(k) is True for k in ('completed', 'config_restored', 'scratch_restored'))
                or transfer.get('error') or transfer['error_event'] != 0
                or transfer['error_source'] != 0 or transfer['stopped_event'] != 1):
            raise ValueError('Physical fixture transfer failed or did not restore temporary state')
        is_read = transfer['operation'] == 'read'
        if (transfer['tx_amount'] != (1 if is_read else 2)
                or is_read and transfer['rx_amount'] != 1):
            raise ValueError('Fixture I2C transfer length is not physically confirmed')
        actual.append((transfer['operation'], transfer['register'],
                       transfer['value_read'] if is_read else transfer['value_written']))
    if actual != expected:
        raise ValueError('Fixture did not execute the declared physical power/status sequence')
    statuses, edges = [], set()
    for witness in row['readiness_witnesses']:
        status = witness['physical_dma_status'] & 1
        zero = bool(witness['xpsr'] & (1 << 30))
        dest = '0x2d60' if status == 0 else '0x2d7e'
        if (witness['pc'] != '0x2d7c' or witness['tx_register'] != 0x3a
                or witness['rx_amount'] != 1 or witness['r3'] != status
                or witness['original_stack_status'] != status or zero != (status == 0)
                or witness['next_pc'] != dest):
            raise ValueError('Physical DMA, original stack, CPU flags and readiness branch disagree')
        statuses.append(status); edges.add(('0x2d7c', dest))
    if not statuses or statuses[-1] != 1 or 1 in statuses[:-1]:
        raise ValueError('Readiness witnesses do not end at the original ready transition')
    if CASES[case]:
        if (not row['injected_sensor_sleep'] or row['sleep_readback'] != power | 0x40
                or row['power_after_wake'] != power or statuses[:4] != [0, 0, 0, 0]
                or row['returned_during_not_ready_window']
                or row['uninterrupted_observation_seconds'] < CASES[case]
                or row['client_count_after_window'] != 1
                or row['output_after_window'] != row['output_before']):
            raise ValueError('Persistent physical not-ready observation not established')
        if during_bytes is None:
            raise ValueError('Missing raw observation-window client evidence')
        during = decode(during_bytes)
        if during['count'] != 1 or during['rows'] != before['rows'] or during['phase'] != 100:
            raise ValueError('Client returned or changed while the sensor was not ready')
    elif row['injected_sensor_sleep'] or during_bytes is not None:
        raise ValueError('Awake control was mislabeled as a sleep experiment')
    branch = row['sample_result_branch']
    flags = branch['xpsr']
    if (branch['pc'] != '0x2d8c' or branch['next_pc'] != '0x2d8e' or branch['r0'] != 0
            or bool(flags & (1 << 31)) != bool(flags & (1 << 28))):
        raise ValueError('Sample-result branch flags do not prove original success outcome')
    edges.add(('0x2d8c', '0x2d8e'))
    payload = row['sample_dma_hex']
    output = bytes.fromhex(row['output_after'])
    if (len(bytes.fromhex(payload)) != 14 or payload != row['sample_stack_hex']
            or (output[:6] + output[8:16]).hex() != payload
            or row['sample_rx_amount'] != 14 or row['sample_tx_register'] != 0x3b
            or any(row[k] != 0 for k in ('sample_transport_return', 'function_return',
                                         'psa_return', 'client_sensor_return'))):
        raise ValueError('Output/return lacks matching physical sample provenance')
    return edges


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    campaign = args.campaign.resolve(); out = args.output.resolve()
    manifest = json.loads((campaign / 'manifest.json').read_text())
    inputs = {}

    def pin(path, expected=None):
        actual = digest(path)
        if expected is not None and expected != actual:
            raise ValueError('Evidence changed: ' + str(path))
        inputs[str(path.relative_to(ROOT))] = actual
        return actual

    pin(campaign / 'manifest.json')
    if (manifest.get('error') or not manifest['restored'] or manifest['repeat'] != 3
            or set(manifest['cases']) != set(CASES) or manifest['paper_technique_changed']):
        raise ValueError('Requires complete, restored 3-by-3 campaign')
    pin(campaign / 'original_flash.bin', manifest['original_flash_sha256'])
    pin(campaign / 'restore.log')
    if 'Verify successful.' not in (campaign / 'restore.log').read_text():
        raise ValueError('Flash restoration is not physically verified')
    pin(campaign / 'run_original_mpu_not_ready.py', manifest['runner_sha256'])
    pin(ROOT / 'tools/run_original_mpu_not_ready.py', manifest['runner_sha256'])
    pin(BUILD / 'build.json', manifest['build_sha256'])
    build = json.loads((BUILD / 'build.json').read_text())
    for name, info in build['binaries'].items(): pin(BUILD / name, info['sha256'])
    for name, expected in build['sources'].items(): pin(BUILD / 'sources' / name, expected)
    identity = json.loads((BUILD / 'sources/subject_identity.json').read_text())
    for item in identity['files']:
        pin(ROOT / item['original'], item['sha256'])
        pin(BUILD / 'sources' / item['copy'], item['sha256'])
    frozen_path = ROOT / 'revision_artifacts/unchanged_technique_20261016/subject_manifest.json'
    pin(frozen_path)
    frozen = json.loads(frozen_path.read_text())
    for name, expected in frozen['files'].items():
        if digest(ROOT / name) != expected:
            raise ValueError('Frozen implementation changed: ' + name)
    scope_path = ROOT / 'revision_artifacts/e1_closure_20261017/archived_mpu_scope.json'
    pin(scope_path)
    scope = json.loads(scope_path.read_text())
    elf = ROOT / scope['elf_path']; pin(elf, scope['elf_sha256'])
    fw = Firmware(elf)
    selected, allowed, unresolved = make_scope(fw, scope['transactions'][0])
    if (allowed != {tuple(int(x, 0) for x in e) for e in scope['edges']}
            or len(allowed) != 18 or unresolved or scope['exclusions']):
        raise ValueError('Archived-image denominator differs from frozen scope')
    seen, union, rows = set(), set(), []
    for item in manifest['runs']:
        key = (item['case'], item['repeat'])
        if key in seen or item.get('error') or not item['completed'] or not item['sensor_power_restored']:
            raise ValueError('Duplicate or failed physical case')
        seen.add(key)
        directory = ROOT / item['directory']
        if directory.parent != campaign: raise ValueError('Case outside campaign')
        pin(directory / 'result.json', item['result_sha256'])
        row = json.loads((directory / 'result.json').read_text())
        if row['case'] != key[0]: raise ValueError('Case label mismatch')
        for name, expected in row['raw_sha256'].items(): pin(directory / name, expected)
        during = directory / 'not_ready.bin'
        edges = validate_run(row, (directory / 'before.bin').read_bytes(),
                             during.read_bytes() if during.exists() else None,
                             (directory / 'after.bin').read_bytes())
        if not {tuple(int(x, 0) for x in e) for e in edges} <= allowed:
            raise ValueError('Native witness is outside declared binary scope')
        union |= edges
        rows.append(dict(case=key[0], repeat=key[1],
            sleep_injected=row['injected_sensor_sleep'],
            uninterrupted_observation_seconds=row.get('uninterrupted_observation_seconds'),
            returned_during_not_ready_window=row.get('returned_during_not_ready_window'),
            same_call_return_after_wake=0 if CASES[key[0]] else None,
            output_verified_against_physical_dma=True, original_sensor_power_restored=True,
            selected_native_branch_outcomes=len(edges)))
    if seen != {(case, n) for case in CASES for n in range(1, 4)}:
        raise ValueError('Missing physical repeated cases')
    out.mkdir(parents=True, exist_ok=False)
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    for name in ['run_original_mpu_subject.py', 'trustdrive_edge_coverage.py']:
        pin(ROOT / 'tools' / name)
    write_csv(out / 'runs.csv', rows)
    write_csv(out / 'branch_outcomes.csv', [dict(source=hex(a), destination=hex(b),
        function='/'.join(fw.functions[fw.owner(a)]['names']),
        hardware_or_completion_site=a in HARDWARE_SITES,
        selected_native_witness=(hex(a), hex(b)) in union,
        origin=HARDWARE_SITES.get(a, 'CPU memory-copy control; outside manual hardware subset'))
        for a, b in sorted(allowed)])
    summary = dict(campaign=str(campaign.relative_to(ROOT)), formal_boots=len(rows),
        awake_controls=3, delayed_ready_cases=3, persistent_not_ready_cases=3,
        not_ready_no_return_within_8s=3, same_call_returns_after_wake=6,
        physical_payload_oracles_passed=9, original_sensor_power_restored_all=True,
        restored=True, original_flash_sha256=manifest['original_flash_sha256'],
        unchanged_archived_source_files=len(identity['files']), unchanged_frozen_files=len(frozen['files']),
        elf_sha256=scope['elf_sha256'], raw_branch_sites=9, raw_branch_outcomes=18,
        manually_classified_hardware_sites=len(HARDWARE_SITES), hardware_outcomes=2 * len(HARDWARE_SITES),
        selected_native_witnessed_outcomes=[list(e) for e in sorted(union)],
        untraced_outcomes_are_not_proven_infeasible=True,
        recorded_or_symbolically_validated_edges_added=0,
        submitted_version_equivalence='unverified',
        interpretation='The unchanged archived service repeatedly observes physical not-ready status and does not return within the 8-second external window. After the physical sensor is awakened, the same in-flight call returns verified device data. The observation window is not an implemented service timeout.',
        limits=['Selected native branches only, not whole-path instruction coverage or recorder evidence.',
                'Different secure ELF from the native 344-outcome recorder image; never pool denominators.',
                'Privileged reversible sensor configuration stimulus, not a demonstrated nonsecure attacker capability.',
                'Debug-stepped runs do not supply performance samples or prove a finite bound for indefinite sleep.'],
        input_sha256=inputs, analyzer_sha256=digest(Path(__file__)))
    write_json(out / 'summary.json', summary)
    print(json.dumps({k:v for k,v in summary.items() if k != 'input_sha256'}, indent=2))


if __name__ == '__main__':
    main()
