#!/usr/bin/env python3
"""Trace the exact deployed sensor ELFs at the PSA boundary.

Only psa_read/psa_write are intercepted. The original sensor and transport
instructions, and the new transcript interpreter, execute in ARM Unicorn.
This is model coverage, never physical-peripheral or symbolic coverage.
"""
import argparse
import ctypes as C
import gzip
import hashlib
import json
from collections import Counter
from pathlib import Path
import struct
import sys

import unicorn as U
from unicorn import arm_const as A
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware, make_scope

ROOT = Path(__file__).resolve().parents[1]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def run(scope, generation, programs, out, limit):
    name = scope['subject']
    elf = ROOT / scope['elf']
    assert digest(elf) == scope['elf_sha256']
    fw = Firmware(elf)
    with elf.open('rb') as stream:
        binary = ELFFile(stream)
        segments = [(s['p_vaddr'], s.data()) for s in binary.iter_segments()
                    if s['p_type'] == 'PT_LOAD' and s['p_filesz']]
    _, init_edges, init_unresolved = make_scope(fw, dict(
        functions=['tfm_sensor_init'], excluded_functions=scope['exclusions']))
    edges = dict(read={tuple(e) for e in scope['edges']}, init=init_edges)
    phases = {fw.resolve('tfm_sensor_init'): 1, fw.resolve('tfm_sensor_read'): 2}
    ending = {i.address + i.size: i.address for i in fw.instructions.values()}
    chosen = [c for c in generation['cases'] if c['subject'] == name]
    if limit:
        chosen = chosen[:limit]
    rows = []
    out.mkdir(parents=True, exist_ok=False)
    for case in chosen:
        program_path = programs / case['program']
        assert digest(program_path) == case['program_sha256']
        program = program_path.read_bytes()
        cpu = U.Uc(U.UC_ARCH_ARM, U.UC_MODE_THUMB | U.UC_MODE_MCLASS)
        cpu.mem_map(0, 0x200000)
        cpu.mem_map(0x20000000, 0x80000)
        for address, data in segments:
            cpu.mem_write(address, data)
        cpu.mem_protect(0, 0x200000, U.UC_PROT_READ | U.UC_PROT_EXEC)
        # Fixed scratch/stack outside all loaded segments, deliberately initialized.
        cpu.mem_write(0x20070000, bytes([case['case']['stack_fill']]) * 0x10000)
        message, stop = 0x20060000, 0x1ff000
        cpu.mem_write(message, struct.pack('<12I', 0, 7, 1, 0,
                                          len(program), 0, 0, 0, 92, 0, 0, 0))
        cpu.reg_write(A.UC_ARM_REG_SP, 0x2007c000)
        cpu.reg_write(A.UC_ARM_REG_LR, stop | 1)
        cpu.reg_write(A.UC_ARM_REG_R0, message)
        cursor, phase, previous, blocks = [0], [0], [None], [0]
        observed = {1: Counter(), 2: Counter()}
        visits, first = {1: Counter(), 2: Counter()}, {1: {}, 2: {}}
        outputs, error = [], []
        trace = out / (case['case']['label'] + '.blocks.gz')

        def psa_read(machine, pc, size, data):
            try:
                assert machine.reg_read(A.UC_ARM_REG_R1) == 0
                pointer = machine.reg_read(A.UC_ARM_REG_R2)
                size = machine.reg_read(A.UC_ARM_REG_R3)
                payload = program[cursor[0]:cursor[0] + size]
                machine.mem_write(pointer, payload)
                cursor[0] += len(payload)
                machine.reg_write(A.UC_ARM_REG_R0, len(payload))
                machine.reg_write(A.UC_ARM_REG_PC, machine.reg_read(A.UC_ARM_REG_LR))
            except Exception as exc:
                error.append(repr(exc)); machine.emu_stop()

        def psa_write(machine, pc, size, data):
            try:
                index = machine.reg_read(A.UC_ARM_REG_R1)
                pointer = machine.reg_read(A.UC_ARM_REG_R2)
                size = machine.reg_read(A.UC_ARM_REG_R3)
                assert index == 0 and size == 92
                outputs.append(bytes(machine.mem_read(pointer, size)))
                machine.reg_write(A.UC_ARM_REG_PC, machine.reg_read(A.UC_ARM_REG_LR))
            except Exception as exc:
                error.append(repr(exc)); machine.emu_stop()

        for symbol, callback in [('psa_read', psa_read), ('psa_write', psa_write)]:
            address = fw.resolve(symbol)
            cpu.hook_add(U.UC_HOOK_CODE, callback, begin=address, end=address)
        with gzip.open(str(trace), 'wb', compresslevel=1) as log:
            pending = bytearray()

            def block(machine, pc, size, _):
                if pc in phases:
                    phase[0] = phases[pc]
                pending.extend(struct.pack('<III', pc, size, phase[0]))
                blocks[0] += 1
                if len(pending) >= 65536:
                    log.write(pending); pending.clear()
                if previous[0] is not None:
                    src, old_phase = previous[0]
                    if old_phase in observed:
                        allowed = edges['init' if old_phase == 1 else 'read']
                        edge = (src, pc)
                        if edge in allowed:
                            visits[old_phase][src] += 1
                            observed[old_phase][edge] += 1
                            first[old_phase].setdefault(edge, visits[old_phase][src])
                previous[0] = (ending.get(pc + size), phase[0])

            cpu.hook_add(U.UC_HOOK_BLOCK, block)
            cpu.emu_start(fw.resolve('run') | 1, stop,
                          timeout=60000000, count=20000000)
            log.write(pending)
        assert not error, error
        assert cpu.reg_read(A.UC_ARM_REG_PC) == stop, ('execution budget', name, case['case'])
        assert cpu.reg_read(A.UC_ARM_REG_R0) == 0 and len(outputs) == 1
        values = struct.unpack('<iii6I', outputs[0][:36])
        assert values[0] == case['expected_harness_status'], (name, case['case'], values)
        assert values[3] == case['event_count']
        row = dict(subject=name, case=case['case']['label'],
                   program=str(program_path.relative_to(ROOT)),
                   program_sha256=digest(program_path), consumed_bytes=cursor[0],
                   harness_status=values[0], init_return=values[1], read_return=values[2],
                   reply_hex=outputs[0].hex(), trace=str(trace.relative_to(out)),
                   trace_sha256=digest(trace), executed_blocks=blocks[0], edges={})
        for p, label in [(1, 'init'), (2, 'read')]:
            row['edges'][label] = [dict(source=e[0], destination=e[1], count=count,
                first_site_occurrence=first[p][e]) for e, count in sorted(observed[p].items())]
        rows.append(row)
        save(out / 'progress.json', dict(complete=False, cases=rows))
        print(name, row['case'], 'read edges', len(row['edges']['read']), flush=True)
    result = dict(subject=name, elf=scope['elf'], elf_sha256=digest(elf),
        runner_sha256=digest(Path(__file__)), cases=rows,
        evidence_class='ARM_instruction_execution_with_model_PSA_input',
        physical_peripheral_validation=False, original_symbolic_exploration=False,
        trace_format='gzip little-endian triples: block PC, block byte size, phase (0 setup, 1 init, 2 read)',
        interception=['psa_read supplies pinned program bytes', 'psa_write captures 92-byte reply'],
        scope=dict(read=scope, init=dict(edges=[list(e) for e in sorted(init_edges)],
             unresolved_calls=sorted(init_unresolved), exclusions=scope['exclusions'])), complete=not limit)
    save(out / 'results.json', result)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', required=True, type=Path)
    parser.add_argument('--subject', action='append')
    parser.add_argument('--limit', type=int, default=0)
    args = parser.parse_args()
    out = args.out.resolve(); out.mkdir(parents=True, exist_ok=False)
    programs = ROOT / 'revision_artifacts/e1_sensor_service_bridge_20261017/programs_v1'
    generation = json.loads((programs / 'generation.json').read_text())
    scopes = json.loads((ROOT / 'revision_artifacts/e1_bridge_completion_20261017/new_sensor_scopes.json').read_text())
    results = []
    for scope in scopes:
        if args.subject and scope['subject'] not in args.subject:
            continue
        result = run(scope, generation, programs, out / scope['subject'], args.limit)
        results.append(dict(subject=scope['subject'], cases=len(result['cases']),
                            results=scope['subject'] + '/results.json'))
    save(out / 'manifest.json', dict(subjects=results, complete=not args.limit,
                                    generation_sha256=digest(programs / 'generation.json')))


if __name__ == '__main__':
    main()
