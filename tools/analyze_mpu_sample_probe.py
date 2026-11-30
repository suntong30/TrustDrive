#!/usr/bin/env python3
"""Audit all 14 payload bytes and per-boot variance of the revision TF-M probe."""
import argparse
import json
from pathlib import Path
import struct

from summarize_revision import parse_memory, tfm_summary, write_csv, write_json
from trustdrive_edge_coverage import sha256
from analyze_pointer_probe import analyze as analyze_pointers


def payload_checks(call, payload):
    if len(payload) != 16 or payload[0] != call['byte0']:
        raise ValueError('Payload and call records disagree')
    ok = call['psa_status'] == 0
    if call['command'] == 0:
        return 'startup_identity_and_awake', bool(ok and call['result'] == 0
                                                and payload[0] == 0x68 and not payload[1] & 0x40)
    if call['command'] == 1 and call['iteration'] < 30:
        return 'sample', bool(ok and call['result'] == 0 and call['tx_amount'] == 1
            and call['rx_amount'] == 14 and call['error_source'] == 0 and call['stop_ack'] == 1
            and call['quarantined'] == 0 and payload[14:] == b'\0\0')
    if call['command'] in (2, 3):
        return 'address_nack', bool(ok and call['result'] == -5 and call['error_source'] == 2
            and call['stop_ack'] == 1 and call['quarantined'] == 0 and payload == bytes(16))
    if call['command'] == 4:
        return 'forced_timeout', bool(ok and call['result'] == -110 and call['quarantined'] == 1
                                      and call['stop_ack'] == 0 and payload == bytes(16))
    if call['command'] == 1 and call['iteration'] == 31:
        return 'quarantine_rejection', bool(ok and call['result'] == -16 and call['quarantined'] == 1
                                            and call['polls'] == 0 and payload == bytes(16))
    raise ValueError('Unexpected test command/iteration')


def analyze(directory, output):
    output.mkdir(parents=True, exist_ok=True)
    base = tfm_summary(directory, output)
    manifest = base['manifest']
    if (manifest.get('payload_register'), manifest.get('payload_length')) != (0x3b, 14):
        raise ValueError('This analyzer requires the sample probe, not the WHO_AM_I image')
    rows, totals = [], {}
    for boot, run in enumerate(manifest['runs'], 1):
        location = Path(run['directory'])
        if sha256(location / 'payloads.bin') != run['payloads_sha256']:
            raise ValueError('Payload evidence hash mismatch')
        raw = (location / 'payloads.bin').read_bytes()
        if len(raw) != 109 * 16:
            raise ValueError('Incomplete payload RAM capture')
        calls = parse_memory((location / 'measurements.bin').read_bytes())['calls']
        for index, call in enumerate(calls):
            payload = raw[index*16:(index+1)*16]
            category, passed = payload_checks(call, payload)
            totals.setdefault(category, {'n': 0, 'passed': 0})
            totals[category]['n'] += 1
            totals[category]['passed'] += int(passed)
            row = {'boot': boot, 'call_index': index, 'command': call['command'],
                   'iteration': call['iteration'], 'category': category, 'passed': passed,
                   'payload_hex': payload.hex(), 'result': call['result'], 'elapsed_us': call['elapsed_us']}
            values = struct.unpack('>7h', payload[:14]) if category == 'sample' and passed else [None]*7
            row.update(zip(('accel_x_raw', 'accel_y_raw', 'accel_z_raw', 'temperature_raw',
                            'gyro_x_raw', 'gyro_y_raw', 'gyro_z_raw'), values))
            rows.append(row)
    write_csv(output / 'sample_payloads.csv', rows)
    base['payload_checks'] = totals
    base['analysis_script_sha256'] = sha256(Path(__file__))
    base['statistics_script_sha256'] = sha256(Path(__file__).with_name('summarize_revision.py'))
    base['manifest_sha256'] = sha256(directory / 'manifest.json')
    base['sample_count'] = totals.get('sample', {}).get('passed', 0)
    base['all_assertions_passed'] = bool(manifest['restored'] and len(base['runs']) == 3
        and all(run.get('request_assertions_passed') and all((
            run['outcomes']['forced_timeout_quarantined'],
            run['outcomes']['post_quarantine_rejected_without_mmio'],
            run['outcomes']['psa_alive_after_timeout'])) for run in base['runs'])
        and totals.get('sample') == {'n': 90, 'passed': 90}
        and totals.get('address_nack') == {'n': 180, 'passed': 180}
        and all(item['n'] == item['passed'] for item in totals.values())
        and base['malformed_passed'] == base['malformed_total'] == 24
        and base['verified_ns_mmio_denials'] == 3)
    if 'pointer_ram_bytes' in manifest:
        base['pointer_tests'] = analyze_pointers(directory, output / 'pointers')
        base['all_assertions_passed'] &= base['pointer_tests']['all_checks_passed']
    base['limitations'] = [
        'Manually integrated guarded polling runtime, not final historical generator output.',
        'Native firmware prepared the sensor; secure startup checks identity and SLEEP=0 only.',
        'MCU resets are independent boots; sensor power was not cycled between boots.',
        'No sensor calibration, sample freshness, FIFO branch, native IRQ race, DMA attack or encryption test.',
        'Return/amount/STOP/payload-length checks confirm observed transfers, not all control paths.',
        'Raw plaintext reaches the NS lab client; this is not a confidentiality experiment.']
    if 'generated_wrapper' in manifest:
        base['limitations'][0] = ('Restricted capture-derived MPU wrapper using the manually reviewed '
                                 'bounded polling runtime; not the historical IRQ-preserving generator.')
    write_json(output / 'summary.json', base)
    return base


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    result = analyze(args.directory, args.directory / 'analysis')
    print(json.dumps({key: result[key] for key in ('sample_count', 'payload_checks',
                       'all_assertions_passed', 'malformed_passed', 'verified_ns_mmio_denials', 'latency')},
                     indent=2, sort_keys=True))
    return int(not result['all_assertions_passed'])


if __name__ == '__main__':
    raise SystemExit(main())
