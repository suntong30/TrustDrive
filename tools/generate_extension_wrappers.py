#!/usr/bin/env python3
"""Recognize seven bounded recorded read contracts and emit secure wrappers.

This revision backend uses the explicitly counted, manually implemented polling
runtime. It is not an IRQ-preserving synthesis result or whole-driver coverage.
"""
import argparse
import json
from pathlib import Path
import time
from generate_guarded_mpu import require, sha256, validate_trace

ROOT = Path(__file__).resolve().parents[1]
REGISTERS = [0x3b, 0x75, 0x41, 0x3b, 0x43]
LENGTHS = [14, 1, 2, 6, 6, 2, 4]


def normalized_shape(events, op):
    base = 0x5000e000 if op == 5 else 0x5000a000
    rx_reg = base + (0x62c if op == 5 else 0x534)
    tx_reg = base + 0x544 if op == 6 else None
    shape, pointers = [], {}
    for e in events:
        kind = e.get('kind', '')
        require(not any(word in kind for word in ('inject', 'software_fault', 'symbolic', 'failure', 'failed')),
                'Injected, symbolic or failed trace')
        if kind == 'stats':
            require(not e.get('symbolic_reads') and not e.get('validation_failures'), 'Non-concrete capture')
        if kind not in ('hardware_write', 'hardware_read', 'buffer_readback', 'buffer_sync_applied'):
            continue
        address, size = e.get('addr'), e.get('size')
        if kind == 'buffer_readback':
            require(address == pointers.get('RX_PTR') and size == LENGTHS[op]
                    and e.get('raw_len') == size and len(bytes.fromhex(e.get('raw_value', ''))) == size,
                    'Invalid DMA output buffer')
            require(e.get('trigger_value') == 1 and e.get('trigger_addr') == base + (0x104 if op == 5 else 0x118),
                    'Output not read at hardware END')
            shape.append(('RX', size, 'LIVE_OUTPUT'))
        elif kind == 'buffer_sync_applied' or e.get('raw'):
            require(op == 6 and address == pointers.get('TX_PTR') and size == e.get('raw_len') == 4
                    and e.get('raw_value') == '9f000000', 'Unrecognized SPI command')
            if kind == 'buffer_sync_applied':
                require(e.get('is_real') is True, 'TX buffer was not copied to hardware')
            shape.append(('SYNC' if kind == 'buffer_sync_applied' else 'TX', 4, '9f000000'))
        else:
            require(size == 4 and type(address) is int and
                    (base <= address < base + 0x700 or op == 6 and address in (0x50842508, 0x5084250c)),
                    'Unrecognized peripheral access')
            value = e.get('value')
            require(type(value) is int and 0 <= value <= 0xffffffff, 'Invalid MMIO value')
            if kind == 'hardware_write' and address in (rx_reg, tx_reg):
                name = 'RX_PTR' if address == rx_reg else 'TX_PTR'
                require(name not in pointers and 0x20000000 <= value <= 0x20080000 - LENGTHS[op],
                        'Invalid/duplicate DMA pointer')
                pointers[name] = value
                value = name
            offset = address - base if address < base + 0x700 else address
            shape.append(('R' if kind == 'hardware_read' else 'W', offset, value))
    return shape


def expected_adc():
    shape = [('R', 0x518 + 16 * ch, 0x20000) for ch in range(8)]
    for ch in range(8):
        shape += [('W', 0x518 + 16 * ch, 0x20000), ('W', 0x510 + 16 * ch, 0 if ch else 9)]
    return shape + [('W', 0x5f0, 2), ('W', 0x5f4, 0), ('W', 0x62c, 'RX_PTR'),
        ('W', 0x630, 1), ('W', 0x500, 1), ('W', 0, 1), ('W', 4, 1), ('R', 0x104, 1),
        ('RX', 2, 'LIVE_OUTPUT'), ('W', 0x104, 0), ('R', 0x104, 0), ('W', 8, 1), ('W', 0x500, 0)]


