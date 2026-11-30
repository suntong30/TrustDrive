#!/usr/bin/env python3
"""Extract the two normal MPU completion tokens for the revision IRQ backend.

The input must have passed native/physical validation. ISR boundaries come from
the existing host bridge, not a claimed native instruction/IRQ-race trace.
Initialization, error guards and timer integration are supplied runtime code.
"""
import argparse
import json
from pathlib import Path
import re
import shutil
from generate_guarded_mpu import validate_case, require, sha256, ROOT


def extract(events, manifest):
    require(manifest.get('hardware_read_cache_disabled') is True, 'Probe caching must be disabled')
    states = manifest.get('mpu_hardware_events', [])
    require(len(states) == 2, 'Need two physical completion observations')
    tokens = []
    last_exit = -1
    for phase, (trigger, event, count, mask) in enumerate(((8, 0x148, 1, 0x40202), (0, 0x104, 14, 0x202)), 1):
        def boundary(which):
            pattern = r'^transaction_irq_%d_%s_(0x[0-9a-f]+)$' % (phase, which)
            matches = [(i, int(re.match(pattern, e.get('reason', '')).group(1), 0))
                       for i, e in enumerate(events) if re.match(pattern, e.get('reason', ''))]
            require(bool(matches), 'Missing ISR boundary')
            require(len({pc for _, pc in matches}) == 1, 'Ambiguous ISR boundary')
            return matches[0]
        begin, entry_pc = boundary('entry')
        end, exit_pc = boundary('exit')
        require(last_exit < begin < end, 'Overlapping IRQ frames')
        def match(kind, off, value, lo, hi):
            found = [i for i in range(lo, hi) if events[i].get('kind') == kind
                     and events[i].get('addr') == 0x50009000 + off and events[i].get('value') == value]
            require(len(found) == 1, 'Missing or ambiguous causal operation at %#x' % off)
            return found[0]
        start = match('hardware_write', trigger, 1, last_exit + 1, begin)
        enable = match('hardware_write', 0x304, mask, start + 1, begin)
        observed = match('hardware_read', event, 1, begin, end)
        clear = match('hardware_write', event, 0, observed + 1, end)
        state = states[phase - 1]
        require(state['error_event'] == state['errorsrc'] == 0, 'Normal tokens cannot contain errors')
        require(state['suspended' if phase == 1 else 'stopped'] == 1, 'Physical pending event missing')
        require(state['tx_amount' if phase == 1 else 'rx_amount'] == count, 'Physical DMA count mismatch')
        tokens.append(dict(phase=phase, irq=9, trigger_offset=trigger, enable_mask=mask,
            event_offset=event, clear_offset=event, expected_count=count,
            source_entry_pc=entry_pc, source_exit_pc=exit_pc,
            trace_indices=dict(trigger=start, enable=enable, entry=begin, observed=observed, clear=clear, exit=end)))
        last_exit = end
    return tokens


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('case_directory', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    source = args.case_directory.resolve()
    provenance = validate_case(source)
    trace = source / 'recorder/trustdrive_trace.jsonl'
    events = [json.loads(line) for line in trace.read_text().splitlines()]
    manifest = json.loads((source / 'recorder/capture_manifest.json').read_text())
    tokens = extract(events, manifest)
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=False)
    header = '''#ifndef TD_MPU_IRQ_GENERATED_H
#define TD_MPU_IRQ_GENERATED_H
#include <stdint.h>
struct td_mpu_token { uint32_t irq, trigger_offset, enable_mask, event_offset, clear_offset, expected_count; };
extern const struct td_mpu_token td_mpu_tokens[2];
#define TD_MPU_REG 0x3bu
#define TD_MPU_BYTES 14u
#endif
'''
    code = '#include "generated_mpu_irq.h"\nconst struct td_mpu_token td_mpu_tokens[2] = {\n'
    for token in tokens:
        code += '    {%du, %#xu, %#xu, %#xu, %#xu, %du},\n' % tuple(token[k] for k in
            ('irq', 'trigger_offset', 'enable_mask', 'event_offset', 'clear_offset', 'expected_count'))
    code += '};\n'
    (out / 'generated_mpu_irq.h').write_text(header)
    (out / 'generated_mpu_irq.c').write_text(code)
    record = dict(backend='revision_two_phase_mpu_irq_tokens', source_case=str(source),
        inputs=provenance, tokens=tokens, generator_sha256=sha256(Path(__file__).read_bytes()),
        output_sha256={p.name: sha256(p.read_bytes()) for p in out.iterdir()},
        limitations=['Normal 0x3b/14-byte MPU transaction only; errors and platform integration supplied by runtime.',
                     'Recorded ISR frames were host-invoked against actual pending hardware events.',
                     'New revision backend, not recovered source or results of the historical paper implementation.'])
    (out / 'generation.json').write_text(json.dumps(record,indent=2,sort_keys=True)+'\n')
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    print('Generated two physical-completion tokens: ' + str(out))


if __name__ == '__main__':
    main()
