#!/usr/bin/env python3
"""Run native/secure extension measurement images with verified flash restoration."""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import struct
import subprocess
import time

import serial
from elftools.elf.elffile import ELFFile
from run_tfm_probe import IntelHex, PROBE_SERIAL, backup_flash, digest, jlink
from summarize_revision import describe, write_csv

LENGTHS = {0: 14, 1: 1, 2: 2, 3: 6, 4: 6, 5: 2, 6: 4}


def decode(raw, operations, repetitions=30):
    if len(raw) < 28 or (len(raw) - 28) % 32:
        raise ValueError('Wrong evidence buffer size')
    magic, version, hz, planned, count, failures, complete = struct.unpack('<7I', raw[:28])
    expected = len(operations) * repetitions
    done = (magic == 0x54444558 and version == 1 and hz == 1000000 and planned == count == expected
            and complete == 0x434f4d50 and count <= (len(raw) - 28) // 32)
    rows = []
    for i in range(min(count, (len(raw) - 28) // 32)):
        op, result, elapsed, length, output = struct.unpack_from('<IiII16s', raw, 28 + i * 32)
        passed = (op == operations[i % len(operations)] and result == 0 and length == LENGTHS.get(op)
                  and output[length:] == bytes(16 - length)) if 0 <= length <= 16 else False
        if op == 1:
            passed &= output[0] == 0x68
        if op == 5:
            passed &= 0 <= struct.unpack('<h', output[:2])[0] <= 4095
        if op == 6:
            passed &= output[1:4] == bytes.fromhex('c22817')
        rows.append(dict(index=i, operation=op, result=result, elapsed_us=elapsed,
                         length=length, output_hex=output.hex(), passed=bool(passed)))
    return dict(completed=done, reported_failures=failures, rows=rows,
                passed=bool(done and failures == 0 and all(r['passed'] for r in rows)))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('artifacts', type=Path)
    parser.add_argument('--image', default='zephyr.hex')
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--operations', default='0,1,2,3,4,5,6')
    parser.add_argument('--capture-seconds', type=float, default=25)
    args = parser.parse_args()
    operations = [int(v) for v in args.operations.split(',')]
    if not operations or len(set(operations)) != len(operations) or any(v not in LENGTHS for v in operations):
        parser.error('Invalid operation set')
    if not 1 <= args.repeat <= 5 or not 5 <= args.capture_seconds <= 60:
        parser.error('Invalid run budget')
    artifacts = args.artifacts.resolve()
    build = json.loads((artifacts / 'build.json').read_text())
    if build['build_status'] != 'passed':
        parser.error('Successful build record required')
    image = artifacts / args.image
    for name in (args.image, 'zephyr.elf') + (('tfm_s.elf',) if args.image == 'tfm_merged.hex' else ()):
        if digest(artifacts / name) != build['binaries'][name]['sha256']:
            parser.error('Build/image provenance mismatch')
    generation = None
    if args.image == 'tfm_merged.hex':
        generated = artifacts / 'sources/generated'
        generation = json.loads((generated / 'generation.json').read_text())
        if generation['operations'] != operations:
            parser.error('Measurement operations differ from generated artifact')
        for name, expected in generation['outputs'].items():
            if digest(generated / name) != expected:
                parser.error('Generated source hash mismatch')
        for name, expected in generation['manual_shared_runtime'].items():
            if digest(artifacts / 'sources' / name) != expected['sha256']:
                parser.error('Generated artifact/shared runtime mismatch')
    layout = IntelHex(str(image)).segments()
    if not layout or any(lo < 0 or hi > 0x100000 for lo, hi in layout):
        parser.error('Image writes outside application flash')
    with (artifacts / 'zephyr.elf').open('rb') as handle:
        symbols = [s for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols()
                   if s.name == 'td_extension_evidence']
        if len(symbols) != 1:
            parser.error('Unique evidence symbol required')
        address, size = symbols[0]['st_value'], symbols[0]['st_size']
    if not (28 < size < 100000 and 0x20000000 <= address <= 0x20080000 - size):
        parser.error('Invalid evidence location')
    out = artifacts / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir()
    metadata = dict(image_sha256=digest(image), build_sha256=digest(artifacts / 'build.json'),
                    runner_sha256=digest(Path(__file__)), operations=operations, repeats=args.repeat,
                    evidence_address=address, evidence_bytes=size, restored=False, runs=[])
    if generation:
        metadata['generation_sha256'] = digest(artifacts / 'sources/generated/generation.json')
        metadata['backend'] = generation['backend']

    def save():
        (out / 'manifest.json').write_text(json.dumps(metadata, indent=2, sort_keys=True) + '\n')

    save()
    with open('/tmp/trustdrive-revision-board.lock', 'a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            backup = backup_flash(out)
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        metadata['original_flash_sha256'] = digest(backup)
        save()
        ports = []
        try:
            for i in range(2):
                ports.append(serial.Serial('/dev/ttyACM%d' % i, 115200, timeout=0))
            for repeat in range(args.repeat):
                directory = out / ('boot-%02d' % (repeat + 1))
                directory.mkdir()
                received = [bytearray(), bytearray()]
                for port in ports:
                    port.reset_input_buffer()
                with (directory / 'jlink.log').open('w') as log:
                    process = subprocess.Popen(['JLinkExe', '-USB', PROBE_SERIAL,
                        '-device', 'NRF5340_XXAA_APP', '-if', 'SWD', '-speed', '4000',
                        '-autoconnect', '1', '-nogui', '1'], stdin=subprocess.PIPE,
                        stdout=log, stderr=subprocess.STDOUT, universal_newlines=True)
                    try:
                        commands = ['h'] + (['loadfile ' + str(image)] if repeat == 0 else []) + ['r', 'g']
                        process.stdin.write('\n'.join(commands) + '\n')
                        process.stdin.flush()
                        start, ended = time.monotonic(), None
                        while time.monotonic() - start < args.capture_seconds:
                            for i, port in enumerate(ports):
                                received[i].extend(port.read(16384))
                            if ended is None and any(b'TD_EXT_END,' in data for data in received):
                                ended = time.monotonic()
                            if ended is not None and time.monotonic() - ended > 1:
                                break
                            if process.poll() is not None:
                                raise RuntimeError('Probe exited during capture')
                            time.sleep(0.02)
                        commands = ['h', 'regs', 'savebin %s %#x %#x' % (
                            directory / 'measurements.bin', address, size), 'q']
                        process.stdin.write('\n'.join(commands) + '\n')
                        process.stdin.flush()
                        process.communicate(timeout=10)
                    finally:
                        if process.poll() is None:
                            process.kill()
                            process.communicate()
                for i, data in enumerate(received):
                    (directory / ('ttyACM%d.log' % i)).write_bytes(data)
                decoded = decode((directory / 'measurements.bin').read_bytes(), operations)
                row = dict(directory=str(directory), ram_sha256=digest(directory / 'measurements.bin'),
                           uart_end_observed=ended is not None, decoded=decoded)
                metadata['runs'].append(row)
                save()
                print('Boot %d: completed=%s passed=%s failures=%d' % (
                    repeat + 1, decoded['completed'], decoded['passed'], decoded['reported_failures']), flush=True)
                if not decoded['completed']:
                    break
        finally:
            for port in ports:
                port.close()
            try:
                restored = jlink(['h', 'loadbin %s 0x0' % backup, 'verifybin %s 0x0' % backup,
                                  'r', 'g'], out / 'restore.log')
                metadata['restored'] = 'Verify successful.' in restored
                if not metadata['restored']:
                    raise RuntimeError('Flash restoration verification failed')
            finally:
                save()
    rows, timings = [], {}
    for boot, run in enumerate(metadata['runs'], 1):
        for row in run['decoded']['rows']:
            rows.append(dict(row, boot=boot))
    for op in operations:
        selected = [r for r in rows if r['operation'] == op]
        valid = [r for r in selected if r['passed']]
        means = [sum(r['elapsed_us'] for r in valid if r['boot'] == boot) /
                 len([r for r in valid if r['boot'] == boot])
                 for boot in range(1, len(metadata['runs']) + 1)
                 if any(r['boot'] == boot for r in valid)]
        timings[str(op)] = dict(attempts=len(selected), passed=len(valid),
            descriptive_us=describe([r['elapsed_us'] for r in valid], False), boot_means_us=describe(means))
    result = dict(restored=metadata['restored'], timings=timings,
        all_passed=bool(metadata['restored'] and len(metadata['runs']) == args.repeat
                        and all(r['decoded']['passed'] for r in metadata['runs'])),
        manifest_sha256=digest(out / 'manifest.json'),
        limitation=('Deployed restricted capture-derived polling wrappers. No IRQ-preservation, whole-driver completeness or analog-accuracy claim.'
                    if generation else 'Native RTOS API/output and timing baseline; not synthesis or analog calibration evidence.'))
    write_csv(out / 'calls.csv', rows)
    (out / 'summary.json').write_text(json.dumps(result, indent=2, sort_keys=True) + '\n')
    print('Evidence: ' + str(out), flush=True)
    print(json.dumps(result, indent=2), flush=True)
    return int(not result['all_passed'])


if __name__ == '__main__':
    raise SystemExit(main())
