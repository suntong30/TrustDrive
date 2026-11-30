#!/usr/bin/env python3
"""Emit a capture-derived MPU wrapper for the revision's bounded polling runtime.

This deliberately narrow backend recognizes one complete TWIM transaction shape.
It is not the historical generator, an IRQ-preserving backend, or a coverage proof.
Error handling comes from bounded_i2c.c, not from invented recorded paths.
"""
import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BASE = 0x50009000


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def expected_shape(register=0x3b, length=14):
    """Supported committed I/O, including status acknowledgements and cleanup.

    RAM pointers are relocated to secure runtime buffers. Sensor output is never
    emitted as a constant. Interrupt masks in the source are recognized, but this
    explicitly polling backend does not claim to reproduce IRQ delivery.
    """
    register_byte = bytes([register]).hex()
    result = [('W', 0x308, 27001346), ('W', 0x588, 0x68)]
    for offset in (0x160, 0x148, 0x124, 0x104):
        result += [('W', offset, 0), ('R', offset, 0)]
    result += [('W', 0x550, 0), ('W', 0x540, 0), ('W', 0x544, 'TX_PTR'),
               ('W', 0x548, 1), ('TX', 1, register_byte), ('SYNC', 1, register_byte),
               ('W', 0x200, 0x100), ('W', 0x020, 1), ('W', 0x008, 1),
               ('W', 0x304, 262658), ('R', 0x104, 0), ('R', 0x124, 0),
               ('R', 0x148, 1), ('W', 0x148, 0), ('R', 0x148, 0),
               ('W', 0x200, 0), ('W', 0x308, 27001346),
               ('R', 0x4c4, 0), ('W', 0x4c4, 0),
               ('W', 0x308, 27001346), ('W', 0x588, 0x68)]
    for offset in (0x160, 0x148, 0x124, 0x104):
        result += [('W', offset, 0), ('R', offset, 0)]
    result += [('W', 0x550, 0), ('W', 0x540, 0), ('W', 0x534, 'RX_PTR'),
               ('W', 0x538, length), ('W', 0x200, 0x1000), ('W', 0x020, 1),
               ('W', 0x000, 1), ('W', 0x304, 514), ('R', 0x104, 1),
               ('RX', length, 'LIVE_OUTPUT'), ('W', 0x104, 0), ('R', 0x104, 0),
               ('R', 0x124, 0), ('R', 0x53c, length)]
    for offset in (0x160, 0x15c):
        result += [('W', offset, 0), ('R', offset, 0)]
    result += [('W', 0x200, 0), ('W', 0x308, 27001346),
               ('R', 0x4c4, 0), ('W', 0x4c4, 0)]
    return result


def validate_trace(events, register=0x3b, length=14):
    require(0 <= register <= 255 and 1 <= length <= 100, 'Invalid read contract')
    register_byte = bytes([register]).hex()
    shape, pointers, payloads = [], {}, []
    for event in events:
        kind = event.get('kind', '')
        require(not any(word in kind for word in ('inject', 'software_fault', 'symbolic', 'failure')),
                'Injected, symbolic, or failed traces are outside this backend')
        if kind == 'stats':
            require(event.get('symbolic_reads', 0) == 0 and event.get('validation_failures', 0) == 0,
                    'Non-concrete or failed capture')
        if kind not in ('hardware_read', 'hardware_write', 'buffer_sync_applied', 'buffer_readback'):
            continue
        address, size = event.get('addr'), event.get('size')
        if kind == 'buffer_readback':
            require(address == pointers.get('RX_PTR') and size == length and event.get('raw_len') == length,
                    'RX buffer identity/length mismatch')
            require(event.get('trigger_addr') == BASE + 0x104 and event.get('trigger_value') == 1,
                    'Output must be read after STOPPED, not LASTRX')
            raw = event.get('raw_value', '')
            require(len(bytes.fromhex(raw)) == length, 'Truncated device output')
            shape.append(('RX', size, 'LIVE_OUTPUT'))
            payloads.append(raw)
        elif kind == 'buffer_sync_applied' or event.get('raw'):
            require(kind != 'hardware_read' and address == pointers.get('TX_PTR'),
                    'Unexpected raw memory operation')
            require(size == 1 and event.get('raw_len') == 1 and event.get('raw_value') == register_byte,
                    'Only the observed register-byte write is supported')
            if kind == 'buffer_sync_applied':
                require(event.get('is_real') is True, 'TX buffer was not committed to hardware')
            shape.append(('SYNC' if kind == 'buffer_sync_applied' else 'TX', size, register_byte))
        else:
            require(type(address) is int and BASE <= address < BASE + 0x600 and size == 4,
                    'Unrecognized peripheral access')
            offset, value = address - BASE, event.get('value')
            require(type(value) is int and 0 <= value <= 0xffffffff, 'Invalid MMIO value')
            if kind == 'hardware_write' and offset in (0x544, 0x534):
                name = 'TX_PTR' if offset == 0x544 else 'RX_PTR'
                require(name not in pointers and 0x20000000 <= value < 0x20080000 - length,
                        'Unexpected DMA buffer pointer')
                pointers[name] = value
                value = name
            shape.append(('R' if kind == 'hardware_read' else 'W', offset, value))
    require(shape == expected_shape(register, length), 'Committed I/O does not match the supported two-phase transaction')
    return payloads


