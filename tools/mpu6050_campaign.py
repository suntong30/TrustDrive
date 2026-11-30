#!/usr/bin/env python3
"""Paired native/recorder normal and physical NACK tests for the pinned MPU ELF."""
import argparse
import csv
import fcntl
import json
from pathlib import Path
import shutil
import statistics
import time

import pylink
from concolic import mpu_revision as mpu
from check_mpu6050_connection import PROJECT, BIN_HASH, ELF_HASH
from run_mpu6050_revision import run_capture, save
from run_tfm_probe import ROOT, PROBE_SERIAL, backup_flash, digest, jlink
from trustdrive_edge_coverage import Firmware, make_scope, report


def wait_halted(probe, timeout=40):
    deadline = time.monotonic() + timeout
    while not probe.halted():
        if time.monotonic() > deadline:
            raise TimeoutError('Native target exceeded its breakpoint wait budget')
        time.sleep(0.005)


def native_capture(directory, case, software_case=None):
    record = {'complete': False, 'case': case, 'elf_sha256': ELF_HASH,
              'binary_sha256': BIN_HASH, 'hardware_events': [], 'payloads': [],
              'method': 'Native CPU/IRQs with boundary/ISR stops and selected conditional single-steps; not native-speed timing or a full edge trace.'}
    probe = pylink.JLink()
    software_fault = None
    fault_bps = {}
    if software_case:
        from concolic.mpu_software_fault import SoftwareFault, EVIDENCE_CLASS, HOOK_PCS, NRFX_TYPE
        software_fault = SoftwareFault(software_case)
        if case != software_fault.spec['base_case']:
            raise ValueError('Software fault base case mismatch')
        record['evidence_class'] = EVIDENCE_CLASS
        record['software_fault'] = software_fault.snapshot()
    start = time.monotonic()
    try:
        probe.open(serial_no=int(PROBE_SERIAL))
        probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
        probe.connect('NRF5340_XXAA_APP', speed=4000)
        probe.reset(halt=True)
        probe.breakpoint_clear_all()
        expected = (PROJECT / 'zephyr.bin').read_bytes()
        if bytes(probe.memory_read8(0, len(expected))) != expected:
            raise RuntimeError('Native firmware identity mismatch')
        record['hardware_image_verified'] = True
        registers = {probe.register_name(i).split(' ')[0]: i for i in probe.register_list()}
        def read_reg(name):
            return probe.register_read(registers[{'pc': 'R15', 'sp': 'R13'}.get(name, name.upper())])
        def write_reg(name, value):
            probe.register_write(registers[name.upper()], value)
        def step():
            probe.step()
            wait_halted(probe, 1)
        probe.hardware_breakpoint_set(mpu.ENTRY, thumb=True)
        probe.restart()
        wait_halted(probe)
        if read_reg('pc') & ~1 != mpu.ENTRY:
            raise RuntimeError('Native entry was not reached')
        record['before'] = bytes(probe.memory_read8(mpu.DATA, 20)).hex()
        record['cpuid'] = probe.memory_read32(0xe000ed00, 1)[0]
        if case == 'held_busy':
            record['state_preparation'] = mpu.prepare_held_busy(probe)
        record['fault_setup'] = mpu.prepare_fault(case,
            lambda addr: probe.memory_read32(addr, 1)[0],
            lambda addr, value: probe.memory_write32(addr, [value]))
        if case == 'irq_timeout':
            from concolic.mpu_timeout_revision import snapshot_context
            record['cpu_context'] = snapshot_context(probe)
        probe.breakpoint_clear_all()
        probe.hardware_breakpoint_set(mpu.CALL, thumb=True)
        probe.restart()
        wait_halted(probe, 3)
        if read_reg('pc') & ~1 != mpu.CALL:
            raise RuntimeError('Expected I2C call boundary was not reached')
        record['request'] = mpu.apply_request(case, read_reg, write_reg, probe.memory_read8,
                                            lambda addr: probe.memory_read32(addr, 1)[0])
        probe.breakpoint_clear_all()
        probe.hardware_breakpoint_set(mpu.EXIT, thumb=True)
        irq_bp = probe.hardware_breakpoint_set(mpu.IRQ, thumb=True)
        message_bp = probe.hardware_breakpoint_set(mpu.MESSAGE, thumb=True) if case == 'receive_nack' else None
        edge_bps = {} if software_fault else {
            pc: probe.hardware_breakpoint_set(pc, thumb=True) for pc in mpu.NATIVE_EDGE_TARGETS[case]}
        record['branch_witnesses'] = []
        record['message_preparations'] = []
        resume = True
        for _ in range(256 if software_fault else 32):
            active_stops = set(fault_bps) | set(edge_bps) | {mpu.EXIT}
            if irq_bp is not None:
                active_stops.add(mpu.IRQ)
            if message_bp is not None:
                active_stops.add(mpu.MESSAGE)
            if resume or read_reg('pc') & ~1 not in active_stops:
                probe.restart()
                wait_halted(probe, 3)
            resume = True
            pc = read_reg('pc') & ~1
            if pc in fault_bps:
                probe.breakpoint_clear(fault_bps.pop(pc))
                software_fault.handle(pc, read_reg, write_reg, step,
                                      lambda addr: probe.memory_read32(addr, 1)[0])
                fault_bps[pc] = probe.hardware_breakpoint_set(pc, thumb=True)
                record['software_fault'] = software_fault.snapshot()
                resume = False
                continue
            if pc in edge_bps:
                if case == 'irq_timeout':
                    state = {name: probe.memory_read32(addr, 1)[0] for name, addr in mpu.REGISTERS.items()}
                    state.update(boundary_pc=hex(pc), wait_return=mpu.signed(read_reg('r0')))
                    record['hardware_events'].append(state)
                probe.breakpoint_clear(edge_bps.pop(pc))
                probe.step()
                wait_halted(probe, 1)
                record['branch_witnesses'].append([hex(pc), hex(read_reg('pc') & ~1)])
                edge_bps[pc] = probe.hardware_breakpoint_set(pc, thumb=True)
                if software_fault:
                    resume = False
                continue
            if pc == mpu.MESSAGE and message_bp is not None:
                changed = mpu.mutate_receive_address(read_reg,
                    lambda addr: probe.memory_read32(addr, 1)[0],
                    lambda addr, value: probe.memory_write32(addr, [value]))
                record['message_preparations'].append(changed)
                probe.breakpoint_clear(message_bp)
                message_bp = None
                if not changed['receive_mutated']:
                    probe.step()
                    wait_halted(probe, 1)
                    message_bp = probe.hardware_breakpoint_set(mpu.MESSAGE, thumb=True)
                continue
            if pc == mpu.EXIT:
                record['return_value'] = mpu.signed(read_reg('r0'))
                record['after'] = bytes(probe.memory_read8(mpu.DATA, 20)).hex()
                record['driver_result'] = probe.memory_read32(mpu.DRIVER_RESULT, 1)[0]
                record['complete'] = True
                break
            if pc != mpu.IRQ:
                raise RuntimeError('Unexpected native stop at %#x' % pc)
            state = {name: probe.memory_read32(addr, 1)[0] for name, addr in mpu.REGISTERS.items()}
            if case in ('short_rx', 'coalesced_nack'):
                state.update({name: probe.memory_read32(addr, 1)[0] for name, addr in mpu.FAULT_REGISTERS.items()})
            record['hardware_events'].append(state)
            if software_fault and not software_fault.armed and state['error_event'] and state['address'] == 0x69:
                software_fault.arm(state, probe.memory_read8(NRFX_TYPE, 1)[0])
                record['software_fault'] = software_fault.snapshot()
                # Release the ISR-entry comparator before installing the three
                # result hooks and up to four native witnesses (eight slots total).
                probe.breakpoint_clear(irq_bp)
                irq_bp = None
                fault_bps = {pc: probe.hardware_breakpoint_set(pc, thumb=True) for pc in HOOK_PCS}
                edge_bps = {pc: probe.hardware_breakpoint_set(pc, thumb=True)
                            for pc, _ in software_fault.spec['edges']}
                step()
                resume = False
                continue
            pointer = state['rx_pointer']
            if state['rx_amount'] == 14 and 0x20000000 <= pointer <= 0x20080000 - 14:
                record['payloads'].append(bytes(probe.memory_read8(pointer, 14)).hex())
            probe.breakpoint_clear(irq_bp)
            probe.step()
            wait_halted(probe, 1)
            irq_bp = probe.hardware_breakpoint_set(mpu.IRQ, thumb=True)
        if not record['complete']:
            raise RuntimeError('Native ISR stop budget exceeded')
        if case == 'held_busy':
            record['held_busy_after'] = probe.memory_read8(0x2000040c, 1)[0]
        if software_fault:
            from concolic.mpu_software_fault import output_oracle
            record['software_fault'] = software_fault.snapshot()
            record['backing_pending_at_exit'] = mpu.pending_twim_irq(lambda addr: probe.memory_read32(addr, 1)[0])
            record['oracle'] = output_oracle(software_case, record['before'], record['after'],
                record['return_value'], record['driver_result'], record['software_fault'], record['backing_pending_at_exit'])
        else:
            record['oracle'] = mpu.output_oracle(case, record['before'], record['after'],
                record['return_value'], record['payloads'], record['hardware_events'])
    except Exception as error:
        record['error'] = str(error)
    finally:
        try:
            if probe.connected():
                probe.halt()
                probe.breakpoint_clear_all()
        finally:
            probe.close()
            record['instrumented_host_elapsed_s'] = time.monotonic() - start
            save(directory / 'native.json', record)
    return record


