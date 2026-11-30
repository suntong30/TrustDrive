#!/usr/bin/env python3
"""Exercise unchanged MPU bus recovery under real on-chip SDA low stimuli."""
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
from concolic import mpu_revision as mpu
from check_mpu6050_connection import PROJECT,BIN_HASH,ELF_HASH
from run_original_mpu_nack import hw_breakpoint
from run_tfm_probe import ROOT,PROBE_SERIAL,backup_flash,digest,jlink
from summarize_revision import write_json
from mpu6050_campaign import scope_spec
from trustdrive_edge_coverage import report

sys.path.insert(0,str(ROOT/'revision_experiments/mpu_sda_recovery'))
from stimulus import Stimulus,CASES,GPIO,SDA,SCL,LOOP_READ,FINAL_READ


def native(case,directory):
    p=pylink.JLink();result=dict(case=case,completed=False,branch_witnesses=[],clock_levels=[])
    stimulus=Stimulus(case)
    def read(a):return p.memory_read32(a,1)[0]
    def write(a,v):p.memory_write32(a,[v])
    def reg(n):return p.register_read(n)&0xffffffff
    def signed(n):return (n&0xffffffff)-(1<<32) if n&(1<<31) else n
    def halt_wait(seconds=5):
        deadline=time.monotonic()+seconds
        while not p.halted():
            if time.monotonic()>deadline:raise RuntimeError('Hardware breakpoint observation limit exceeded')
            time.sleep(.005)
    def step():p.step();halt_wait(1)
    def advance():p.restart();halt_wait()
    try:
        p.open(serial_no=int(PROBE_SERIAL));p.set_tif(pylink.enums.JLinkInterfaces.SWD)
        p.connect('NRF5340_XXAA_APP',speed=4000);p.exec_command('SetEnableMemCache = 0')
        p.reset(halt=True);p.breakpoint_clear_all()
        binary=(PROJECT/'zephyr.bin').read_bytes()
        if bytes(p.memory_read8(0,len(binary)))!=binary:raise ValueError('Native firmware mismatch')
        result.update(elf_sha256=ELF_HASH,binary_sha256=BIN_HASH,hardware_image_verified=True,cache_disabled=True)
        hw_breakpoint(p,mpu.ENTRY);p.restart();halt_wait(20)
        if reg(15)&~1!=mpu.ENTRY:raise ValueError('Original transaction entry not reached')
        entry={str(n):reg(n) for n in range(16)};result['entry_registers']=entry
        result['before']=bytes(p.memory_read8(mpu.DATA,20)).hex()
        result['fault_setup']=mpu.prepare_fault('irq_timeout',read,write)
        p.breakpoint_clear_all();bps={}
        def add(pc):bps[pc]=hw_breakpoint(p,pc)['handle']
        for pc in (mpu.EXIT,LOOP_READ,FINAL_READ,0x42b8,0x42e2,0x431e,0x24e6):add(pc)
        result['timeout_observed']=False
        for stop in range(100):
            advance();pc=reg(15)&~1
            if pc==mpu.EXIT:
                result['return_value']=signed(reg(0));result['after']=bytes(p.memory_read8(mpu.DATA,20)).hex()
                result['completed']=True;break
            if pc not in bps:raise ValueError('Unexpected CPU stop: %#x'%pc)
            p.breakpoint_clear(bps.pop(pc))
            if pc==0x24e6:
                result['wait_return']=signed(reg(0));result['timeout_state']={k:read(a) for k,a in mpu.REGISTERS.items()}
                result['timeout_observed']=result['wait_return']==-11
                step();add(0x42ca);add(0x42d8)
            elif pc in (LOOP_READ,FINAL_READ):
                if reg(0)+0x10!=GPIO+0x10 or reg(2)!=SDA:raise ValueError('Pinned GPIO load operands differ')
                stimulus.before(pc,read,write);step();stimulus.after(reg(3));add(pc)
            elif pc in (0x42b8,0x42e2):
                before=dict(pc=hex(pc),r3=reg(3),r5=reg(5),xpsr=reg('XPSR'))
                step();before['next_pc']=hex(reg(15)&~1);result['branch_witnesses'].append(before);add(pc)
            elif pc==0x431e:
                result['bus_recovery_return']=hex(reg(0));step()
            elif pc in (0x42ca,0x42d8):
                step();pad=read(GPIO+0x10)
                result['clock_levels'].append(dict(pc=hex(pc),gpio_in=pad,scl=(pad>>SCL)&1,sda=(pad>>SDA)&1))
                add(pc)
        result['stimulus']=stimulus.snapshot()
        if not result['completed']:raise RuntimeError('Native recovery stop budget exceeded')
        result['output_unchanged']=result['before']==result['after']
        # Remove only the injected conditions, then let the original function
        # return. Invoke the same API again with its original arguments.
        write(GPIO+8,1<<SDA);write(0xe000e100,1<<9)
        result['fault_removed']=dict(gpio_in=read(GPIO+0x10),nvic_enable=read(0xe000e100))
        caller=entry['14']&~1;p.breakpoint_clear_all();hw_breakpoint(p,caller);advance()
        if reg(15)&~1!=caller or reg(13)!=entry['13']:raise ValueError('Original call did not restore its stack')
        for n in range(4):p.register_write(n,entry[str(n)])
        p.register_write(14,entry['14']);p.register_write(15,mpu.ENTRY|1)
        result['recovery_method']='Remove SDA/IRQ stimulus; re-invoke original API in the same boot, with original arguments and verified restored stack. No driver-state reset or register-status fabrication.'
        p.breakpoint_clear_all();hw_breakpoint(p,mpu.EXIT);irq=hw_breakpoint(p,mpu.IRQ)['handle']
        payloads=[];events=[];before=bytes(p.memory_read8(mpu.DATA,20)).hex();returned=False
        for _ in range(8):
            advance();pc=reg(15)&~1
            if pc==mpu.EXIT:returned=True;break
            if pc!=mpu.IRQ:raise ValueError('Unexpected post-fault IRQ stop')
            state={k:read(a) for k,a in mpu.REGISTERS.items()};events.append(state)
            pointer=state['rx_pointer']
            if state['rx_amount']==14 and 0x20000000<=pointer<=0x20080000-14:
                payloads.append(bytes(p.memory_read8(pointer,14)).hex())
            p.breakpoint_clear(irq);step();irq=hw_breakpoint(p,mpu.IRQ)['handle']
        after=bytes(p.memory_read8(mpu.DATA,20)).hex()
        result['post_fault']=dict(returned=returned,return_value=signed(reg(0)),before=before,after=after,
                                  payloads=payloads,hardware_events=events)
        result['post_fault']['oracle']=mpu.output_oracle('normal',before,after,signed(reg(0)),payloads,events) if returned else None
    except Exception as exc:result['error']=str(exc);result['stimulus']=stimulus.snapshot()
    finally:
        if p.opened():
            p.halt()
            if stimulus.events:write(GPIO+8,1<<SDA)
            p.breakpoint_clear_all();p.close()
        write_json(directory/'native.json',result)
    return result


