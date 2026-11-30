#!/usr/bin/env python3
"""Measure an unchanged RTOS PWM driver using actual pad transitions.

This runner never treats programmed PWM registers as waveform measurements.
Debug access happens before/after each unhalted campaign; raw timer-stamped
pad transitions are decoded independently of firmware's pass counter.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import struct
import time

import pylink
import serial
from elftools.elf.elffile import ELFFile
from run_tfm_probe import ROOT, PROBE_SERIAL, backup_flash, digest, jlink
from summarize_revision import describe, write_csv, write_json

HEADER = 32
ROW = 136
COUNT = 210
SIZE = HEADER + ROW * COUNT


def decode(raw):
    if len(raw) != SIZE:
        raise ValueError('Unexpected PWM evidence length')
    magic, version, hz, planned, count, failures, completed, setup = struct.unpack_from('<8I', raw)
    valid = (magic == 0x54445057 and version == 1 and hz == 16000000 and
             planned == count == COUNT and completed == 0x434f4d50 and setup == 0)
    rows = []
    for index in range(min(count, COUNT)):
        values = struct.unpack_from('<34I', raw, HEADER + ROW * index)
        op, repeat, unsigned_result, ticks, initial, n, elapsed, before, after, end = values[:10]
        rc = unsigned_result - (1 << 32) if unsigned_result & (1 << 31) else unsigned_result
        edges = list(values[10:10+min(n,24)])
        trace_valid = (initial in (0,1) and n <= 24 and elapsed >= 128000 and
                       all(0 < e <= elapsed for e in edges) and
                       all(a < b for a,b in zip(edges,edges[1:])))
        # Ignore a fixed, predeclared first 2 ms for asynchronous update/stop.
        lo, hi = 32000, 128000
        level = initial
        start = 0
        high_ticks = 0
        rises = []
        for edge in edges + [hi]:
            if level:
                high_ticks += max(0,min(edge,hi)-max(start,lo))
            if edge != hi and level == 0 and lo <= edge <= hi:
                rises.append(edge)
            level ^= 1
            start = edge
        periods = [(b-a)/16.0 for a,b in zip(rises,rises[1:])]
        high_fraction = high_ticks / float(hi-lo)
        target = [0.0,.25,.5,.75,1.0,1.0,1.0][op] if op < 7 else None
        wave_valid = bool(trace_valid and target is not None and abs(high_fraction-target) <= .01)
        if op in (1,2,3):
            wave_valid &= len(periods) >= 3 and all(abs(p-1000.0) <= 8.0 for p in periods)
        else:
            wave_valid &= not any(lo <= edge <= hi for edge in edges)
        passed = bool(valid and op == index % 7 and repeat == index // 7 and
                      rc == (0 if op < 5 else -22) and wave_valid)
        rows.append(dict(index=index, operation=op, round=repeat, result=rc,
            api_ticks=ticks, api_us=ticks/16.0, initial_level=initial,
            edge_count=n, edge_ticks=edges, observed_ticks=elapsed,
            high_fraction=high_fraction, expected_high_fraction=target,
            periods_us=periods, stopped_before=before, stopped_after=after,
            sequence_end=end, waveform_valid=wave_valid, passed=passed))
    return dict(completed=valid, reported_failures=failures, rows=rows,
                passed=bool(valid and failures==0 and all(r['passed'] for r in rows)))


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('build', type=Path)
    p.add_argument('--repeat', type=int, default=3)
    args=p.parse_args()
    if not 1 <= args.repeat <= 5:p.error('repeat must be 1..5')
    build=args.build.resolve(); meta=json.loads((build/'build.json').read_text())
    if meta['build_status']!='passed':p.error('Build not successful')
    for name in ('zephyr.elf','zephyr.bin'):
        if digest(build/name)!=meta['binaries'][name]['sha256']:p.error('Build hash mismatch')
    if not 0<len((build/'zephyr.bin').read_bytes())<=0x100000:p.error('Image outside app flash')
    with (build/'zephyr.elf').open('rb') as f:
        symbols={s.name:(s['st_value'],s['st_size']) for s in ELFFile(f).get_section_by_name('.symtab').iter_symbols()}
    address,size=symbols['td_pwm_evidence']
    if size!=SIZE or not 0x20000000<=address<=0x20080000-size:p.error('Unexpected evidence symbol')
    out=build/('pwm_'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()));out.mkdir()
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    result=dict(build=str(build.relative_to(ROOT)),build_sha256=digest(build/'build.json'),
        elf_sha256=digest(build/'zephyr.elf'),runner_sha256=digest(Path(__file__)),
        evidence_address=hex(address),evidence_bytes=size,repeats=args.repeat,runs=[],restored=False,
        scope='Native RTOS PWM output update on P0.28, pad-input digital observation; no DAC voltage-accuracy or secure-synthesis claim.')
    def save():write_json(out/'manifest.json',result)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        print('Waiting for exclusive board access',flush=True)
        fcntl.flock(lock,fcntl.LOCK_EX)
        backup=backup_flash(out);result['original_flash_sha256']=digest(backup);save()
        try:
            log=jlink(['h','loadbin %s 0x0'%(build/'zephyr.bin'),'verifybin %s 0x0'%(build/'zephyr.bin')],out/'flash.log')
            if 'Verify successful.' not in log:raise RuntimeError('Test flash not verified')
            for boot in range(1,args.repeat+1):
                directory=out/('boot-%02d'%boot);directory.mkdir()
                probe=pylink.JLink();ports=[];received=[bytearray(),bytearray()]
                try:
                    ports=[serial.Serial('/dev/ttyACM%d'%i,115200,timeout=0) for i in range(2)]
                    for port in ports:port.reset_input_buffer()
                    probe.open(serial_no=int(PROBE_SERIAL));probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                    probe.connect('NRF5340_XXAA_APP',speed=4000);probe.exec_command('SetEnableMemCache = 0')
                    probe.reset(halt=True);probe.breakpoint_clear_all()
                    probe.memory_write32(address,[0]*(size//4))
                    if any(probe.memory_read32(address,size//4)):raise RuntimeError('Evidence not cleared')
                    probe.restart();deadline=time.monotonic()+20;ended=False
                    while time.monotonic()<deadline:
                        for i,port in enumerate(ports):received[i].extend(port.read(16384))
                        if any(b'TD_PWM_END,' in data for data in received):ended=True;break
                        time.sleep(.02)
                    probe.halt()
                    raw=bytes(probe.memory_read8(address,size));(directory/'measurements.bin').write_bytes(raw)
                    decoded=decode(raw);write_json(directory/'decoded.json',decoded)
                    row=dict(boot=boot,directory=str(directory.relative_to(ROOT)),
                        ram_sha256=digest(directory/'measurements.bin'),decoded_sha256=digest(directory/'decoded.json'),
                        uart_end_observed=ended,completed=decoded['completed'],passed=decoded['passed'])
                    result['runs'].append(row);save()
                    print('PWM boot %d: complete=%s passed=%s calls=%d waveform_failures=%d'%(boot,
                        decoded['completed'],decoded['passed'],len(decoded['rows']),
                        sum(not r['waveform_valid'] for r in decoded['rows'])),flush=True)
                    if not decoded['completed']:raise RuntimeError('Native PWM campaign did not complete')
                finally:
                    if probe.opened():probe.close()
                    for i,port in enumerate(ports):
                        received[i].extend(port.read(16384));port.close()
                        (directory/('ttyACM%d.log'%i)).write_bytes(received[i])
        except Exception as e:result['error']=str(e);save();raise
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            result['restored']='Verify successful.' in log;save()
    rows=[]
    for run in result['runs']:
        raw=ROOT/run['directory']/'measurements.bin'
        if digest(raw)!=run['ram_sha256']:raise ValueError('RAM hash mismatch')
        rows.extend(dict(r,boot=run['boot']) for r in decode(raw.read_bytes())['rows'])
    stats={}
    for op in range(7):
        selected=[r for r in rows if r['operation']==op]
        means=[sum(r['api_us'] for r in selected if r['boot']==b)/30.0 for b in range(1,args.repeat+1)]
        stats[str(op)]=dict(calls=len(selected),passed=sum(r['passed'] for r in selected),
            api_us=describe([r['api_us'] for r in selected],False),boot_means_api_us=describe(means),
            high_fraction=describe([r['high_fraction'] for r in selected],False))
    write_csv(out/'calls.csv',[dict(r,edge_ticks=json.dumps(r['edge_ticks']),periods_us=json.dumps(r['periods_us'])) for r in rows])
    summary=dict(campaign=str(out.relative_to(ROOT)),manifest_sha256=digest(out/'manifest.json'),
        calls=len(rows),passed=sum(r['passed'] for r in rows),statistics=stats,restored=result['restored'],
        all_passed=bool(result['restored'] and len(rows)==COUNT*args.repeat and all(r['passed'] for r in rows)))
    write_json(out/'summary.json',summary)
    print('Evidence: '+str(out),flush=True)
    return int(not summary['all_passed'])


if __name__=='__main__':raise SystemExit(main())
