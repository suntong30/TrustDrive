#!/usr/bin/env python3
"""Run the frozen recorder on a complete native MPU transaction in a CPU model.

The peripheral callback is a model, never a physical oracle.  Angr executes
the unchanged ELF from a live Unicorn register/RAM snapshot.  This measures
recording, not the absent historical full-system boot or synthesis backend.
"""
import argparse
import copy
import csv
import hashlib
import importlib.util
import json
import logging
import math
from pathlib import Path
import statistics
import struct
import subprocess
import sys
import time
import shutil
from types import SimpleNamespace

import angr
import claripy
import unicorn as U
from unicorn import arm_const as A
from concolic.peripheral import IgnorePeripheral
from concolic import utils
import model_native_mpu6050_coverage as M

ROOT = M.ROOT
VARIANTS = ('conservative', 'symbolic', 'no_batch')
CASES = ('normal', 'anack', 'short')


def load_policy(variant):
    path = ROOT / 'revision_runtime/mpu_symbolic_policy.py'
    spec = importlib.util.spec_from_file_location('paired_policy', str(path))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    policy = copy.deepcopy(module.PLACEMENT_POLICY)
    # The sole symbolic-policy intervention is classifying ERRORSRC as a
    # control read. All other thresholds and settings are held constant.
    if variant != 'symbolic':
        policy['control_reads'].remove(M.TWIM + 0x4c4)
    if variant == 'no_batch':
        policy['mode'] = 'trustdrive_no_batch'
    return policy


class ModelTransport:
    def __init__(self, machine):
        self.m = machine

    def read_memory(self, address, size, num_words=1, raw=False):
        if M.TWIM <= address < M.TWIM + 0x1000:
            M.Machine.mmio(self.m, self.m.cpu, U.UC_MEM_READ, address, size, 0, None)
        data = bytes(self.m.cpu.mem_read(address, size*num_words))
        return data if raw else int.from_bytes(data, 'little')

    def write_memory(self, address, size, value, raw=False):
        data = bytes(value) if raw else int(value).to_bytes(size, 'little')
        if M.TWIM <= address < M.TWIM + 0x1000:
            M.Machine.mmio(self.m, self.m.cpu, U.UC_MEM_WRITE, address, size,
                           int.from_bytes(data, 'little'), None)
        self.m.cpu.mem_write(address, data)
        return True


class CpuMemory:
    def __init__(self, machine):
        self.m = machine

    def read_memory(self, address, size, num_words=1, raw=False):
        data = bytes(self.m.cpu.mem_read(address, size*num_words))
        return data if raw else int.from_bytes(data, 'little')

    def write_memory(self, address, size, value, raw=False):
        self.m.cpu.mem_write(address, bytes(value) if raw else int(value).to_bytes(size, 'little'))
        return True


