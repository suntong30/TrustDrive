#!/usr/bin/env python3
"""Pair native PWM calls with unchanged-recorder captures and pad observations."""
import argparse
import fcntl
import json
import os
from pathlib import Path
import shutil
import signal
import struct
import subprocess
import sys
import time

import pylink
from elftools.elf.elffile import ELFFile
from run_original_mpu_nack import hw_breakpoint
from run_tfm_probe import ROOT,PROBE_SERIAL,backup_flash,digest,jlink
from summarize_revision import write_json

SOURCE=ROOT/'revision_experiments/onchip_pwm_native'


def wait_halt(probe, seconds=10):
    deadline=time.monotonic()+seconds
    while time.monotonic()<deadline:
        if probe.halted():return
        time.sleep(.005)
    raise RuntimeError('Hardware breakpoint not reached within observation limit')


def connect():
    p=pylink.JLink();p.open(serial_no=int(PROBE_SERIAL));p.set_tif(pylink.enums.JLinkInterfaces.SWD)
    p.connect('NRF5340_XXAA_APP',speed=4000);p.exec_command('SetEnableMemCache = 0')
    return p


def waveform(raw,op):
    v=struct.unpack('<34I',raw);initial,n,elapsed=v[4:7];edges=list(v[10:10+min(n,24)])
    valid=initial in (0,1) and n<=24 and elapsed>=128000 and all(0<e<=elapsed for e in edges)
    valid &= all(a<b for a,b in zip(edges,edges[1:]))
    lo,hi=32000,128000;state=initial;last=0;high=0;rises=[]
    for t in edges+[hi]:
        if state:high+=max(0,min(t,hi)-max(last,lo))
        if not state and lo<=t<hi:rises.append(t)
        state^=1;last=t
    fraction=high/float(hi-lo)
    expected=[0,.25,.5,.75,1,0,0][op]
    periods=[(b-a)/16.0 for a,b in zip(rises,rises[1:])]
    valid &= abs(fraction-expected)<=.01
    if op in (1,2,3):valid &= len(periods)>=3 and all(abs(t-1000)<=8 for t in periods)
    else:valid &= not any(lo<=t<=hi for t in edges)
    return dict(initial_level=initial,edge_ticks=edges,edge_count=n,observed_ticks=elapsed,
        high_fraction=fraction,expected_high_fraction=expected,periods_us=periods,passed=bool(valid),
        scope='Fresh-reset transaction: invalid calls retain initially-low output; differs from sequential benchmark invalid calls.')


def observe(probe,symbols,op,path):
    row=symbols['td_pwm_evidence'][0]+32
    probe.halt();probe.breakpoint_clear_all()
    if probe.register_read('XPSR')&0x1ff:raise RuntimeError('Observer entry is not thread mode')
    before=dict(pc=hex(probe.register_read(15)),sp=hex(probe.register_read(13)),
        pwm_registers={hex(a):probe.memory_read32(a,1)[0] for a in
            [0x50021500,0x50021508,0x5002150c,0x50021520,0x50021524,0x50021560]},
        gpio_pin_cnf=probe.memory_read32(0x50842770,1)[0])
    probe.memory_write32(row,[0]*34)
    probe.register_write(0,row)
    stop=symbols['td_transaction'][0]&~1
    breakpoint=hw_breakpoint(probe,stop)
    probe.register_write(14,stop|1)
    probe.register_write(15,symbols['td_measure_output'][0]|1)
    probe.restart();wait_halt(probe)
    if probe.register_read(15)&~1!=stop:raise RuntimeError('Observer did not return')
    raw=bytes(probe.memory_read8(row,136));path.write_bytes(raw)
    probe.breakpoint_clear_all()
    return dict(waveform=waveform(raw,op),raw_sha256=digest(path),before=before,
        observer_return_breakpoint=breakpoint,
        stimulus='CPU registers and cleared evidence RAM only; observer has no PWM configuration/task writes.')