def scope_spec():
    return {'elf_sha256': ELF_HASH, 'metric': 'binary conditional branch outcomes, not all CFG paths',
            'frozen_before_campaign': True,
            'indirect_notes': 'Two callback targets resolved from this ELF/config. Remaining indirect sites are reported, not removed.',
            'transactions': [{
                'name': 'mpu6050_sample_fetch_with_driver_callees', 'entry': hex(mpu.ENTRY),
                'exits': [hex(mpu.EXIT)], 'functions': ['mpu6050_sample_fetch', 'nrfx_twim_1_irq_handler'],
                'indirect_targets': {'0x69b2': ['i2c_nrfx_twim_transfer'],
                                     '0x41b0': ['event_handler@0x23d8']},
                'trace_window': {'start_reason': 'transaction_entry_0x69b8',
                                 'end_reasons': ['transaction_exit_0x6a18']},
                'excluded_functions': {},
                'limitations': 'Includes direct RTOS callees, not asynchronous system-tick/exception execution. No contract edge exclusions.'}]}


def recorder_result(directory, case):
    manifest = json.loads((directory / 'capture_manifest.json').read_text())
    records = [json.loads(line) for line in (directory / 'trustdrive_trace.jsonl').read_text().splitlines()
               if line.strip()]
    payloads = [r['raw_value'] for r in records if r.get('kind') == 'buffer_readback'
                and r.get('raw_len') == 14 and len(r.get('raw_value', '')) == 28]
    ends = [b for b in manifest['boundaries'] if b['name'] == 'recorder_end']
    result = mpu.signed(ends[-1]['r0'])
    return {'return_value': result, 'payloads': payloads,
            'driver_result': manifest.get('mpu_driver_result'),
            'state_preparation': manifest.get('mpu_state_preparation'),
            'oracle': mpu.output_oracle(case, manifest['mpu_before'], manifest['mpu_after'],
                                       result, payloads, manifest['mpu_hardware_events'])}