class RecordingMachine(M.Machine):
    def __init__(self, case, out, variant):
        self.recorder = None
        super().__init__(case, out)
        self.variant = variant
        self.policy_config = load_policy(variant)
        start = time.perf_counter()
        self.project = angr.Project(str(M.ELF), auto_load_libs=False)
        self.project.factory.avatar_state = self.live_state
        target = SimpleNamespace(angr=self.project, ram_file=None)
        target.write_memory = CpuMemory(self).write_memory
        target.read_memory = CpuMemory(self).read_memory
        self.recorder = IgnorePeripheral('modeled_twim', M.TWIM, 0x1000,
            (ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/zephyr.bin').read_bytes(),
            0, target, CpuMemory(self), jlink_target=ModelTransport(self),
            is_use_real=True, placement_policy=self.policy_config,
            trace_file=str(out / 'recorder.jsonl'))
        # is_use_real routes to the original callback implementation. The
        # callback object above explicitly supplies modeled state, not J-Link.
        self.project_prepare_s = time.perf_counter() - start
        self.transaction_s = None

    def live_state(self, target, load_register_from, ram_file):
        pc = load_register_from['pc'] | 1
        state = self.project.factory.blank_state(addr=pc)
        state.memory.store(0x20000000, bytes(self.cpu.mem_read(0x20000000, 0x80000)))
        for name, value in load_register_from.items():
            if name in state.arch.registers:
                state.registers.store(name, claripy.BVV(value, 32))
        state.regs.pc = pc
        state.scratch.ins_addr = pc
        state.scratch.bbl_addr = pc
        state.scratch.stmt_idx = 0
        state.history.jumpkind = 'Ijk_Boring'
        return state

    def mmio(self, cpu, access, address, size, value, extra):
        if self.recorder is None or self.phase != 'read' or not M.TWIM <= address < M.TWIM + 0x1000:
            return M.Machine.mmio(self, cpu, access, address, size, value, extra)
        pc = cpu.reg_read(A.UC_ARM_REG_PC)
        regs = [cpu.reg_read(r) for r in M.REGS[:16]] + [cpu.reg_read(A.UC_ARM_REG_XPSR)]
        if access == U.UC_MEM_WRITE:
            self.recorder.nop_write(address - M.TWIM, size, value, pc, regs)
        else:
            observed = self.recorder.hw_read(address - M.TWIM, size, pc, regs)
            cpu.mem_write(address, int(observed).to_bytes(size, 'little'))
        if self.recorder.recording_failure:
            raise RuntimeError(self.recorder.recording_failure)

    def invoke(self, name, args=(), stack=0x2007a000):
        if name != 'mpu6050_sample_fetch':
            return super().invoke(name, args, stack)
        start = time.perf_counter()
        result = super().invoke(name, args, stack)
        self.recorder.end_transaction('modeled_native_transaction_return')
        self.transaction_s = time.perf_counter() - start
        return result


def worker(out, variant, fault):
    frozen = json.loads((ROOT / 'revision_artifacts/unchanged_technique_20261016/subject_manifest.json').read_text())['files']
    paths = ['concolic/concolic/peripheral.py', 'concolic/concolic/placement.py',
             'concolic/concolic/symbolic_budget.py', 'concolic/concolic/utils.py', 'concolic/concolic/algs.py']
    for p in paths:
        assert M.sha(ROOT / p) == frozen[p], p
    case = dict(name=fault, fault=fault, delivery='after_pend')
    started = time.perf_counter()
    m = RecordingMachine(case, out, variant)
    try:
        result = m.run()
        m.recorder.shutdown()
        pointer = m.read(0x76a0+16)
        payload = bytes(m.cpu.mem_read(pointer, 6)) + bytes(m.cpu.mem_read(pointer+8, 8))
        events = [json.loads(line) for line in (out / 'recorder.jsonl').read_text().splitlines()]
        from collections import Counter
        kinds = dict(Counter(e['kind'] for e in events))
        result.update(variant=variant, fault=fault, transaction_s=m.transaction_s,
            output_bytes=payload.hex(),
            project_prepare_s=m.project_prepare_s, worker_s=time.perf_counter()-started,
            stats=m.recorder.stats.to_dict(), kinds=kinds,
            policy=m.policy_config, frozen_sources={p: frozen[p] for p in paths},
            raw_pc_sha256=hashlib.sha256(struct.pack('<%dI' % len(m.trace), *m.trace)).hexdigest(),
            recorder_sha256=M.sha(out / 'recorder.jsonl'),
            validation_scope='Modeled peripheral callback; no physical validation',
            transaction_scope='Native sample-fetch and original ISR with initialized kernel; no full RTOS boot or synthesis')
        M.save(out / 'result.json', result)
    except Exception as exc:
        m.recorder.tracer.close()
        M.save(out / 'failure.json', dict(error=repr(exc), variant=variant, fault=fault))
        raise


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--out', type=Path, required=True)
    p.add_argument('--worker', action='store_true')
    p.add_argument('--variant', choices=VARIANTS)
    p.add_argument('--fault', choices=CASES)
    p.add_argument('--repeats', type=int, default=3)
    args = p.parse_args()
    logging.basicConfig(level=logging.ERROR)
    for name in logging.Logger.manager.loggerDict:
        logging.getLogger(name).setLevel(logging.ERROR)
    out = args.out.resolve()
    if args.worker:
        worker(out, args.variant, args.fault)
        return
    assert args.repeats >= 3
    out.mkdir(parents=True, exist_ok=False)
    plan = dict(variants=VARIANTS, cases=CASES, repeats=args.repeats,
        unit='fresh process per transaction', elf_sha256=M.EXPECTED,
        order='rotate variant order by repeat; fixed case order',
        primary_metric='transaction host seconds including recorder and symbolic solver',
        excluded='process/project setup, trace serialization; not MCU latency',
        oracle='original native driver return and fixed sample bytes; pairwise output/control-flow equality',
        physical_validation=False, source_sha256=M.sha(Path(__file__)))
    M.save(out / 'plan.json', plan)
    sources = [Path(__file__).resolve(), ROOT/'tools/model_native_mpu6050_coverage.py',
               ROOT/'revision_runtime/mpu_symbolic_policy.py',
               ROOT/'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py',
               ROOT/'tools/trustdrive_edge_coverage.py']
    (out / 'sources').mkdir()
    for source in sources:
        shutil.copy2(str(source), str(out/'sources'/source.name))
    M.save(out/'source_manifest.json', {str(source.relative_to(ROOT)): M.sha(source) for source in sources})
    rows = []
    for repeat in range(args.repeats):
        order = VARIANTS[repeat % 3:] + VARIANTS[:repeat % 3]
        for fault in CASES:
            for variant in order:
                directory = out / ('r%02d-%s-%s' % (repeat+1, fault, variant))
                command = [sys.executable, str(Path(__file__).resolve()), '--worker', '--out', str(directory),
                           '--variant', variant, '--fault', fault]
                start = time.perf_counter()
                with (out / (directory.name+'.log')).open('w') as log:
                    r = subprocess.run(command, stdout=log, stderr=subprocess.STDOUT, timeout=90)
                if r.returncode:
                    raise RuntimeError('Preserved failed run: '+str(directory))
                row = json.loads((directory / 'result.json').read_text())
                row.update(repeat=repeat+1, path=str(directory.relative_to(out)), process_s=time.perf_counter()-start)
                rows.append(row)
                M.save(out / 'runs.json', rows)
                print(directory.name, 'passed', round(row['transaction_s'], 5), flush=True)
    grouped = {}
    for row in rows:
        grouped.setdefault((row['fault'], row['variant']), []).append(row)
    summaries = []
    for (fault, variant), group in sorted(grouped.items()):
        values = [r['transaction_s'] for r in group]
        n = len(values); mean = statistics.mean(values); sd = statistics.stdev(values)
        assert n == 3, 't critical value requires three repeats'
        half = 4.302652729911275*sd/math.sqrt(n)
        summaries.append(dict(fault=fault, variant=variant, n=n, mean_s=mean, sd_s=sd,
            ci95_low_s=mean-half, ci95_high_s=mean+half,
            outcome_counts=sorted(set(len(r['edges']) for r in group)),
            symbolic_reads=[r['stats']['symbolic_reads'] for r in group],
            validation_failures=[r['stats']['validation_failures'] for r in group],
            flushes=[r['stats']['flushes'] for r in group],
            transport_writes=[r['stats']['jlink_writes'] for r in group]))
    equivalence = []
    for repeat in range(1, 4):
        for fault in CASES:
            selected = [r for r in rows if r['repeat']==repeat and r['fault']==fault]
            signatures = {(r['result'], r['output_bytes'], r['raw_pc_sha256']) for r in selected}
            assert len(signatures)==1, (repeat, fault, signatures)
            equivalence.append(dict(repeat=repeat, fault=fault, pc_and_output_equivalent=True))
    M.save(out / 'summary.json', dict(complete=True, runs=len(rows), statistics=summaries,
        equivalence=equivalence, physical_validations_added=0, evidence_class='recorder_with_CPU_peripheral_model'))


if __name__ == '__main__':
    main()