def expected_spi():
    return [('W', 0x5084250c, 1 << 18), ('W', 0x550, 0), ('W', 0x540, 0),
        ('W', 0x544, 'TX_PTR'), ('W', 0x548, 4), ('TX', 4, '9f000000'), ('SYNC', 4, '9f000000'),
        ('W', 0x534, 'RX_PTR'), ('W', 0x538, 4), ('W', 0x118, 0), ('R', 0x118, 0),
        ('W', 0x500, 7), ('W', 0x10, 1), ('W', 0x304, 64), ('R', 0x118, 1),
        ('RX', 4, 'LIVE_OUTPUT'), ('W', 0x118, 0), ('R', 0x118, 0), ('W', 0x14, 1),
        ('R', 0x104, 1), ('W', 0x104, 0), ('R', 0x104, 0),
        ('W', 0x50842508, 1 << 18), ('W', 0x500, 0)]


def validate(directory, op):
    data = {name: (directory / relative).read_bytes() for name, relative in (
        ('result', 'result.json'), ('manifest', 'recorder/capture_manifest.json'),
        ('trace', 'recorder/trustdrive_trace.jsonl'))}
    result, manifest = json.loads(data['result']), json.loads(data['manifest'])
    require(result.get('passed') is True and result.get('operation') == op
            and result.get('trace_sha256') == sha256(data['trace'])
            and result.get('capture_manifest_sha256') == sha256(data['manifest']), 'Invalid paired result/hashes')
    require(manifest.get('recording_complete') is True and manifest.get('hardware_image_verified') is True
            and manifest.get('hardware_read_cache_disabled') is True, 'Missing fresh physical recording')
    native = result.get('native', {})
    require(native.get('complete') is True and native.get('return_value') == 0
            and native.get('hardware_image_verified') is True and native.get('operation') == op
            and native.get('output_length') == LENGTHS[op]
            and len(bytes.fromhex(native.get('output_hex', ''))) == LENGTHS[op],
            'Missing successful native reference')
    for key in ('elf_sha256', 'binary_sha256'):
        require(native.get(key) == manifest.get(key) and len(str(native.get(key, ''))) == 64, 'Firmware mismatch')
    ends = [e for e in manifest.get('boundaries', []) if e.get('name') == 'recorder_end']
    require(len(ends) == 1 and ends[0]['r0'] == 0, 'Missing recorder return')
    events = [json.loads(line) for line in data['trace'].splitlines() if line.strip()]
    if op < 5:
        payloads = validate_trace(events, REGISTERS[op], LENGTHS[op])
    else:
        require(normalized_shape(events, op) == (expected_adc() if op == 5 else expected_spi()),
                'Unsupported ADC/SPI committed-I/O shape')
        payloads = [e['raw_value'] for e in events if e.get('kind') == 'buffer_readback']
        before, after = manifest.get('physical_irq_before', []), manifest.get('physical_irq_drain', [])
        require(len(before) == len(after) == 1 and before[0]['pending'] and not after[0]['pending'],
                'Missing physical interrupt-completion witness')
    require(payloads == result.get('payloads') and len(payloads) == 1
            and manifest.get('application_output', {}).get('raw_value') == payloads[0], 'Output lineage mismatch')
    if op == 1:
        require(payloads == ['68'] and native.get('output_hex') == '68', 'Invalid sensor identity')
    if op == 6:
        require(payloads[0][2:] == native.get('output_hex', '')[2:] == 'c22817', 'Invalid flash identity')
    if op == 5:
        require(0 <= int.from_bytes(bytes.fromhex(payloads[0]), 'little', signed=True) <= 4095, 'ADC output out of range')
    return dict(source=str(directory.resolve()), inputs={k: sha256(v) for k, v in data.items()},
                recording_seconds=result['recorder']['elapsed_s'])