def write_csv(path, rows):
    if rows:
        with path.open('w', newline='') as handle:
            writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
            writer.writeheader()
            writer.writerows(rows)


def summarize(directory, plan, rows):
    firmware = Firmware(PROJECT / 'zephyr.elf')
    _, allowed, unresolved = make_scope(firmware, plan['scope']['transactions'][0])
    observed = set()
    normal_edges = set()
    for row in rows:
        if row.get('coverage_file'):
            coverage = json.loads((directory / row['coverage_file']).read_text())
            edges = {tuple(int(pc, 0) for pc in edge) for edge in coverage['details'][0]['observed_edges']}
            observed.update(edges)
            if row['case'] == 'normal':
                normal_edges.update(edges)
    inventory = []
    for source, destination in sorted(allowed):
        owner = firmware.owner(source)
        inventory.append({'source': hex(source), 'destination': hex(destination),
                          'function': '/'.join(firmware.functions[owner]['names']),
                          'instruction': firmware.instructions[source].mnemonic,
                          'observed': (source, destination) in observed,
                          'normal_observed': (source, destination) in normal_edges,
                          'contract_excluded': False})
    write_csv(directory / 'branch_inventory.csv', inventory)
    functions = []
    for name in sorted({r['function'] for r in inventory}):
        local = [r for r in inventory if r['function'] == name]
        functions.append({'function': name, 'total_edges': len(local),
                          'normal_observed': sum(r['normal_observed'] for r in local),
                          'observed_edges': sum(r['observed'] for r in local)})
    write_csv(directory / 'function_coverage.csv', functions)
    summary = {'planned_pairs': len(plan['cases']) * plan['repeat'], 'completed_pairs': len(rows),
               'passed_pairs': sum(row.get('passed', False) for row in rows),
               'static_conditional_edges': len(allowed), 'observed_edges': len(observed),
               'normal_observed_edges': len(normal_edges), 'new_edges_from_error_case': len(observed - normal_edges),
               'coverage_pct': round(100 * len(observed) / len(allowed), 2),
               'unobserved_edges': len(allowed - observed), 'contract_excluded_edges': 0,
               'unresolved_indirect_sites': [hex(pc) for pc in sorted(unresolved)],
               'native_edge_coverage': 'selected critical edges single-stepped; not full native coverage',
               'symbolic_edge_coverage': 'not_inferred_from_input_tests',
               'synthesis_status': 'not_tested', 'deployment_status': 'not_tested', 'by_case': {}}
    for case in plan['cases']:
        group = [row for row in rows if row['case'] == case]
        durations = [row['recorder']['host_elapsed_s'] for row in group if row.get('recorder')]
        summary['by_case'][case] = {'pairs': len(group), 'passed_pairs': sum(r.get('passed', False) for r in group),
            'recorder_instrumented_host_s_mean': statistics.mean(durations) if durations else None,
            'recorder_instrumented_host_s_sample_sd': statistics.stdev(durations) if len(durations) > 1 else None,
            'timing_warning': 'Snapshot/debug/edge logging included; not deployed latency or paper performance.'}
    save(directory / 'summary.json', summary)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--cases', nargs='+', choices=sorted(mpu.CASES), default=['normal', 'address_nack'])
    args = parser.parse_args()
    if not 1 <= args.repeat <= 5:
        parser.error('Use 1..5 independently reset repetitions per case')
    if digest(PROJECT / 'zephyr.bin') != BIN_HASH or digest(PROJECT / 'zephyr.elf') != ELF_HASH:
        parser.error('Firmware changed; revalidate injection addresses before hardware access')
    out = ROOT / 'revision_artifacts/mpu6050_campaign' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True)
    plan = {'created_utc': time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
            'cases': args.cases, 'repeat': args.repeat,
            'scope': scope_spec(), 'elf_sha256': ELF_HASH, 'binary_sha256': BIN_HASH,
            'native_branch_witnesses_required': True,
            'original_flash_restored': False, 'probe_serial': PROBE_SERIAL}
    save(out / 'scope.json', plan['scope'])
    plan['scope_sha256'] = digest(out / 'scope.json')
    # Materialize the complete static denominator before the first hardware run.
    Firmware(PROJECT / 'zephyr.elf')
    sources = out / 'sources'
    sources.mkdir()
    for source in [Path(__file__), Path(mpu.__file__), PROJECT / 'driver.py', PROJECT / 'placement_policy.py',
                   ROOT / 'tools/run_mpu6050_revision.py', ROOT / 'tools/run_tfm_probe.py',
                   ROOT / 'tools/trustdrive_edge_coverage.py', ROOT / 'concolic/concolic/capture_evidence.py',
                   ROOT / 'concolic/concolic/peripheral.py', ROOT / 'concolic/concolic/placement.py']:
        shutil.copy2(source, sources / source.name)
    if 'irq_timeout' in args.cases:
        for source in (ROOT / 'concolic/concolic/mpu_timeout_revision.py', ROOT / 'tools/mpu_context.S',
                       ROOT / 'qemu-3.0.0/hw/intc/armv7m_nvic.c', ROOT / 'qemu-3.0.0/qapi/misc.json'):
            shutil.copy2(source, sources / source.name)
    plan['qemu_binary_sha256'] = digest(ROOT / 'build/arm-softmmu/qemu-system-arm')
    plan['source_sha256'] = {p.name: digest(p) for p in sources.iterdir()}
    save(out / 'plan.json', plan)
    rows = []
    summarize(out, plan, rows)
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            backup = backup_flash(out)
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        plan['original_flash_sha256'] = digest(backup)
        try:
            flashed = jlink(['h', 'loadbin %s 0x0' % (PROJECT / 'zephyr.bin'),
                             'verifybin %s 0x0' % (PROJECT / 'zephyr.bin')], out / 'flash.log')
            if 'Verify successful.' not in flashed:
                raise RuntimeError('Campaign flash identity not verified')
            for repeat in range(args.repeat):
                for case in plan['cases']:
                    directory = out / ('%s-r%02d' % (case, repeat + 1))
                    directory.mkdir()
                    row = {'case': case, 'repeat': repeat + 1, 'passed': False}
                    try:
                        row['native'] = native_capture(directory, case)
                        recording = directory / 'recorder'
                        recording.mkdir()
                        row['recorder'] = run_capture(recording, {
                            'TRUSTDRIVE_POLLING_SYMBOL': 'mpu6050_sample_fetch',
                            'TRUSTDRIVE_POLLING_EXIT_ADDRS': hex(mpu.EXIT),
                            'TRUSTDRIVE_MPU_REVISION_CASE': case})
                        if row['recorder']['exit_code'] == 0:
                            row['recorder_oracle'] = recorder_result(recording, case)
                            coverage = report(PROJECT / 'zephyr.elf', out / 'scope.json', recording)
                            save(directory / 'coverage.json', coverage)
                            row['coverage_file'] = str((directory / 'coverage.json').relative_to(out))
                            row['driver_completion_matches'] = mpu.driver_completion_matches(case,
                                row['native'].get('driver_result'), row['recorder_oracle']['driver_result'],
                                row['native'].get('state_preparation'), row['recorder_oracle']['state_preparation'])
                            row['passed'] = bool(row['native'].get('oracle', {}).get('passed')
                                and row['recorder_oracle']['oracle']['passed']
                                and row['recorder']['identity_verified']
                                and row['recorder']['recording_failures'] == 0
                                and row['driver_completion_matches']
                                and coverage['rows'][0]['execution_status'] == 'completed')
                    except Exception as error:
                        row['error'] = str(error)
                    rows.append(row)
                    save(directory / 'result.json', row)
                    save(out / 'results.json', rows)
                    print(json.dumps({'case': case, 'repeat': repeat + 1, 'passed': row['passed'],
                                      'error': row.get('error'), 'directory': str(directory)}), flush=True)
                    if not row['passed']:
                        raise RuntimeError('Campaign stopped on failed paired oracle; raw evidence retained')
        except Exception as error:
            plan['error'] = str(error)
        finally:
            try:
                restored = jlink(['h', 'loadbin %s 0x0' % backup,
                                  'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
                plan['original_flash_restored'] = 'Verify successful.' in restored
            finally:
                save(out / 'plan.json', plan)
    summary = summarize(out, plan, rows)
    print('Evidence: ' + str(out), flush=True)
    print(json.dumps(summary, indent=2, sort_keys=True), flush=True)
    return int(not plan['original_flash_restored'] or summary['passed_pairs'] != summary['planned_pairs'])


if __name__ == '__main__':
    raise SystemExit(main())