def native(build,symbols,op,directory):
    p=connect()
    try:
        p.reset(halt=True);p.breakpoint_clear_all()
        image=(build/'zephyr.bin').read_bytes()
        if bytes(p.memory_read8(0,len(image)))!=image:raise RuntimeError('Native flash mismatch')
        entry=symbols['td_transaction'][0]&~1
        entry_bp=hw_breakpoint(p,entry);p.restart();wait_halt(p,20)
        if p.register_read(15)&~1!=entry:raise RuntimeError('Fresh transaction entry not reached')
        p.breakpoint_clear_all();p.register_write(0,op)
        caller=p.register_read(14)&~1;return_bp=hw_breakpoint(p,caller)
        p.restart();wait_halt(p)
        if p.register_read(15)&~1!=caller:raise RuntimeError('Native return not reached')
        raw_rc=p.register_read(0);unsigned_rc=raw_rc&0xffffffff
        rc=unsigned_rc-(1<<32) if unsigned_rc&(1<<31) else unsigned_rc
        result=dict(return_value=rc,raw_pylink_r0=raw_rc,unsigned_r0=unsigned_rc,
            entry_breakpoint=entry_bp,return_breakpoint=return_bp,
            elf_sha256=digest(build/'zephyr.elf'),hardware_image_verified=True)
        result['pad_observation']=observe(p,symbols,op,directory/'native-pad.bin')
        return result
    finally:
        if p.opened():p.breakpoint_clear_all();p.close()