def generate(campaign, output, operations):
    start = time.monotonic()
    campaign_info = json.loads((campaign / 'manifest.json').read_text())
    require(campaign_info.get('restored') is True, 'Recording campaign did not restore hardware')
    provenance = {}
    for op in operations:
        matching = [r for r in campaign_info.get('runs', []) if r.get('passed') and r['operation'] == op]
        require(matching, 'Missing successful recording for operation %d' % op)
        recorded = Path(matching[0]['directory'])
        # Historical manifests retain their original absolute checkout path.
        # Only relocate direct children of this exact named campaign, then run
        # the normal trace/hash/oracle checks on the local copy.
        if recorded.is_absolute():
            require(recorded.parent.name == campaign.name, 'Case outside campaign')
            directory = campaign / recorded.name
        else:
            require(len(recorded.parts) == 1, 'Case outside campaign')
            directory = campaign / recorded
        require(directory.parent.resolve() == campaign.resolve(), 'Case outside campaign')
        provenance[str(op)] = validate(directory, op)
    header = '''/* Generated bounded polling APIs; see generation.json for limits. */
#ifndef TD_GENERATED_EXTENSIONS_H
#define TD_GENERATED_EXTENSIONS_H
#include <stddef.h>
#include <stdint.h>
'''
    header += '#define TD_OPERATION_COUNT %du\n#define TD_OPERATION_IDS %s\n' % (
        len(operations), ', '.join(str(op) + 'u' for op in operations))
    for key, enabled in (('MPU', any(op < 5 for op in operations)), ('ADC', 5 in operations), ('SPI', 6 in operations)):
        header += '#define TD_HAS_%s %d\n' % (key, enabled)
    header += 'size_t td_generated_length(uint32_t operation);\nint td_generated_call(uint32_t operation, uint8_t *output, size_t length);\n#endif\n'
    source = '''/* Generated only after native/hardware-buffer validation.
 * Guards and initialization are supplied by the counted shared polling runtime.
 * Physical outputs are never embedded as constants. */
#include "generated_extensions.h"
#include "bounded_i2c.h"
#include "extension_io.h"
'''
    fragments = {}
    for op in operations:
        call = ('td_i2c_read_register(0x68, 0x%02x, output, %du)' % (REGISTERS[op], LENGTHS[op])) if op < 5 else (
            'td_adc_vdd(output, 2u)' if op == 5 else 'td_spi_jedec(output, 4u)')
        fragment = '''__attribute__((noinline)) int td_generated_op_%d(uint8_t *output, size_t length)
{
    if (!output || length != %du) { return TD_I2C_INVALID; }
    return %s;
}
''' % (op, LENGTHS[op], call)
        fragments[str(op)] = dict(c_lines=len(fragment.splitlines()), source_bytes=len(fragment.encode()))
        source += fragment
    source += 'size_t td_generated_length(uint32_t operation)\n{\n    switch (operation) {\n'
    for op in operations:
        source += '    case %du: return %du;\n' % (op, LENGTHS[op])
    source += '    default: return 0;\n    }\n}\n'
    source += 'int td_generated_call(uint32_t operation, uint8_t *output, size_t length)\n{\n    switch (operation) {\n'
    for op in operations:
        source += '    case %du: return td_generated_op_%d(output, length);\n' % (op, op)
    source += '    default: return TD_I2C_INVALID;\n    }\n}\n'
    output.mkdir(parents=True, exist_ok=False)
    (output / 'generated_extensions.h').write_text(header)
    (output / 'generated_extensions.c').write_text(source)
    runtime = [ROOT / 'revision_runtime' / name for name in ('bounded_i2c.c', 'bounded_i2c.h', 'extension_io.c', 'extension_io.h')]
    metadata = dict(schema=1, backend='restricted_capture_derived_bounded_polling_wrappers', operations=operations,
        provenance=provenance, generation_seconds=time.monotonic() - start, per_operation=fragments,
        generator_sha256=sha256(Path(__file__).read_bytes()),
        shape_validator_sha256=sha256((ROOT / 'tools/generate_guarded_mpu.py').read_bytes()),
        outputs={p.name: sha256(p.read_bytes()) for p in output.iterdir()},
        manual_shared_runtime={p.name: dict(sha256=sha256(p.read_bytes()), lines=len(p.read_text().splitlines()),
                                            bytes=p.stat().st_size) for p in runtime},
        limitations=['No IRQ preservation, symbolic path synthesis, continuous DMA or whole-driver completeness claim.',
                     'Only one validated normal transfer shape per operation; guards are manually implemented in the shared runtime.',
                     'MPU must already be awake/configured; ADC uses internal VDD with no analog-accuracy claim.',
                     'Shared runtime, platform pin/security policy and recorder adapters count as engineering work.',
                     'This is a revision backend, not recovered evidence for the original paper generator.'])
    (output / 'generation.json').write_text(json.dumps(metadata, indent=2, sort_keys=True) + '\n')
    return metadata


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--operations', default='0,1,2,3,4,5,6')
    args = parser.parse_args()
    operations = [int(v) for v in args.operations.split(',')]
    if not operations or len(set(operations)) != len(operations) or any(op not in range(7) for op in operations):
        parser.error('Invalid operation set')
    result = generate(args.campaign.resolve(), args.output.resolve(), operations)
    print('Generated %s in %.6fs: %s' % (operations, result['generation_seconds'], args.output))


if __name__ == '__main__':
    main()