def validate_case(directory):
    directory = Path(directory)
    files = {name: (directory / relative).read_bytes() for name, relative in (
        ('paired_result', 'result.json'), ('capture_manifest', 'recorder/capture_manifest.json'),
        ('trace', 'recorder/trustdrive_trace.jsonl'))}
    result = json.loads(files['paired_result'])
    manifest = json.loads(files['capture_manifest'])
    require(result.get('case') == 'normal' and result.get('passed') is True
            and result.get('driver_completion_matches') is True, 'A passing normal paired case is required')
    recorder, native = result.get('recorder', {}), result.get('native', {})
    require(recorder.get('trace_sha256') == sha256(files['trace']), 'Trace hash mismatch')
    require(recorder.get('exit_code') == 0 and recorder.get('recording_complete') is True
            and recorder.get('recording_failures') == 0 and recorder.get('identity_verified') is True
            and recorder.get('normal_recording_observed') is True and recorder.get('return_value') == 0,
            'Recorder did not validate successful completion')
    require(native.get('complete') is True and native.get('hardware_image_verified') is True
            and native.get('return_value') == 0, 'Native hardware reference is incomplete')
    for observed in (native, result.get('recorder_oracle', {})):
        oracle = observed.get('oracle', {})
        require(all(oracle.get(key) is True for key in ('passed', 'payload_matches_output', 'return_matches')),
                'Paired oracle did not pass')
    require(manifest.get('schema') == 2 and manifest.get('mpu_case') == 'normal'
            and manifest.get('recording_complete') is True and manifest.get('hardware_image_verified') is True,
            'Incomplete or unsupported manifest')
    require(manifest.get('mpu_fault_setup') == {'case': 'normal', 'hardware_setup': 'none'},
            'Fault-injected captures cannot produce this artifact')
    environment = manifest.get('environment', {})
    require(not any('SOFTWARE' in key or 'INJECT' in key for key in environment), 'Injected environment')
    for key in ('binary_sha256', 'elf_sha256'):
        require(manifest.get(key) == native.get(key) and len(str(manifest.get(key, ''))) == 64,
                'Native/recorder image mismatch: ' + key)
    for request in (native.get('request', {}), manifest.get('mpu_request', {})):
        require(request.get('original_address') == 0x68 and request.get('injected_address') == 0x68
                and request.get('register_byte') == '3b' and request.get('read_length') == 14,
                'The supported contract is MPU6050 0x68, register 0x3b, 14 bytes')
    snapshots = manifest.get('mpu_hardware_events', [])
    require(len(snapshots) == 2, 'Expected TX and RX physical completion witnesses')
    for snapshot in snapshots:
        require(snapshot.get('address') == 0x68 and snapshot.get('enable') == 6
                and snapshot.get('error_event') == 0 and snapshot.get('errorsrc') == 0
                and snapshot.get('tx_amount') == 1, 'Invalid hardware witness')
    require(snapshots[0].get('suspended') == 1 and snapshots[0].get('shorts') == 0x100
            and snapshots[1].get('stopped') == 1 and snapshots[1].get('rx_amount') == 14
            and snapshots[1].get('shorts') == 0x1000, 'Missing physical phase completion')
    events = [json.loads(line) for line in files['trace'].splitlines() if line.strip()]
    payloads = validate_trace(events)
    require(payloads == recorder.get('raw_sensor_buffers')
            and payloads == result.get('recorder_oracle', {}).get('payloads'), 'Output witness mismatch')
    return {name + '_sha256': sha256(data) for name, data in files.items()}


