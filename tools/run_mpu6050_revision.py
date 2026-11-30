#!/usr/bin/env python3
"""Bounded MPU6050 recorder smoke captures, with fresh flash backup/restore."""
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

from check_mpu6050_connection import PROJECT, BIN_HASH, ELF_HASH
from run_tfm_probe import ROOT, PROBE_SERIAL, backup_flash, digest, jlink


def save(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def check_capture(directory):
    manifest = json.loads((directory / 'capture_manifest.json').read_text())
    records = [json.loads(line) for line in (directory / 'trustdrive_trace.jsonl').read_text().splitlines()
               if line.strip()]
    failures = [r for r in records if r.get('kind') in
                ('recording_failure', 'read_default_zero', 'control_validation_hardware_fallback_failed')]
    buffers = [r for r in records if r.get('kind') == 'buffer_readback'
               and r.get('raw_len') == 14 and len(r.get('raw_value', '')) == 28]
    ends = [r for r in manifest.get('boundaries', []) if r.get('name') == 'recorder_end']
    identity = (manifest.get('binary_sha256') == BIN_HASH and manifest.get('elf_sha256') == ELF_HASH
                and manifest.get('hardware_image_verified') is True
                and all(((manifest.get(key, 0) >> 4) & 0xfff) == 0xd21
                        for key in ('hardware_cpuid', 'qemu_cpuid')))
    result = {'recording_complete': manifest.get('recording_complete', False),
              'evidence_class': manifest.get('evidence_class', 'hardware_backed_recording'),
              'identity_verified': identity, 'sensor_buffer_readbacks': len(buffers),
              'recording_failures': len(failures),
              'return_value': ends[-1]['r0'] if ends else None,
              'trace_sha256': digest(directory / 'trustdrive_trace.jsonl'),
              'synthesis_status': 'not_tested', 'control_flow_coverage': 'not_yet_measured',
              'raw_sensor_buffers': [r['raw_value'] for r in buffers]}
    result['normal_recording_observed'] = bool(not manifest.get('software_fault') and identity and result['recording_complete']
                                               and not failures and buffers and result['return_value'] == 0)
    save(directory / 'smoke_result.json', result)
    return result


def run_capture(directory, extra_env=None):
    env = {key: value for key, value in os.environ.items()
           if not key.startswith(('TRUSTDRIVE_', 'LAELAPS_'))}
    env.update(TRUSTDRIVE_OUT_DIR=str(directory), TRUSTDRIVE_EDGE_TRACE='1',
               TRUSTDRIVE_TRACE_FILE=str(directory / 'trustdrive_trace.jsonl'),
               TRUSTDRIVE_POLICY_PY=str(PROJECT / 'placement_policy.py'),
               TRUSTDRIVE_CAPTURE_MODE='polling', TRUSTDRIVE_POLLING_IRQ_BRIDGE='1',
               TRUSTDRIVE_ENTRY_WAIT_S='45', TRUSTDRIVE_QEMU_WAIT_S='35',
               TRUSTDRIVE_WAIT_HEARTBEAT_S='5', LAELAPS_PLACEMENT_MODE='trustdrive',
               LAELAPS_JLINK_RESET='1', LAELAPS_JLINK_SERIAL=PROBE_SERIAL,
               LAELAPS_GDB_PORT='1246', LAELAPS_QMP_PORT='33460')
    if extra_env:
        env.update(extra_env)
    start = time.monotonic()
    # Avatar recreates the output directory; keep the process log outside it.
    with (directory.parent / (directory.name + '_console.log')).open('w') as console:
        child = subprocess.Popen([sys.executable, './driver.py'], cwd=str(PROJECT), env=env,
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
    row = {'exit_code': code, 'host_elapsed_s': time.monotonic() - start, 'directory': str(directory)}
    if code == 0:
        row.update(check_capture(directory))
    else:
        row['normal_recording_observed'] = False
    return row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat', type=int, default=1)
    args = parser.parse_args()
    if not 1 <= args.repeat <= 3:
        parser.error('Smoke capture repetitions must be between 1 and 3')
    if digest(PROJECT / 'zephyr.bin') != BIN_HASH or digest(PROJECT / 'zephyr.elf') != ELF_HASH:
        parser.error('MPU6050 firmware changed; validate its hardware configuration first')
    out = ROOT / 'revision_artifacts/mpu6050_recording' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True, exist_ok=False)
    metadata = {'planned_captures': args.repeat, 'runs': [], 'restored': False,
                'elf_sha256': ELF_HASH, 'binary_sha256': BIN_HASH, 'probe_serial': PROBE_SERIAL,
                'method': 'Snapshot-seeded recorder with original TWIM ISR bridge; not native race or synthesis coverage.'}
    source_dir = out / 'sources'
    source_dir.mkdir()
    for source in [Path(__file__), PROJECT / 'driver.py', PROJECT / 'placement_policy.py',
                   ROOT / 'tools/run_tfm_probe.py', ROOT / 'tools/check_mpu6050_connection.py',
                   ROOT / 'concolic/concolic/capture_evidence.py', ROOT / 'concolic/concolic/peripheral.py',
                   ROOT / 'concolic/concolic/placement.py', ROOT / 'qemu-3.0.0/hw/arm/flex.c',
                   ROOT / 'avatar2/avatar2/targets/qemu_target.py']:
        shutil.copy2(source, source_dir / source.name)
    metadata['source_sha256'] = {path.name: digest(path) for path in source_dir.iterdir()}
    save(out / 'manifest.json', metadata)
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            backup = backup_flash(out)
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        metadata['original_flash_sha256'] = digest(backup)
        try:
            result = jlink(['h', 'loadbin %s 0x0' % (PROJECT / 'zephyr.bin'),
                            'verifybin %s 0x0' % (PROJECT / 'zephyr.bin')], out / 'flash.log')
            if 'Verify successful.' not in result:
                raise RuntimeError('MPU6050 flash verification was not confirmed')
            for repeat in range(args.repeat):
                directory = out / ('capture-%02d' % (repeat + 1))
                directory.mkdir()
                row = run_capture(directory)
                metadata['runs'].append(row)
                save(out / 'manifest.json', metadata)
                print(json.dumps(row, sort_keys=True), flush=True)
                if not row['normal_recording_observed']:
                    break
        finally:
            try:
                result = jlink(['h', 'loadbin %s 0x0' % backup,
                                'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
                metadata['restored'] = 'Verify successful.' in result
                if not metadata['restored']:
                    raise RuntimeError('Original flash restoration was not verified')
            finally:
                save(out / 'manifest.json', metadata)
    print('Evidence: ' + str(out), flush=True)
    return 0 if len(metadata['runs']) == args.repeat and all(
        row['normal_recording_observed'] for row in metadata['runs']) else 1


if __name__ == '__main__':
    raise SystemExit(main())
