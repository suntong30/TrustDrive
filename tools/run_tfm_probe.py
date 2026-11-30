#!/usr/bin/env python3
"""Flash the revision-only TF-M probe, collect both UARTs, and restore flash."""
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import struct
import sys
import time
from pointer_probe_evidence import decode as decode_pointers, SIZE as POINTER_SIZE

import serial
from elftools.elf.elffile import ELFFile
from intelhex import IntelHex

ROOT = Path(__file__).resolve().parents[1]
ARTIFACTS = ROOT / 'revision_artifacts/tfm_probe'
PROBE_SERIAL = os.environ.get('TRUSTDRIVE_JLINK_SERIAL', os.environ.get('LAELAPS_JLINK_SERIAL', '1050037842'))


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def jlink(commands, logfile):
    result = subprocess.run(['JLinkExe', '-USB', PROBE_SERIAL,
                             '-device', 'NRF5340_XXAA_APP', '-if', 'SWD',
                             '-speed', '4000', '-autoconnect', '1', '-nogui', '1'],
                            input='\n'.join(commands + ['q']) + '\n',
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                            universal_newlines=True, timeout=90)
    logfile.write_text(result.stdout)
    if result.returncode or any(word in result.stdout for word in
                                ['Cannot connect', 'Failed', 'ERROR', 'Error while', 'does not match']):
        raise RuntimeError('J-Link command failed; see ' + str(logfile))
    return result.stdout


