#!/usr/bin/env python3
"""Paired native/hybrid recordings of the extension firmware's seven APIs."""
import argparse
import fcntl
import json
import os
from pathlib import Path
import shutil
import signal
import subprocess
import sys
import time

import pylink
from elftools.elf.elffile import ELFFile
from run_extension_image import LENGTHS
from run_tfm_probe import ROOT, PROBE_SERIAL, backup_flash, digest, jlink
from mpu6050_campaign import wait_halted

DRIVER = ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/driver.py'
POLICY = ROOT / 'revision_runtime/native_extensions/placement_policy.py'


def save(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def signed(value):
    return value - (1 << 32) if value & (1 << 31) else value


def native(artifacts, symbols, op):
    probe = pylink.JLink()
    try:
        probe.open(serial_no=int(PROBE_SERIAL))
        probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
        probe.connect('NRF5340_XXAA_APP', speed=4000)
        probe.reset(halt=True)
        probe.breakpoint_clear_all()
        expected = (artifacts / 'zephyr.bin').read_bytes()
        if bytes(probe.memory_read8(0, len(expected))) != expected:
            raise RuntimeError('Native image mismatch')
        registers = {probe.register_name(i).split(' ')[0]: i for i in probe.register_list()}
        def reg(name):
            return probe.register_read(registers[name])
        entry = symbols['td_transaction'][0] & ~1
        probe.hardware_breakpoint_set(entry, thumb=True)
        probe.restart()
        wait_halted(probe, 40)
        if reg('R15') & ~1 != entry:
            raise RuntimeError('Native entry not reached')
        probe.breakpoint_clear_all()
        probe.register_write(registers['R0'], op)
        # The saved caller return is outside the transaction. Native IRQ delivery
        # remains enabled, with no host-written device status or output bytes.
        stop = reg('R14') & ~1
        probe.hardware_breakpoint_set(stop, thumb=True)
        probe.restart()
        wait_halted(probe, 5)
        if reg('R15') & ~1 != stop:
            raise RuntimeError('Native return not reached')
        count = probe.memory_read32(symbols['td_output_length'][0], 1)[0]
        if count > 16:
            raise RuntimeError('Native output length invalid')
        output = bytes(probe.memory_read8(symbols['td_output'][0], count)).hex()
        return dict(complete=True, operation=op, return_value=signed(reg('R0')),
                    output_hex=output, output_length=count, hardware_image_verified=True,
                    binary_sha256=digest(artifacts / 'zephyr.bin'), elf_sha256=digest(artifacts / 'zephyr.elf'))
    finally:
        if probe.opened():
            probe.breakpoint_clear_all()
            probe.close()


def record(artifacts, directory, op):
    env = {k: v for k, v in os.environ.items() if not k.startswith(('TRUSTDRIVE_', 'LAELAPS_'))}
    env.update(TRUSTDRIVE_OUT_DIR=str(directory), TRUSTDRIVE_EDGE_TRACE='1',
        TRUSTDRIVE_TRACE_FILE=str(directory / 'trustdrive_trace.jsonl'),
        TRUSTDRIVE_POLICY_PY=str(POLICY), TRUSTDRIVE_GENERIC_ELF='1',
        TRUSTDRIVE_POLLING_SYMBOL='td_transaction', TRUSTDRIVE_ENTRY_R0=str(op),
        TRUSTDRIVE_OUTPUT_SYMBOL='td_output', TRUSTDRIVE_OUTPUT_LENGTH_SYMBOL='td_output_length',
        TRUSTDRIVE_CAPTURE_MODE='polling', TRUSTDRIVE_POLLING_IRQ_BRIDGE='1',
        TRUSTDRIVE_ENTRY_WAIT_S='45', TRUSTDRIVE_QEMU_WAIT_S='30', TRUSTDRIVE_WAIT_HEARTBEAT_S='5',
        LAELAPS_PLACEMENT_MODE='trustdrive', LAELAPS_JLINK_RESET='1',
        LAELAPS_JLINK_SERIAL=PROBE_SERIAL, LAELAPS_GDB_PORT='1246', LAELAPS_QMP_PORT='33460')
    if op == 5:
        env.update(TRUSTDRIVE_IRQ_BRIDGE_CALLER='adc_nrfx_read',
            TRUSTDRIVE_IRQ_BRIDGE_CALLEE='adc_context_start_sampling',
            TRUSTDRIVE_IRQ_HANDLER_SYMBOL='saadc_irq_handler',
            TRUSTDRIVE_IRQ_SPEC=json.dumps(dict(inten=0x5000e300, events=[
                [0x5000e104, 2], [0x5000e110, 16], [0x5000e114, 32]])))
    if op == 6:
        env.update(TRUSTDRIVE_IRQ_BRIDGE_CALLER='spi_nrfx_transceive',
            TRUSTDRIVE_IRQ_BRIDGE_CALLEE='transfer_next_chunk',
            TRUSTDRIVE_IRQ_HANDLER_SYMBOL='nrfx_spim_4_irq_handler',
            TRUSTDRIVE_IRQ_SPEC=json.dumps(dict(inten=0x5000a300, events=[
                [0x5000a104, 2], [0x5000a118, 64]])))
    start = time.monotonic()
    with (directory.parent / 'recorder_console.log').open('w') as console:
        child = subprocess.Popen([sys.executable, str(DRIVER)], cwd=str(artifacts), env=env,
                                 stdout=console, stderr=subprocess.STDOUT, start_new_session=True)
        try:
            code = child.wait(timeout=180)
        except subprocess.TimeoutExpired:
            code = -1
        finally:
            try:
                os.killpg(child.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
            try:
                child.wait(timeout=5)
            except subprocess.TimeoutExpired:
                os.killpg(child.pid, signal.SIGKILL)
                child.wait()
    return dict(exit_code=code, elapsed_s=time.monotonic() - start)


def oracle(directory, reference, run, artifacts, op):
    manifest = json.loads((directory / 'capture_manifest.json').read_text())
    events = [json.loads(line) for line in (directory / 'trustdrive_trace.jsonl').read_text().splitlines()]
    failures = [e for e in events if e.get('kind') in (
        'recording_failure', 'read_default_zero', 'control_validation_hardware_fallback_failed')]
    buffers = [e for e in events if e.get('kind') == 'buffer_readback']
    output = manifest.get('application_output', {})
    ends = [b for b in manifest.get('boundaries', []) if b['name'] == 'recorder_end']
    length = LENGTHS[op]
    payloads = [b.get('raw_value') for b in buffers if b.get('size') == b.get('raw_len') == length]
    passed = bool(run['exit_code'] == 0 and manifest.get('recording_complete')
        and manifest.get('hardware_image_verified') and not failures
        and manifest.get('hardware_read_cache_disabled') is True
        and manifest.get('elf_sha256') == digest(artifacts / 'zephyr.elf')
        and manifest.get('binary_sha256') == digest(artifacts / 'zephyr.bin')
        and reference['complete'] and reference['return_value'] == 0
        and reference['output_length'] == length and ends and ends[-1]['r0'] == 0
        and output.get('length') == length and len(payloads) == 1 and output.get('raw_value') == payloads[0])
    if op == 1:
        passed &= output.get('raw_value') == reference['output_hex'] == '68'
    if op == 6:
        passed &= str(output.get('raw_value'))[2:] == reference['output_hex'][2:] == 'c22817'
    if op == 5:
        passed &= len(bytes.fromhex(output.get('raw_value', ''))) == 2
    return dict(passed=bool(passed), operation=op, native=reference, recorder=run,
        trace_sha256=digest(directory / 'trustdrive_trace.jsonl'),
        capture_manifest_sha256=digest(directory / 'capture_manifest.json'),
        hardware_buffer_equals_application_output=output.get('raw_value') in payloads,
        payloads=payloads, application_output=output,
        limitation='Live sensor values can differ between native and recorded executions; equality is checked against each recording’s physical DMA readback. ISR bridge is not a native race test.')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('artifacts', type=Path)
    parser.add_argument('--operations', default='0,1,2,3,4,5,6')
    parser.add_argument('--repeat', type=int, default=1)
    parser.add_argument('--wait-for-board', action='store_true', help='Queue behind another serialized revision campaign')
    args = parser.parse_args()
    operations = [int(v) for v in args.operations.split(',')]
    if not operations or any(v not in LENGTHS for v in operations) or not 1 <= args.repeat <= 3:
        parser.error('Invalid operation/repetition set')
    artifacts = args.artifacts.resolve()
    build = json.loads((artifacts / 'build.json').read_text())
    for name in ('zephyr.elf', 'zephyr.bin'):
        if digest(artifacts / name) != build['binaries'][name]['sha256']:
            parser.error('Build hash mismatch')
    with (artifacts / 'zephyr.elf').open('rb') as handle:
        symbols = {s.name: (s['st_value'], s['st_size']) for s in
                   ELFFile(handle).get_section_by_name('.symtab').iter_symbols()}
    out = artifacts / ('recording_' + time.strftime('%Y%m%dT%H%M%SZ', time.gmtime()))
    out.mkdir()
    metadata = dict(operations=operations, repeats=args.repeat, runs=[], restored=False,
        build_sha256=digest(artifacts / 'build.json'),
        evidence_class='paired_native_and_hardware_backed_recording_not_synthesis')
    snapshot = out / 'sources'
    snapshot.mkdir()
    for path in [Path(__file__).resolve(), DRIVER, POLICY, ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py',
                 ROOT / 'concolic/concolic/placement.py', ROOT / 'concolic/concolic/peripheral.py',
                 ROOT / 'concolic/concolic/capture_evidence.py']:
        name = str(path.relative_to(ROOT)).replace('/', '__')
        shutil.copy2(str(path), str(snapshot / name))
    metadata['sources'] = {p.name: digest(p) for p in snapshot.iterdir()}
    save(out / 'manifest.json', metadata)
    with open('/tmp/trustdrive-revision-board.lock', 'a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | (0 if args.wait_for_board else fcntl.LOCK_NB))
        try:
            backup = backup_flash(out)
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        metadata['original_flash_sha256'] = digest(backup)
        try:
            flashed = jlink(['h', 'loadbin %s 0x0' % (artifacts / 'zephyr.bin'),
                            'verifybin %s 0x0' % (artifacts / 'zephyr.bin')], out / 'flash.log')
            if 'Verify successful.' not in flashed:
                raise RuntimeError('Flash verification not confirmed')
            for repeat in range(args.repeat):
                for op in operations:
                    directory = out / ('repeat-%02d-op-%d' % (repeat + 1, op))
                    directory.mkdir()
                    reference = native(artifacts, symbols, op)
                    save(directory / 'native.json', reference)
                    run = record(artifacts, directory / 'recorder', op)
                    result = oracle(directory / 'recorder', reference, run, artifacts, op)
                    save(directory / 'result.json', result)
                    metadata['runs'].append(dict(directory=str(directory), passed=result['passed'], operation=op))
                    save(out / 'manifest.json', metadata)
                    print('Operation %d repeat %d: %s (%.2fs)' % (
                        op, repeat + 1, result['passed'], run['elapsed_s']), flush=True)
                    if not result['passed']:
                        raise RuntimeError('Recording oracle failed; see ' + str(directory))
        finally:
            try:
                restored = jlink(['h', 'loadbin %s 0x0' % backup, 'verifybin %s 0x0' % backup,
                                  'r', 'g'], out / 'restore.log')
                metadata['restored'] = 'Verify successful.' in restored
                if not metadata['restored']:
                    raise RuntimeError('Original flash restoration not verified')
            finally:
                save(out / 'manifest.json', metadata)
                print('Evidence: ' + str(out), flush=True)


if __name__ == '__main__':
    main()
