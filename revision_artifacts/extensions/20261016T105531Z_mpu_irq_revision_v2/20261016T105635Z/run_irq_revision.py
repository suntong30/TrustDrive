#!/usr/bin/env python3
"""Run the revision IRQ suite; preserve every result and restore application flash."""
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
from summarize_revision import describe, write_csv, write_json

NAMES = ['normal', 'privileged_spurious_irq', 'privileged_missing_irq', 'physical_short_rx',
         'physical_address_nack', 'physical_unexpected_stop', 'nonsecure_pending_attempt',
         'privileged_suppressed_abort', 'quarantine_rejection']
FIELDS = ['output_length', 'accepted_tokens', 'device_signals', 'timer_signals',
          'ignored_signals', 'ack_writes', 'tx_amount', 'rx_amount', 'error_source',
          'quarantined', 'stop_seen', 'mmio_writes', 'status_at_timeout', 'mode', 'unexpected_event']


def expected_cases(stress):
    if stress:
        return [0] * stress
    return [0] * 30 + [c for _ in range(3) for case in range(1, 7) for c in (case, 0)] + [0] * 6 + [7, 8]


def decode(raw, polling, stress=0):
    if len(raw) < 28 or (len(raw) - 28) % 92:
        raise ValueError('Invalid IRQ evidence size')
    magic, version, hz, planned, count, failures, done = struct.unpack_from('<7I', raw)
    cases = expected_cases(stress)
    completed = (magic == 0x54444952 and version == 2 and hz == 1000000 and
                 count == planned == len(cases) == (len(raw) - 28) // 92 and done == 0x434f4d50)
    rows = []
    for i in range(min(count, (len(raw) - 28) // 92)):
        case, elapsed, psa = struct.unpack_from('<IIi', raw, 28 + 92 * i)
        values = struct.unpack_from('<i15I16s', raw, 40 + 92 * i)
        result, output = values[0], values[-1]
        row = dict(zip(FIELDS, values[1:-1]))
        expected = -5 if case in (3, 4, 5) else -110 if case in (2, 7) and not polling else -19 if case == 8 and not polling else 0
        checks = dict(case_order=i < len(cases) and case == cases[i], psa=psa == 0,
                      result=result == expected, backend_mode=row['mode'] == int(polling), deadline=0 < elapsed < 30000)
        if expected == 0:
            checks.update(output_length=row['output_length'] == 14, tokens=row['accepted_tokens'] == 2,
                          counts=row['tx_amount'] == 1 and row['rx_amount'] == 14,
                          ack=row['ack_writes'] == 2, not_quarantined=row['quarantined'] == 0,
                          output_padding=output[14:] == b'\0\0', no_timer=row['timer_signals'] == 0)
            if not polling:
                checks['hardware_irq_delivery'] = row['device_signals'] == 2 + row['ignored_signals']
                checks['spurious_rejected'] = row['ignored_signals'] >= 1 if case == 1 else row['ignored_signals'] == 0
        else:
            checks['no_output'] = row['output_length'] == 0 and output == (bytes(16) if case == 8 else b'\xa5' * 16)
            if case == 3:
                checks.update(short_count=row['rx_amount'] == 3, partial_not_accepted=row['accepted_tokens'] == 1,
                              stop_seen=row['stop_seen'] == 1, not_quarantined=row['quarantined'] == 0)
            if case == 4:
                checks['real_anack'] = row['error_source'] == 2 and row['accepted_tokens'] == 0
            if case == 5:
                checks['unexpected_physical_stop_rejected'] = row['unexpected_event'] == 0x104 and row['accepted_tokens'] == 0
            if case in (2, 7):
                checks.update(missing_irq=row['device_signals'] == 0 and row['accepted_tokens'] == 0,
                              timer_delivered=row['timer_signals'] == 1, event_not_used_as_irq=row['status_at_timeout'] == 1,
                              timeout_bound=5000 <= elapsed < 25000,
                              abort_outcome=row['quarantined'] == (case == 7) and row['stop_seen'] == (case == 2))
            if case == 8:
                checks['no_mmio_after_quarantine'] = row['mmio_writes'] == 0 and row['quarantined'] == 1
        if polling:
            checks['polling_no_interrupts'] = row['device_signals'] == row['timer_signals'] == 0
        row.update(index=i, test_case=case, name=NAMES[case] if case < len(NAMES) else 'unknown',
                   elapsed_us=elapsed, psa_status=psa, result=result, output_hex=output.hex(),
                   passed=all(checks.values()), checks=checks)
        rows.append(row)
    return dict(completed=completed, reported_failures=failures, rows=rows,
                passed=completed and failures == 0 and all(row['passed'] for row in rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('build', type=Path)
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--polling', action='store_true')
    parser.add_argument('--stress', type=int, default=0)
    parser.add_argument('--capture-seconds', type=float, default=20)
    args = parser.parse_args()
    if not 1 <= args.repeat <= 5 or not 5 <= args.capture_seconds <= 60 or not 0 <= args.stress <= 2000:
        parser.error('Invalid run budget')
    build_dir = args.build.resolve()
    build = json.loads((build_dir / 'build.json').read_text())
    if build['build_status'] != 'passed': parser.error('Build must pass')
    for name in ('zephyr.elf', 'tfm_s.elf', 'tfm_merged.hex'):
        if digest(build_dir / name) != build['binaries'][name]['sha256']: parser.error('Image hash mismatch')
    for name, expected in build['sources'].items():
        if digest(build_dir / 'sources' / name) != expected: parser.error('Source hash mismatch: ' + name)
    image = build_dir / 'tfm_merged.hex'
    if any(lo < 0 or hi > 0x100000 for lo, hi in IntelHex(str(image)).segments()):
        parser.error('Image must touch application flash only')
    with (build_dir / 'zephyr.elf').open('rb') as handle:
        symbols = [s for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols() if s.name == 'td_irq_evidence']
    if len(symbols) != 1: parser.error('Unique evidence symbol required')
    address, size = symbols[0]['st_value'], symbols[0]['st_size']
    if size != 28 + len(expected_cases(args.stress)) * 92 or not 0x20000000 <= address < 0x20080000 - size:
        parser.error('Evidence layout mismatch')
    out = build_dir / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir()
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    metadata = dict(build_sha256=digest(build_dir / 'build.json'), image_sha256=digest(image),
        runner_sha256=digest(Path(__file__)), polling=args.polling, stress=args.stress, repeats=args.repeat,
        evidence_address=address, evidence_bytes=size, runs=[], restored=False,
        scope='New revision two-phase IRQ-token backend; privileged fault injection is not demonstrated REE capability.')
    def save(): write_json(out / 'manifest.json', metadata)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        backup = backup_flash(out)
        metadata['original_flash_sha256'] = digest(backup)
        ports = []
        try:
            ports = [serial.Serial('/dev/ttyACM%d' % i,115200,timeout=0) for i in range(2)]
            for repeat in range(args.repeat):
                directory = out / ('boot-%02d' % (repeat + 1)); directory.mkdir()
                received = [bytearray(),bytearray()]
                for port in ports: port.reset_input_buffer()
                with (directory / 'jlink.log').open('w') as log:
                    process = subprocess.Popen(['JLinkExe','-USB',PROBE_SERIAL,'-device','NRF5340_XXAA_APP',
                        '-if','SWD','-speed','4000','-autoconnect','1','-nogui','1'], stdin=subprocess.PIPE,
                        stdout=log,stderr=subprocess.STDOUT,universal_newlines=True)
                    try:
                        commands = ['h'] + (['loadfile ' + str(image)] if repeat == 0 else []) + ['r','g']
                        process.stdin.write('\n'.join(commands)+'\n'); process.stdin.flush()
                        start, ended = time.monotonic(), None
                        while time.monotonic() - start < args.capture_seconds:
                            for i,port in enumerate(ports): received[i].extend(port.read(16384))
                            if ended is None and any(b'TD_IRQ_END,' in data for data in received): ended=time.monotonic()
                            if ended is not None and time.monotonic() - ended > 1: break
                            if process.poll() is not None: raise RuntimeError('Probe exited during run')
                            time.sleep(.02)
                        process.stdin.write('h\nregs\nsavebin %s %#x %#x\nmem32 0xe000ed28 6\nmem32 0xe000ede4 2\nq\n' %
                                            (directory / 'measurements.bin',address,size))
                        process.stdin.flush(); process.communicate(timeout=10)
                    finally:
                        if process.poll() is None: process.kill(); process.communicate()
                for i,data in enumerate(received): (directory / ('ttyACM%d.log'%i)).write_bytes(data)
                decoded = decode((directory / 'measurements.bin').read_bytes(),args.polling,args.stress)
                metadata['runs'].append(dict(directory=str(directory), ram_sha256=digest(directory/'measurements.bin'),
                                            uart_end_observed=ended is not None,decoded=decoded)); save()
                bad=[(r['index'],r['name'],[k for k,v in r['checks'].items() if not v]) for r in decoded['rows'] if not r['passed']]
                print('Boot %d: completed=%s passed=%s failures=%s' % (repeat+1,decoded['completed'],decoded['passed'],bad[:8]),flush=True)
                if not decoded['completed']: break
        finally:
            for port in ports: port.close()
            restored=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            metadata['restored']='Verify successful.' in restored;save()
            if not metadata['restored']: raise RuntimeError('Restore verification failed')
    rows=[dict(row,boot=i) for i,r in enumerate(metadata['runs'],1) for row in r['decoded']['rows']]
    normal=[r for r in rows if r['index'] < (args.stress or 30)]
    means=[sum(r['elapsed_us'] for r in normal if r['boot']==i)/(args.stress or 30)
           for i in range(1,len(metadata['runs'])+1)]
    summary=dict(all_passed=metadata['restored'] and len(metadata['runs'])==args.repeat and all(r['decoded']['passed'] for r in metadata['runs']),
        calls=len(rows), passed=sum(r['passed'] for r in rows), repeats=len(metadata['runs']),restored=metadata['restored'],
        initial_normal_call_us=describe([r['elapsed_us'] for r in normal],False),boot_mean_us=describe(means),
        manifest_sha256=digest(out/'manifest.json'),limitation=metadata['scope'])
    write_csv(out/'calls.csv',[{k:v for k,v in r.items() if k!='checks'} for r in rows])
    write_json(out/'summary.json',summary)
    print('Evidence: '+str(out),flush=True);print(json.dumps(summary,indent=2),flush=True)
    return int(not summary['all_passed'])


if __name__ == '__main__':
    raise SystemExit(main())