def record(build,directory,op):
    directory.mkdir()
    env={k:v for k,v in os.environ.items() if not k.startswith(('TRUSTDRIVE_','LAELAPS_'))}
    env.update(TRUSTDRIVE_OUT_DIR=str(directory),TRUSTDRIVE_EDGE_TRACE='1',
        TRUSTDRIVE_TRACE_FILE=str(directory/'trustdrive_trace.jsonl'),
        TRUSTDRIVE_POLICY_PY=str(SOURCE/'placement_policy.py'),TRUSTDRIVE_GENERIC_ELF='1',
        TRUSTDRIVE_POLLING_SYMBOL='td_transaction',TRUSTDRIVE_ENTRY_R0=str(op),
        TRUSTDRIVE_OUTPUT_SYMBOL='td_output',TRUSTDRIVE_OUTPUT_LENGTH_SYMBOL='td_output_length',
        TRUSTDRIVE_CAPTURE_MODE='polling',TRUSTDRIVE_POLLING_IRQ_BRIDGE='0',
        LAELAPS_QEMU_INTERRUPT_INJECTION='0',TRUSTDRIVE_ENTRY_WAIT_S='30',
        TRUSTDRIVE_QEMU_WAIT_S='30',TRUSTDRIVE_WAIT_HEARTBEAT_S='5',
        LAELAPS_PLACEMENT_MODE='trustdrive',LAELAPS_JLINK_RESET='1',
        LAELAPS_JLINK_SERIAL=PROBE_SERIAL,LAELAPS_GDB_PORT='1246',LAELAPS_QMP_PORT='33460')
    start=time.monotonic()
    with (directory.parent/'recorder-console.log').open('w') as log:
        process=subprocess.Popen([sys.executable,str(SOURCE/'record_entry.py')],cwd=str(build),
            env=env,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
        timed_out=False
        try:code=process.wait(timeout=120)
        except subprocess.TimeoutExpired:
            timed_out=True;os.killpg(process.pid,signal.SIGTERM)
            try:code=process.wait(timeout=5)
            except subprocess.TimeoutExpired:os.killpg(process.pid,signal.SIGKILL);code=process.wait()
    return dict(exit_code=code,elapsed_s=time.monotonic()-start,externally_stopped=timed_out)


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('build',type=Path)
    p.add_argument('--operations',default='0,1,2,3,4,5,6');p.add_argument('--repeat',type=int,default=3)
    args=p.parse_args();ops=[int(x) for x in args.operations.split(',')]
    if not ops or any(x not in range(7) for x in ops) or not 1<=args.repeat<=3:p.error('Invalid cases')
    build=args.build.resolve();b=json.loads((build/'build.json').read_text())
    if b['build_status']!='passed':p.error('Build failed')
    for name in ('zephyr.bin','zephyr.elf'):
        if digest(build/name)!=b['binaries'][name]['sha256']:p.error('Image changed')
    with (build/'zephyr.elf').open('rb') as f:
        symbols={s.name:(s['st_value'],s['st_size']) for s in ELFFile(f).get_section_by_name('.symtab').iter_symbols()}
    out=build/('recording_'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()));out.mkdir()
    files=[Path(__file__).resolve(),SOURCE/'record_entry.py',SOURCE/'placement_policy.py',
        ROOT/'proj/nrf5340dk/mpu6050_trustdrive/driver.py',ROOT/'concolic/concolic/placement.py',
        ROOT/'concolic/concolic/peripheral.py',ROOT/'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py']
    snapshot=out/'sources';snapshot.mkdir()
    for path in files:shutil.copy2(str(path),str(snapshot/str(path.relative_to(ROOT)).replace('/','__')))
    meta=dict(build=str(build.relative_to(ROOT)),build_sha256=digest(build/'build.json'),
        sources={str(path.relative_to(ROOT)):digest(path) for path in files},operations=ops,repeat=args.repeat,
        manual_adapter='PWM0 hardware forwarding window 0x50000000..0x50021fff; register/DMA policy.',
        synthesis_claim=False,runs=[],restored=False)
    def save():write_json(out/'manifest.json',meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);backup=backup_flash(out)
        meta['original_flash_sha256']=digest(backup);save()
        try:
            log=jlink(['h','loadbin %s 0x0'%(build/'zephyr.bin'),'verifybin %s 0x0'%(build/'zephyr.bin')],out/'flash.log')
            if 'Verify successful.' not in log:raise RuntimeError('Flash verification missing')
            for repeat in range(1,args.repeat+1):
                for op in ops:
                    directory=out/('op%d-r%02d'%(op,repeat));directory.mkdir()
                    row=dict(operation=op,repeat=repeat,passed=False)
                    try:
                        row['native']=native(build,symbols,op,directory)
                        row['recording']=record(build,directory/'recorder',op)
                        manifest_path=directory/'recorder/capture_manifest.json'
                        capture=json.loads(manifest_path.read_text())
                        row['capture_manifest_sha256']=digest(manifest_path)
                        row['trace_sha256']=digest(directory/'recorder/trustdrive_trace.jsonl')
                        row['capture_complete']=capture.get('recording_complete') is True
                        row['hardware_read_cache_disabled']=capture.get('hardware_read_cache_disabled') is True
                        row['hardware_image_verified']=capture.get('hardware_image_verified') is True
                        output=capture.get('application_output',{})
                        row['application_output']=output
                        expected=0 if op<5 else -22
                        observed=directory/'recorder/physical-pad.json'
                        row['recorded_pad_observation']=json.loads(observed.read_text())
                        row['recorded_pad_json_sha256']=digest(observed)
                        row['passed']=bool(row['recording']['exit_code']==0 and row['capture_complete'] and
                            row['hardware_read_cache_disabled'] and row['hardware_image_verified'] and
                            capture.get('elf_sha256')==digest(build/'zephyr.elf') and
                            row['native']['return_value']==expected and row['native']['pad_observation']['waveform']['passed'] and
                            output.get('raw_value')==struct.pack('<i',expected).hex() and
                            row['recorded_pad_observation'].get('before_debug_detach') is True and
                            row['recorded_pad_observation']['waveform']['passed'])
                    except Exception as e:row['error']=str(e)
                    write_json(directory/'result.json',row)
                    meta['runs'].append(dict(operation=op,repeat=repeat,passed=row['passed'],
                        directory=str(directory.relative_to(ROOT)),result_sha256=digest(directory/'result.json')));save()
                    print('PWM pair op=%d r=%d pass=%s error=%s'%(op,repeat,row['passed'],row.get('error')),flush=True)
                    if not row['passed']:raise RuntimeError('Keep failed pilot; inspect cause before formal campaign')
        except Exception as e:meta['error']=str(e);save();raise
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in log;save()
            print('Evidence: '+str(out),flush=True)
    return int(not meta['restored'])


if __name__=='__main__':raise SystemExit(main())