def backup_flash(directory):
    backup = directory / 'original_flash.bin'
    result = jlink(['h', 'savebin %s 0x0 0x100000' % backup,
                    'verifybin %s 0x0' % backup], directory / 'backup.log')
    if (not backup.is_file() or backup.stat().st_size != 0x100000
            or 'Verify successful.' not in result):
        raise RuntimeError('Fresh application flash backup was not verified')
    return backup


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--capture-seconds', type=float, default=45)
    parser.add_argument('--artifacts', type=Path, default=ARTIFACTS)
    parser.add_argument('--mpu-sample', action='store_true')
    parser.add_argument('--pointer-probe', action='store_true')
    parser.add_argument('--preflight-only', action='store_true',
                        help='Validate images, symbols, provenance and layout without opening the probe')
    parser.add_argument('--sources', type=Path, default=ROOT / 'revision_runtime',
                        help='Exact runtime source snapshot used for these binaries')
    args = parser.parse_args()
    if args.repeat < 1:
        parser.error('--repeat must be positive')
    if args.capture_seconds < 10:
        parser.error('--capture-seconds must be at least 10')
    artifacts = args.artifacts.resolve()
    image = artifacts / 'tfm_merged.hex'
    layout = IntelHex(str(image)).segments()
    if not layout or any(lo < 0 or hi > 0x100000 for lo, hi in layout):
        parser.error('Refusing image outside application flash; UICR/OTP writes prohibited')
    out = artifacts / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True, exist_ok=False)
    backup = out / 'original_flash.bin'
    metadata = {'image_sha256': digest(image), 'original_flash_sha256': None,
                'original_flash_backup': str(backup),
                'image_segments': layout, 'test_only': True, 'restored': False,
                'probe_serial': PROBE_SERIAL,
                'tfm_commit': 'a11cd27905aecc4416cfc85552bfc3b997375056',
                'tfm_source_dirty': True, 'isolation_level': 1,
                'bl2': False, 'dummy_provisioning': False, 'runs': []}
    metadata['profile'] = 'revision_IPC_only_no_crypto_or_storage'
    metadata['payload_register'] = 0x3b if args.mpu_sample else 0x75
    metadata['payload_length'] = 14 if args.mpu_sample else 1
    with (artifacts / 'tfm_s.elf').open('rb') as handle:
        symbols = list(ELFFile(handle).get_section_by_name('.symtab').iter_symbols())
        faults = [s for s in symbols if s.name == 'exception_info']
        if len(faults) != 1:
            parser.error('Exactly one TF-M exception_info symbol is required')
        fault_address = faults[0]['st_value']
        fault_size = faults[0]['st_size']
        generated_wrapper = any(s.name == 'td_generated_mpu_sample' for s in symbols)
    metadata['fault_info_address'] = fault_address
    metadata['fault_info_bytes'] = fault_size
    with (artifacts / 'zephyr.elf').open('rb') as handle:
        symbols = list(ELFFile(handle).get_section_by_name('.symtab').iter_symbols())
        buffers = [s for s in symbols if s.name == 'td_probe_evidence']
        if len(buffers) != 1:
            parser.error('Exactly one td_probe_evidence symbol is required')
        evidence_address, evidence_size = buffers[0]['st_value'], buffers[0]['st_size']
        payload_buffers = [s for s in symbols if s.name == 'td_sample_payloads']
        pointer_buffers = [s for s in symbols if s.name == 'td_pointer_evidence']
        if bool(pointer_buffers) != args.pointer_probe:
            parser.error('Pointer mode must match the firmware evidence symbol')
        if args.pointer_probe:
            if len(pointer_buffers) != 1 or pointer_buffers[0]['st_size'] != POINTER_SIZE:
                parser.error('Unexpected pointer evidence buffer layout')
            pointer_address = pointer_buffers[0]['st_value']
            if not 0x20040000 <= pointer_address <= 0x20080000 - POINTER_SIZE:
                parser.error('Pointer evidence is outside NS SRAM')
            metadata['pointer_ram_address'] = pointer_address
            metadata['pointer_ram_bytes'] = POINTER_SIZE
        if bool(payload_buffers) != args.mpu_sample:
            parser.error('Sample mode must match the firmware payload symbol')
        if args.mpu_sample:
            if len(payload_buffers) != 1 or payload_buffers[0]['st_size'] != 109 * 16:
                parser.error('Unexpected sample payload buffer')
            payload_address = payload_buffers[0]['st_value']
            if not 0x20040000 <= payload_address <= 0x20080000 - 109 * 16:
                parser.error('Sample payload buffer is outside NS SRAM')
            metadata['payload_ram_address'] = payload_address
    if evidence_size != 6260 or not 0x20040000 <= evidence_address < 0x20080000 - evidence_size:
        parser.error('Unexpected non-secure evidence buffer layout')
    metadata['ram_evidence_address'] = evidence_address
    metadata['ram_evidence_bytes'] = evidence_size
    metadata['timer_hz'] = 1000000
    sources = args.sources.resolve()
    if generated_wrapper:
        generated = artifacts / 'generated'
        if not generated.is_dir():
            generated = artifacts / 'sources/generated'
        provenance = json.loads((generated / 'generation.json').read_text())
        for name in ('generated_mpu.c', 'generated_mpu.h'):
            if digest(generated / name) != provenance['outputs'][name]:
                parser.error('Generated source hash mismatch: ' + name)
        if (digest(sources / 'bounded_i2c.c') != provenance['runtime_sha256']
                or digest(sources / 'bounded_i2c.h') != provenance['runtime_header_sha256']):
            parser.error('Generated artifact does not match the supplied runtime source snapshot')
        if not args.mpu_sample:
            parser.error('Generated MPU wrapper requires sample mode')
        build = json.loads((artifacts / 'build.json').read_text())
        if build.get('build_status') != 'passed':
            parser.error('Generated artifact requires a successful build record')
        for name in ('tfm_merged.hex', 'tfm_s.elf', 'zephyr.elf'):
            if digest(artifacts / name) != build['binaries'][name]['sha256']:
                parser.error('Binary does not match the build record: ' + name)
        metadata['generated_wrapper'] = provenance
        metadata['build_record_sha256'] = digest(artifacts / 'build.json')
        shutil.copytree(str(generated), str(out / 'generated'))
        shutil.copy2(artifacts / 'build.json', out / 'build.json')
    metadata['sources'] = {str(path.relative_to(sources)): digest(path)
                           for path in sources.rglob('*') if path.is_file()}
    for filename in ('tfm_merged.hex', 'tfm_s.elf', 'zephyr.elf'):
        shutil.copy2(artifacts / filename, out / filename)
    shutil.copytree(str(sources), str(out / 'sources'))
    def save():
        (out / 'manifest.json').write_text(json.dumps(metadata, indent=2, sort_keys=True) + '\n')
    save()
    if args.preflight_only:
        metadata['evidence_class'] = 'offline_preflight_only_no_hardware_access'
        metadata['preflight_passed'] = True
        save()
        print('Offline preflight only: ' + str(out), flush=True)
        return 0
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            backup = backup_flash(out)
            metadata['original_flash_sha256'] = digest(backup)
            save()
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        ports = []
        try:
            for i in range(2):
                ports.append(serial.Serial('/dev/ttyACM%d' % i, 115200, timeout=0))
            for repeat in range(args.repeat):
                directory = out / ('boot-%02d' % (repeat + 1))
                directory.mkdir()
                for port in ports:
                    port.reset_input_buffer()
                commands = ['h']
                if repeat == 0:
                    commands.append('loadfile ' + str(image))
                commands.extend(['r', 'g'])
                # Reconnecting the probe can reset the core; collect diagnostics in-session.
                with (directory / 'jlink.log').open('w') as debug_log:
                    probe = subprocess.Popen(
                        ['JLinkExe', '-USB', PROBE_SERIAL,
                         '-device', 'NRF5340_XXAA_APP', '-if', 'SWD',
                         '-speed', '4000', '-autoconnect', '1', '-nogui', '1'],
                        stdin=subprocess.PIPE, stdout=debug_log, stderr=subprocess.STDOUT,
                        universal_newlines=True)
                    begin = time.monotonic()
                    received = [bytearray(), bytearray()]
                    ended_at = None
                    try:
                        probe.stdin.write('\n'.join(commands) + '\n')
                        probe.stdin.flush()
                        while time.monotonic() - begin < args.capture_seconds:
                            for i, port in enumerate(ports):
                                received[i].extend(port.read(16384))
                            if any(b'TD_END,' in data for data in received) and ended_at is None:
                                ended_at = time.monotonic()
                            if ended_at is not None and time.monotonic() - ended_at > 3:
                                break
                            if probe.poll() is not None:
                                raise RuntimeError('Probe exited during capture')
                            time.sleep(0.02)
                        diagnostics = [
                            'h', 'regs', 'mem32 0xe000ed28 4', 'mem32 0xe000ede4 2',
                            'mem32 0x50003100 3', 'mem32 0x50003824 1',
                            'mem32 0x500034c0 8', 'mem32 0x50003908 1',
                            'mem32 0xe0002000 10', 'mem32 0xe0001000 16',
                            'mem32 %#x %#x' % (fault_address, (fault_size + 3) // 4),
                            'savebin %s %#x %#x' % (directory / 'measurements.bin', evidence_address, evidence_size)]
                        if args.mpu_sample:
                            diagnostics.append('savebin %s %#x %#x' % (
                                directory / 'payloads.bin', payload_address, 109 * 16))
                        if args.pointer_probe:
                            diagnostics.append('savebin %s %#x %#x' % (
                                directory / 'pointers.bin', pointer_address, POINTER_SIZE))
                        probe.stdin.write('\n'.join(diagnostics + ['q']) + '\n')
                        probe.stdin.flush()
                        probe.communicate(timeout=10)
                    finally:
                        if probe.poll() is None:
                            probe.kill()
                            probe.communicate()
                for i, data in enumerate(received):
                    (directory / ('ttyACM%d.log' % i)).write_bytes(data)
                raw = (directory / 'measurements.bin').read_bytes()
                header = struct.unpack('<7I', raw[:28]) if len(raw) == evidence_size else (0,) * 7
                complete = header[:5] == (0x54445256, 1, 1000000, 109, 8) and header[6] == 0x434f4d50
                record = {'directory': str(directory), 'suite_completed': complete,
                          'uart_end_observed': ended_at is not None,
                          'request_assertions_passed': complete and header[5] == 0,
                          'ram_sha256': digest(directory / 'measurements.bin'),
                          'host_capture_s': time.monotonic() - begin}
                if args.mpu_sample:
                    record['payloads_sha256'] = digest(directory / 'payloads.bin')
                if args.pointer_probe:
                    record['pointers_sha256'] = digest(directory / 'pointers.bin')
                    try:
                        pointer_result = decode_pointers((directory / 'pointers.bin').read_bytes())
                    except ValueError as error:
                        pointer_result = dict(suite_completed=False, assertions_passed=False, error=str(error))
                    record['pointer_probe'] = pointer_result
                    record['request_assertions_passed'] &= pointer_result['assertions_passed']
                metadata['runs'].append(record)
                save()
                print(json.dumps(record), flush=True)
                if not complete:
                    break
        finally:
            for port in ports:
                port.close()
            try:
                result = jlink(['h', 'loadbin %s 0x0' % backup,
                                'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
                metadata['restored'] = 'Verify successful.' in result
                if not metadata['restored']:
                    raise RuntimeError('Restore verification was not confirmed')
            finally:
                save()
    print('Evidence: ' + str(out), flush=True)
    passed = len(metadata['runs']) == args.repeat and all(
        r['suite_completed'] and r['request_assertions_passed'] for r in metadata['runs'])
    return 0 if passed else 1


if __name__ == '__main__':
    sys.exit(main())
