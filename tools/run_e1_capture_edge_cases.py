#!/usr/bin/env python3
"""Additional direct-call ARM coverage: argument errors and DVP boundary edges.

Uses the unchanged capture ELFs. Python supplies explicit logical-port samples
and clock ticks at the two callback boundaries; all capture instructions run.
No physical camera, full RTOS, or original recorder/generator credit is given.
"""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import struct

import unicorn as U
from unicorn import arm_const as A
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware, make_scope

ROOT = Path(__file__).resolve().parents[1]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def cases():
    rows = [dict(name='null_' + x, null=x, ports=[], status=-22)
            for x in ['result', 'config', 'source', 'read', 'clock', 'output']]
    rows += [dict(name='invalid_' + x, config={x: value}, ports=[], status=-22)
             for x, value in [('side', 49), ('href_high', 2), ('vsync_high', 2)]]
    rows += [dict(name='first_pixel_on_sync_release', ports=[1024, 512 | 256, 0], status=-74),
             dict(name='frame_sync_with_active_href', ports=[1024, 0, 512, 512 | 1024], status=-74),
             dict(name='simultaneous_frame_line_start', ports=[1024, 0, 512 | 1024], status=-74),
             dict(name='frame_sync_on_line_end', ports=[1024, 0] + [512, 512 | 256] * 320 + [1024], status=-74)]
    return rows


def run(elf, out):
    out.mkdir(parents=True, exist_ok=False)
    fw = Firmware(elf)
    with elf.open('rb') as stream:
        segments = [(s['p_vaddr'], s.data()) for s in ELFFile(stream).iter_segments()
                    if s['p_type'] == 'PT_LOAD' and s['p_filesz']]
    code = 0x10000000 if segments[0][0] >= 0x10000000 else 0
    ram = 0x30000000 if code else 0x20000000
    start = fw.resolve('e1_capture'); end = fw.functions[start]['end']
    _, allowed, _ = make_scope(fw, dict(ranges=[[start, end]]))
    allowed = {e for e in allowed if start <= e[0] < end}
    ending = {i.address + i.size: i.address for i in fw.instructions.values()}
    rows = []
    for case in cases():
        cpu = U.Uc(U.UC_ARCH_ARM, U.UC_MODE_THUMB | U.UC_MODE_MCLASS)
        cpu.mem_map(code, 0x200000); cpu.mem_map(ram, 0x80000)
        for address, data in segments:
            cpu.mem_write(address, data)
        read_at, clock_at, halt = code + 0x1fe000, code + 0x1fe010, code + 0x1ff000
        cpu.mem_write(read_at, b'\x70\x47'); cpu.mem_write(clock_at, b'\x70\x47')
        cpu.mem_protect(code, 0x200000, U.UC_PROT_READ | U.UC_PROT_EXEC)
        cfg, source, result, output, stack = [ram + x for x in [0x60000, 0x60100, 0x60200, 0x61000, 0x7c000]]
        config = dict(side=48, max_samples=1000, timeout_us=100000,
                      sample_high=1, href_high=1, vsync_high=1)
        config.update(case.get('config', {}))
        keys = ['side', 'max_samples', 'timeout_us', 'sample_high', 'href_high', 'vsync_high']
        cpu.mem_write(cfg, struct.pack('<6I', *(config[k] for k in keys)))
        null = case.get('null')
        cpu.mem_write(source, struct.pack('<3I', 0, 0 if null == 'read' else read_at | 1,
                                          0 if null == 'clock' else clock_at | 1))
        cpu.mem_write(output, b'\xa5' * 8192)
        cpu.mem_write(stack, struct.pack('<I', 0 if null == 'result' else result))
        for reg, value in [(A.UC_ARM_REG_R0, 0 if null == 'config' else cfg),
                           (A.UC_ARM_REG_R1, 0 if null == 'source' else source),
                           (A.UC_ARM_REG_R2, 0 if null == 'output' else output),
                           (A.UC_ARM_REG_R3, 8192), (A.UC_ARM_REG_SP, stack),
                           (A.UC_ARM_REG_LR, halt | 1)]:
            cpu.reg_write(reg, value)
        cursor, ticks = [0], [0]

        def read(machine, pc, size, data):
            if cursor[0] < len(case['ports']):
                value = case['ports'][cursor[0]]; cursor[0] += 1
                machine.mem_write(machine.reg_read(A.UC_ARM_REG_R1), struct.pack('<I', value))
                machine.reg_write(A.UC_ARM_REG_R0, 0)
            else:
                machine.reg_write(A.UC_ARM_REG_R0, 1)
            machine.reg_write(A.UC_ARM_REG_PC, machine.reg_read(A.UC_ARM_REG_LR))

        def clock(machine, pc, size, data):
            ticks[0] += 1; machine.reg_write(A.UC_ARM_REG_R0, ticks[0])
            machine.reg_write(A.UC_ARM_REG_PC, machine.reg_read(A.UC_ARM_REG_LR))

        cpu.hook_add(U.UC_HOOK_CODE, read, begin=read_at, end=read_at)
        cpu.hook_add(U.UC_HOOK_CODE, clock, begin=clock_at, end=clock_at)
        trace = out / (case['name'] + '.blocks.gz')
        previous, observed = [None], set()
        with gzip.open(str(trace), 'wb', compresslevel=1) as log:
            def block(machine, pc, size, data):
                log.write(struct.pack('<II', pc, size))
                if (previous[0], pc) in allowed:
                    observed.add((previous[0], pc))
                previous[0] = ending.get(pc + size)
            cpu.hook_add(U.UC_HOOK_BLOCK, block)
            cpu.emu_start(start | 1, halt, timeout=10000000, count=2000000)
        assert cpu.reg_read(A.UC_ARM_REG_PC) == halt
        status = cpu.reg_read(A.UC_ARM_REG_R0)
        status = status - 2 ** 32 if status >= 2 ** 31 else status
        assert status == case['status'], (case['name'], status)
        data = bytes(cpu.mem_read(output, 8192))
        assert data == b'\xa5' * 8192 if status == -22 else data[:4608] == bytes(4608)
        rows.append(dict(case, config_used=config, status_observed=status,
            consumed_port_samples=cursor[0], clock_calls=ticks[0], trace=trace.name,
            trace_sha256=digest(trace), edges=[list(e) for e in sorted(observed)]))
        print(elf.parent.name, case['name'], len(observed), flush=True)
    result = dict(elf=str(elf.relative_to(ROOT)), elf_sha256=digest(elf),
        runner_sha256=digest(Path(__file__)), cases=rows, passed=len(rows),
        evidence_class='ARM_capture_execution_with_explicit_model_callback_inputs',
        scope=dict(range=[start, end], edges=[list(e) for e in sorted(allowed)]),
        physical_camera=False, original_symbolic_exploration=False)
    (out / 'results.json').write_text(json.dumps(result, indent=2, sort_keys=True) + '\n')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', required=True, type=Path)
    args = parser.parse_args()
    for name, suffix, binary in [('nrf', 'secure', 'tfm_s.elf'), ('lpc', 'lpc', 'zephyr.elf')]:
        run(ROOT / ('revision_artifacts/extensions/20261017T140556Z_e1_capture_' + suffix) / binary,
            args.out.resolve() / name)
