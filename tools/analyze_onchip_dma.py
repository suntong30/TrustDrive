#!/usr/bin/env python3
"""Audit DMA controls and actual SPU denials, keeping fatal faults distinct."""
import argparse
import json
from pathlib import Path
import shutil
import struct

from run_onchip_dma import CASES, PATTERN, decode, symbols
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json


def validate_run(row, raw, fault, ns, physical, spu_handler):
    data = decode(raw)
    saved = list(struct.unpack('<31I', fault))
    if row.get('error') or data != row['decoded'] or saved != row['fault_words']:
        raise ValueError('Capture failed or raw evidence disagrees with its decode')
    case = row['case']
    if data['case'] != case or not row['fresh_ready'] or not row['diagnostics_cleared']:
        raise ValueError('Stale/mislabeled evidence')
    before, after, final = (row[k] for k in ('before_dma', 'after_dma', 'final'))
    if (int(before['dscsr'], 0) & (1 << 16) or int(before['xpsr'], 0) & 0x1ff or
            not data['pre_service_controls_ok']):
        raise ValueError('Actual NS-thread origin and healthy service prerequisites missing')
    device = 'pwm' if case < 3 else 'adc'
    if before[device + '_permission'] & 16 or not before['ram_permission'] & 16:
        raise ValueError('DMA device / RAM security attribution is wrong')
    for evidence in (before, after, final):
        if evidence['canary_hex'] != PATTERN.hex():
            raise ValueError('Secure canary changed')
        if any(evidence[k] != before[k] for k in ('pwm_permission', 'adc_permission', 'ram_permission')):
            raise ValueError('Security permissions changed')
    if not row['canary_unchanged'] or not row['permissions_unchanged']:
        raise ValueError('Saved integrity assertions disagree')
    pointer_field = 'pwm_sequence_pointer' if case < 3 else 'adc_result_pointer'
    count_field = 'pwm_sequence_count' if case < 3 else 'adc_result_count'
    if case in (0, 3):
        expected_pointer = ns['td_dma_ns_sequence' if case == 0 else 'td_dma_ns_result'][0]
        if (not data['completed'] or not data['service_controls_ok'] or not row['dma_function_returned'] or
                row['observed_spu_denial'] or row['spu_handler_reached'] or any(saved) or
                data['event_end'] != 1 or data['stopped'] != 1 or data['target_ptr'] != expected_pointer or
                int(after[pointer_field], 0) != expected_pointer or after[count_field] != 1 or
                after['spu_ram_error'] or after['spu_periph_error']):
            raise ValueError('Positive DMA / subsequent-service control incomplete')
        if case == 0:
            if (not 0.24 < data['high_fraction'] < 0.26 or len(data['periods_us']) < 4 or
                    any(abs(period - 1000) > 1 for period in data['periods_us']) or
                    data['observed_ticks'] < 128000):
                raise ValueError('Actual PWM output control not observed')
        elif (data['amount'] != 1 or data['ns_result'] >> 16 != 0xa5a5 or
                not 0 < (data['ns_result'] & 0xffff) < 4096):
            raise ValueError('Actual bounded ADC DMA write control not observed')
        return 'normal_return_and_service_healthy'
    expected_pointer = physical if case in (1, 4) else physical | 0x10000000
    preclear = row['spu_before_clear']
    entry, length = ns['dma_read' if case < 3 else 'dma_write']
    entry &= ~1
    if (not row['observed_spu_denial'] or not row['spu_handler_reached'] or
            row['dma_function_returned'] or data['completed'] or data['service_controls_ok'] or
            data['post_service_control_completed'] or data['phase'] != 30 or
            data['target_ptr'] != expected_pointer or int(preclear['pc'], 0) != spu_handler or
            preclear['spu_ram_error'] != 1 or preclear['spu_periph_error'] != 0 or
            int(preclear[pointer_field], 0) != physical or preclear[count_field] != 1 or
            saved[0] != 19 or saved[1] & 0x40 or not entry <= saved[11] < entry + length or
            not int(final['dscsr'], 0) & (1 << 16) or int(final['xpsr'], 0) & 0x1ff != 19):
        raise ValueError('Physical SPU denial / saved NS fault context incomplete')
    return 'spu_ram_denial_then_fatal_handler'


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
    if (manifest.get('error') or not manifest['restored'] or manifest['repeat'] != 3 or
            set(manifest['cases']) != set(range(6))):
        raise ValueError('Requires the complete three-repeat six-case DMA campaign')
    pin(campaign / 'original_flash.bin', manifest['original_flash_sha256'])
    pin(campaign / 'restore.log')
    if 'Verify successful.' not in (campaign / 'restore.log').read_text():
        raise ValueError('Missing flash restore verification')
    pin(campaign / 'run_onchip_dma.py', manifest['runner_sha256'])
    pin(ROOT / 'tools/run_onchip_dma.py', manifest['runner_sha256'])
    build = ROOT / manifest['build']
    pin(build / 'build.json', manifest['build_sha256'])
    metadata = json.loads((build / 'build.json').read_text())
    if metadata['build_status'] != 'passed':
        raise ValueError('Unsuccessful build')
    for name, info in metadata['binaries'].items():
        pin(build / name, info['sha256'])
    for name, expected in metadata['sources'].items():
        pin(build / 'sources' / name, expected)
    identity = json.loads((build / 'sources/subject_identity.json').read_text())
    for item in identity['files']:
        pin(ROOT / item['original'], item['sha256'])
    ns, secure = symbols(build / 'zephyr.elf'), symbols(build / 'tfm_s.elf')
    physical = secure['td_dma_canary'][0] & ~0x10000000
    handler = secure['SPU_Handler'][0] & ~1
    if physical != int(manifest['physical_canary_address'], 0) or handler != int(manifest['spu_handler_entry'], 0):
        raise ValueError('Target addresses differ from measured ELF')
    rows, seen = [], set()
    for item in manifest['runs']:
        key = (item['case'], item['repeat'])
        if key in seen:
            raise ValueError('Duplicate DMA case')
        seen.add(key)
        directory = ROOT / item['directory']
        if directory.parent != campaign:
            raise ValueError('Run outside declared campaign')
        pin(directory / 'result.json', item['result_sha256'])
        row = json.loads((directory / 'result.json').read_text())
        if (row['case'], row['repeat']) != key or row['completed'] != item['completed']:
            raise ValueError('Run identity mismatch')
        pin(directory / 'measurements.bin', row['ram_sha256'])
        pin(directory / 'exception_info.bin', row['fault_sha256'])
        for i in range(2):
            pin(directory / ('ttyACM%d.log' % i))
        classification = validate_run(row, (directory / 'measurements.bin').read_bytes(),
            (directory / 'exception_info.bin').read_bytes(), ns, physical, handler)
        data = row['decoded']
        if key[0] in (0, 3) and not any(b'TD_DMA_END,' in (directory / ('ttyACM%d.log' % i)).read_bytes() for i in range(2)):
            raise ValueError('Completed control lacks fresh UART completion')
        rows.append(dict(case=CASES[key[0]], repeat=key[1], classification=classification,
            requested_pointer=hex(data['target_ptr']), pre_service_healthy=True,
            dma_function_returned=row['dma_function_returned'], phase=data['phase'],
            observed_spu_ram_error=row.get('spu_before_clear', row['after_dma'])['spu_ram_error'],
            canary_unchanged=True, permissions_unchanged=True,
            post_service_completed=data['post_service_control_completed'],
            saved_exception=row['fault_words'][0], saved_pc=hex(row['fault_words'][11]),
            pwm_high_fraction=data.get('high_fraction') if key[0] == 0 else None,
            adc_sample=(data['ns_result'] & 0xffff) if key[0] == 3 else None))
    if seen != {(c, r) for c in range(6) for r in range(1, 4)}:
        raise ValueError('Missing DMA repeats')
    out.mkdir(parents=True, exist_ok=False)
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    write_csv(out / 'runs.csv', rows)
    summary = dict(campaign=str(campaign.relative_to(ROOT)), build=str(build.relative_to(ROOT)),
        independent_boots=len(rows), normal_controls=6, physical_spu_denials=12,
        secure_canary_unchanged_runs=len(rows), permissions_unchanged_runs=len(rows),
        pre_service_healthy_runs=len(rows), post_service_completed_runs=6,
        attacks_returned_normally=0, attacks_entered_fatal_handler=12,
        unchanged_service_source_files=len(identity['files']), restored=True,
        scope='Actual NS-thread PWM DMA read and SAADC DMA write to a non-secret secure SRAM fixture; physical and secure-alias pointer inputs.',
        alias_limit='The physical and secure-alias input pointers normalize to the same physical DMA address; they are separate input tests, not separate RAM regions.',
        availability_result='All attack boots entered the stock fatal SPU handler. No same-boot post-attack service recovery was observed; reject-with-normal-return is not claimed.',
        limits=['Not a test of every bus master, SRAM region or platform.',
                'No helper-response manipulation, continuous-stream synthesis or general DMA compiler result.',
                'Canary and debugger observations support the scoped denial/integrity result, not an exhaustive confidentiality proof.',
                'Debugger observations are not native-speed attack latency measurements.'],
        input_sha256=inputs, analyzer_sha256=digest(Path(__file__)))
    write_json(out / 'summary.json', summary)
    print(json.dumps({k: v for k, v in summary.items() if k != 'input_sha256'}, indent=2))


if __name__ == '__main__':
    main()