def record(case,directory,scope,native_result,policy=None):
    policy = Path(policy) if policy is not None else PROJECT/'placement_policy.py'
    env={k:v for k,v in os.environ.items() if not k.startswith(('TRUSTDRIVE_','LAELAPS_'))}
    env.update(TRUSTDRIVE_OUT_DIR=str(directory),TRUSTDRIVE_EDGE_TRACE='1',
        TRUSTDRIVE_TRACE_FILE=str(directory/'trustdrive_trace.jsonl'),
        TRUSTDRIVE_POLICY_PY=str(policy),TRUSTDRIVE_CAPTURE_MODE='polling',
        TRUSTDRIVE_POLLING_IRQ_BRIDGE='1',TRUSTDRIVE_ENTRY_WAIT_S='45',TRUSTDRIVE_QEMU_WAIT_S='35',
        TRUSTDRIVE_WAIT_HEARTBEAT_S='5',LAELAPS_PLACEMENT_MODE='trustdrive',LAELAPS_JLINK_RESET='1',
        LAELAPS_JLINK_SERIAL=PROBE_SERIAL,LAELAPS_GDB_PORT='1246',LAELAPS_QMP_PORT='33460',
        TRUSTDRIVE_POLLING_SYMBOL='mpu6050_sample_fetch',TRUSTDRIVE_POLLING_EXIT_ADDRS='0x6a18',
        TRUSTDRIVE_MPU_REVISION_CASE='irq_timeout',TRUSTDRIVE_SDA_SCENARIO=case)
    started=time.monotonic()
    with (directory.parent/'recorder-console.log').open('w') as log:
        process=subprocess.Popen([sys.executable,str(ROOT/'revision_experiments/mpu_sda_recovery/record_entry.py')],
            cwd=str(PROJECT),env=env,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
        failure=None
        while process.poll() is None:
            observed=directory/'sda-stimulus.json'
            if observed.exists():
                try:failure=json.loads(observed.read_text()).get('error')
                except ValueError:pass  # The observer may be in the middle of a write.
            if failure or time.monotonic()-started>=180:break
            time.sleep(.1)
        if process.poll() is None:
            os.killpg(process.pid,signal.SIGTERM)
            try:process.wait(timeout=5)
            except subprocess.TimeoutExpired:os.killpg(process.pid,signal.SIGKILL);process.wait()
            message=('Physical stimulus failed: '+failure) if failure else 'Recorder exceeded external observation limit'
            write_json(directory.parent/'recorded.json',dict(passed=False,error=message,
                exit_code=process.returncode,elapsed_s=time.monotonic()-started,
                stimulus_sha256=digest(observed) if observed.exists() else None,
                scope='Failed stimulus is not a paired recording or a coverage witness.'))
            raise RuntimeError(message)
        code=process.returncode
    result=dict(exit_code=code,elapsed_s=time.monotonic()-started,passed=False)
    if code:raise RuntimeError('Recorder exited with %s'%code)
    manifest=json.loads((directory/'capture_manifest.json').read_text())
    stimulus=json.loads((directory/'sda-stimulus.json').read_text())
    result['stimulus_sha256']=digest(directory/'sda-stimulus.json')
    result['capture_manifest_sha256']=digest(directory/'capture_manifest.json')
    result['trace_sha256']=digest(directory/'trustdrive_trace.jsonl')
    result['qemu_log_sha256']=digest(directory/'qemu_err.txt')
    if not all(manifest.get(k) is True for k in ('recording_complete','hardware_image_verified','hardware_read_cache_disabled')):
        raise ValueError('Fresh capture identity/completion not established')
    if manifest['elf_sha256']!=ELF_HASH or manifest['binary_sha256']!=BIN_HASH:raise ValueError('Wrong firmware')
    ends=[b for b in manifest['boundaries'] if b['name']=='recorder_end']
    result['return_value']=mpu.signed(ends[-1]['r0'])
    result['output_unchanged']=manifest['mpu_before']==manifest['mpu_after']
    result['stimulus']=stimulus
    if [(r['pc'],r['expected_sda']) for r in stimulus['events']]!=[(r['pc'],r['expected_sda']) for r in native_result['stimulus']['events']]:
        raise ValueError('Native/captured physical stimulus differs')
    coverage=report(PROJECT/'zephyr.elf',scope,directory)
    write_json(directory.parent/'coverage.json',coverage)
    edges={tuple(int(v,0) for v in e) for e in coverage['details'][0]['observed_edges']}
    witnesses={(int(r['pc'],0),int(r['next_pc'],0)) for r in native_result['branch_witnesses']}
    if not witnesses<=edges:raise ValueError('Native witnessed recovery edges absent from recorder')
    result['native_witnesses_in_recorder']=True
    result['passed']=bool(stimulus['complete'] and result['return_value']==native_result['return_value']==-5 and
                          result['output_unchanged'] and native_result['output_unchanged'] and
                          native_result['post_fault']['oracle']['passed'] and
                          coverage['rows'][0]['completed_executions']==1 and
                          not coverage['whole_capture_validation']['recording_failures'])
    write_json(directory.parent/'recorded.json',result)
    return result


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cases',nargs='+',choices=CASES,default=list(CASES));parser.add_argument('--repeat',type=int,default=1)
    parser.add_argument('--record',action='store_true')
    parser.add_argument('--policy',type=Path,default=PROJECT/'placement_policy.py',
                        help='Explicit experiment placement policy; the frozen default is preserved')
    parser.add_argument('--output-root',type=Path,default=ROOT/'revision_artifacts/mpu_sda_recovery')
    args=parser.parse_args()
    args.policy=args.policy.resolve()
    if not args.policy.is_file() or ROOT not in args.policy.parents:
        parser.error('Policy must be a file inside the experiment repository')
    if not 1<=args.repeat<=3:parser.error('Repeat must be 1..3')
    if digest(PROJECT/'zephyr.bin')!=BIN_HASH or digest(PROJECT/'zephyr.elf')!=ELF_HASH:parser.error('Frozen image changed')
    out=args.output_root.resolve()/time.strftime('%Y%m%dT%H%M%SZ',time.gmtime());out.mkdir(parents=True)
    files=[Path(__file__).resolve(),ROOT/'revision_experiments/mpu_sda_recovery/stimulus.py',
        ROOT/'revision_experiments/mpu_sda_recovery/record_entry.py',PROJECT/'driver.py',PROJECT/'placement_policy.py',
        ROOT/'concolic/concolic/peripheral.py',ROOT/'concolic/concolic/placement.py',PROJECT/'zephyr.elf',PROJECT/'zephyr.bin']
    if args.policy not in files:files.append(args.policy)
    if len({path.name for path in files})!=len(files):
        parser.error('Snapshot input filenames must be unique')
    (out/'sources').mkdir()
    for path in files:shutil.copy2(str(path),str(out/'sources'/path.name))
    meta=dict(cases=args.cases,repeat=args.repeat,paired_recording=args.record,runs=[],restored=False,
              selected_policy=str(args.policy.relative_to(ROOT)),selected_policy_sha256=digest(args.policy),
              default_policy_unchanged=digest(PROJECT/'placement_policy.py'),
              source_sha256={str(path.relative_to(ROOT)):digest(path) for path in files},
              evidence_class='physical_onchip_gpio_fault_stimulus',scope='Native selected branch witnesses, optional paired recorder edges, and native post-fault behavior. Not synthesized-template or secure-service coverage; no native-speed performance.')
    write_json(out/'scope.json',scope_spec());meta['scope_sha256']=digest(out/'scope.json')
    def save():write_json(out/'manifest.json',meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);backup=backup_flash(out)
        meta['original_flash_sha256']=digest(backup);save()
        try:
            text=jlink(['h','loadbin %s 0x0'%(PROJECT/'zephyr.bin'),'verifybin %s 0x0'%(PROJECT/'zephyr.bin')],out/'flash.log')
            if 'Verify successful.' not in text:raise RuntimeError('Flash verify failed')
            for repeat in range(1,args.repeat+1):
                for case in args.cases:
                    directory=out/('%s-r%02d'%(case,repeat));directory.mkdir()
                    row=native(case,directory)
                    if not row.get('error') and args.record:
                        try:
                            captured=record(case,directory/'recorder',out/'scope.json',row,args.policy)
                            row['paired_recording_passed']=captured['passed']
                            if not captured['passed']:row['error']='Paired physical oracle failed'
                        except Exception as exc:row['error']=str(exc)
                    meta['runs'].append(dict(case=case,repeat=repeat,directory=str(directory.relative_to(ROOT)),
                        native_sha256=digest(directory/'native.json'),completed=row['completed'],error=row.get('error'),
                        paired_recording_passed=row.get('paired_recording_passed'),
                        recorded_sha256=digest(directory/'recorded.json') if (directory/'recorded.json').exists() else None));save()
                    print('%s r%d: complete=%s reads=%d recovery=%s recorded=%s error=%s'%(case,repeat,row['completed'],
                        row['stimulus']['loop_reads'],row.get('post_fault',{}).get('return_value'),row.get('paired_recording_passed'),row.get('error')),flush=True)
                    if row.get('error') or not row['completed']:raise RuntimeError('Stop at unexpected pilot outcome')
        except Exception as exc:meta['error']=str(exc);save()
        finally:
            text=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in text;save()
    print('Evidence: '+str(out),flush=True)
    return int('error' in meta or not meta['restored'])


if __name__=='__main__':raise SystemExit(main())