HEADER = '''/* Generated bounded polling wrapper. See generation.json for scope. */
#ifndef TD_GENERATED_MPU_H
#define TD_GENERATED_MPU_H
#include <stddef.h>
#include <stdint.h>
#define TD_GENERATED_MPU_LENGTH 14u
/* Secure caller only; PSA pointer validation belongs to the TF-M boundary. */
int td_generated_mpu_sample(uint8_t *output, size_t length);
#endif
'''

SOURCE = '''/* Generated from validated committed I/O; sensor values are never embedded.
 * Uses the manually reviewed bounded polling runtime, not IRQ-causal replay.
 * Startup, exclusive TWIM1 ownership and pin/security setup are platform policy.
 */
#include "generated_mpu.h"
#include "bounded_i2c.h"
int td_generated_mpu_sample(uint8_t *output, size_t length)
{
    if (!output || length != TD_GENERATED_MPU_LENGTH) {
        return TD_I2C_INVALID;
    }
    return td_i2c_read_register(0x68, 0x3b, output, TD_GENERATED_MPU_LENGTH);
}
'''


def generate(directory, output):
    provenance = validate_case(directory)
    output = Path(output)
    output.mkdir(parents=True, exist_ok=False)
    (output / 'generated_mpu.h').write_text(HEADER)
    (output / 'generated_mpu.c').write_text(SOURCE)
    record = {
        'schema': 1, 'backend': 'capture_derived_mpu_bounded_polling_wrapper',
        'source_case': str(Path(directory).resolve()), 'inputs': provenance,
        'generator_sha256': sha256(Path(__file__).read_bytes()),
        'runtime_sha256': sha256((ROOT / 'revision_runtime/bounded_i2c.c').read_bytes()),
        'runtime_header_sha256': sha256((ROOT / 'revision_runtime/bounded_i2c.h').read_bytes()),
        'outputs': {name: sha256((output / name).read_bytes())
                    for name in ('generated_mpu.c', 'generated_mpu.h')},
        'contract': {'controller': 'nRF5340 TWIM1 secure', 'address': 104,
                     'register': 59, 'output_bytes': 14, 'frequency_hz': 100000,
                     'sda': 'P1.02', 'scl': 'P1.03', 'completion': 'bounded_polling'},
        'required_platform_policy': ['exclusive controller/pins and secure DMA storage',
                                     'initialize runtime after platform reset only',
                                     'sensor awake and initialized before this read transaction',
                                     'PSA copies and validates client buffers before secure wrapper'],
        'runtime_guards': ['invalid length before MMIO', 'bounded waits', 'error before completion',
                           'TX and RX amount checks', 'no output on failure',
                           'bounded STOP recovery', 'quarantine if STOP not observed'],
        'limitations': ['one explicitly recognized transaction shape',
                        'no automatic branch discovery or new hardware validation',
                        'guards are supplied by the shared runtime, not inferred from the trace',
                        'source IRQ masks are recognized; native interrupt semantics are not preserved',
                        'not the historical TrustDrive generator',
                        'not continuous DMA, DMA attack coverage, or a completeness guarantee'],
        'build_status': 'not_tested', 'deployment_status': 'not_tested'}
    (output / 'generation.json').write_text(json.dumps(record, indent=2, sort_keys=True) + '\n')
    return record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--case-dir', type=Path, required=True)
    parser.add_argument('--output-dir', type=Path, required=True)
    args = parser.parse_args()
    try:
        generate(args.case_dir, args.output_dir)
    except (ValueError, KeyError, OSError, TypeError) as error:
        parser.exit(1, 'Generation rejected: %s\n' % error)
    print(args.output_dir)


if __name__ == '__main__':
    main()
