#!/usr/bin/env python3
"""Checked, manual binary audit of fixed transaction-contract outcomes.

This records why a successor is infeasible; missing observations are not a
reason. This is a post-capture manual audit, not a whole-program proof or a
prospectively registered change. Original raw inventories are left intact.
"""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import struct
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware,base,target
from e1_camera_emulator import CameraSubject

ROOT=Path(__file__).resolve().parents[1]
PAPER=ROOT.parent/'sensys_revision_scoped_20261018'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+'\n')
def readcsv(p):return list(csv.DictReader(p.open()))
def csvout(p,rs):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rs[0]));w.writeheader();w.writerows(rs)

NATIVE_RULES=[
 ('native_bounded_compare',0x2d14,0x2db2,
  'sys_clock_set_timeout clamps cyc to MAX_CYCLES=0x7fffff and target=last_count+cyc. '
  'For a monotonic clock current>=last_count. The prior branch already requires current<target; '
  'therefore 0<target-current<=0x7fffff and the >=0x800000 rejection is impossible.'),
 ('native_valid_wait_queue',0x45ba,0x45f0,
  'The initialized completion/transfer semaphore uses a valid circular doubly linked wait queue. '
  'Its head is either the sentinel (handled by the preceding equality branch) or a real non-NULL node. '
  'A NULL head after rejecting the sentinel would require queue corruption, excluded by the existing contract.'),
 ('native_no_tx_stop_shortcut',0x40ea,0x40f4,
  'The fixed register read uses a separate one-byte TX without STOP, then RX with STOP. '
  'nrfx_twim_xfer therefore writes LASTTX_SUSPEND=0x100 or LASTRX_STOP=0x1000, never LASTTX_STOP=0x200. '
  'The error ISR branch requiring SHORTS bit 0x200 cannot be taken, regardless of NACK/error timing.'),
 ('native_no_combined_transfer',0x41c2,0x41f0,
  'Only separate TX and RX descriptors are constructed. A non-error, non-STOPPED IRQ can occur for '
  'the TX SUSPENDED event; RX enables only STOPPED/ERROR and stale events are cleared at start. '
  'The non-TX continuation here is for TXTX combined transfers, which the fixed message adapter never constructs. '
  'This assumes enabled peripheral-generated IRQs, not arbitrary or corrupted ISR entry.')]

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    out=p.parse_args().out.resolve();out.mkdir(parents=True,exist_ok=False)
    inventory=ROOT/'revision_artifacts/e1_coverage_complete_20261017/branch_outcomes.csv'
    raw=readcsv(inventory);idx={(r['scope'],r['source'],r['destination']):r for r in raw}
    scopes={s['id']:s for s in json.loads((inventory.parent/'scopes.json').read_text())}
    prior=readcsv(PAPER/'build/pre_table4_95_20261019/evidence/coverage_contract_exclusions.csv')
    excluded={(r['scope'],r['source'],r['destination']) for r in prior}
    outrows=[];checks=[];contexts={};rules=[];fwcache={}

    def getfw(scope):
        s=scopes[scope];path=ROOT/s['elf'];assert sha(path)==s['elf_sha256']
        if s['elf'] not in fwcache:fwcache[s['elf']]=Firmware(path)
        return fwcache[s['elf']]

    def check(scope,pc,text):
        fw=getfw(scope);i=fw.instructions[pc];actual=i.mnemonic+' '+i.op_str
        assert actual==text,(scope,hex(pc),actual,text)
        checks.append(dict(scope=scope,pc=hex(pc),instruction=text,bytes=bytes(i.bytes).hex()))
        contexts.setdefault(scope,set()).add(fw.owner(pc))

    def add(scope,src,dst,rule,reason):
        key=(scope,hex(src),hex(dst));r=idx[key]
        assert key not in excluded
        assert all(r[k]!='True' for k in ('recorded_hardware_grounded','native_physical','model_observed'))
        assert r['hardware_dependent']=='False'
        fw=getfw(scope);i=fw.instructions[src];assert dst in (src+i.size,target(i))
        contexts.setdefault(scope,set()).add(fw.owner(src))
        outrows.append(dict(scope=scope,elf_sha256=r['elf_sha256'],source=hex(src),destination=hex(dst),
            function=r['function'],hardware_dependent=r['hardware_dependent'],exclusion_reason=rule+': '+reason))
        rules.append(dict(scope=scope,rule=rule,source=hex(src),destination=hex(dst),reason=reason))

    for scope in ['mpu6050.native.default','mpu6050.native.policy_union']:
        fw=getfw(scope)
        for pc,text in {
            0x2cfe:'cmp r0, r6',0x2d04:'bhs #0x2dac',0x2d08:'subs r0, r6, r0',
            0x2d0a:'sbc.w r1, r7, r1',0x2d14:'bhs #0x2db2',
            0x45b4:'ldr r4, [r0]',0x45b6:'cmp r0, r4',0x45b8:'beq #0x45f0',
            0x45ba:'cbz r4, #0x45f0',0x40e4:'ldr.w r3, [r5, #0x200]',
            0x40e8:'lsls r3, r3, #0x16',0x40ea:'bmi #0x40f4',
            0x41be:'ldrb.w r3, [r4, #0x20]',0x41c2:'cbnz r3, #0x41f0',
            0x41f0:'mov.w r3, #0x200',0x420c:'movs r3, #1',0x420e:'str r3, [r5, #8]'}.items():check(scope,pc,text)
        for name,a,b,why in NATIVE_RULES:add(scope,a,b,name,why)
        # Retain full firmware context for the arithmetic and descriptor/SHORTS proof.
        for fun in ['sys_clock_set_timeout','i2c_nrfx_twim_msg_transfer','nrfx_twim_xfer',
                    'mpu6050_sample_fetch','mpu6050_sample_fetch_accel', 'i2c_nrfx_twim_transfer']:
            try:contexts[scope].add(fw.resolve(fun))
            except (KeyError,ValueError):pass

    for scope in ['mag3110.current.read','mag3110.bridge.read']:
        fw=getfw(scope);a=fw.resolve('i2c_read_regs');end=fw.functions[a]['end']
        check(scope,end-4,'movs r0, #0');check(scope,end-2,'pop {r3, pc}')
        ins=[i for pc,i in sorted(fw.instructions.items()) if a<=pc<end]
        assert all(base(i) not in ('b','cbz','cbnz','bx') for i in ins)
        assert sum(base(i)=='bl' for i in ins)==1
        for fun in ['mag3110_is_ready','mag3110_read']:
            start=fw.resolve(fun);end=fw.functions[start]['end']
            guards=[(pc,i) for pc,i in fw.instructions.items() if start<=pc<end and base(i)=='bge']
            assert len(guards)==1;pc,i=guards[0]
            calls=[j for q,j in fw.instructions.items() if start<=q<pc and base(j)=='bl' and target(j)==a]
            assert len(calls)==1
            add(scope,pc,pc+i.size,'mag_constant_zero_read_adapter',
                'The frozen i2c_read_regs adapter executes the lower-level transfer and then unconditionally '
                'returns integer zero (MOVS r0,#0 immediately before its sole return). Both caller guards '
                'test whether this return is negative. Peripheral failures may stall or corrupt data, but '
                'cannot make a normally returning adapter return a negative status; the negative successor is infeasible.')

    for platform in ['nrf','lpc']:
        scope='ov2640.'+platform+'.apis';fw=getfw(scope)
        subject=CameraSubject(ROOT/scopes[scope]['elf'],platform)
        api=subject.word(subject.device+8)
        assert subject.word(api)==fw.resolve('ov2640_set_fmt')|1
        assert subject.word(api+0x14)==0 and subject.bus!=0
        # Zephyr's flash LOAD has broad segment flags; use the allocated
        # device/rodata section flags and the actual flash map, not p_flags.
        with (ROOT/scopes[scope]['elf']).open('rb') as f:
            elf=ELFFile(f);sections=list(elf.iter_sections())
            for addr in (subject.device,subject.config,api,api+0x14):
                assert subject.flash<=addr<subject.flash+0x100000
                assert any(s['sh_addr']<=addr<s['sh_addr']+s['sh_size'] and
                           s['sh_flags']&2 and not(s['sh_flags']&1) for s in sections)
        checks.append(dict(scope=scope,device=hex(subject.device),config=hex(subject.config),
            bus=hex(subject.bus),api=hex(api),set_fmt_callback=hex(subject.word(api)),enqueue_callback=0,
            pointers_in_read_only_flash_sections=True))
        a=fw.resolve('e1_camera_configure');pc=a+0x14;i=fw.instructions[pc]
        assert base(i)=='cbz'
        add(scope,pc,target(i),'ov_fixed_set_format_callback',
            'The wrapper loads the fixed ROM camera device and its immutable API table. The set_fmt slot '
            'is the non-NULL address of ov2640_set_fmt; the no-callback successor requires changing ROM.')
        a=fw.resolve('e1_camera_enqueue_probe');pc=a+0x1c;i=fw.instructions[pc]
        assert base(i)=='cbz'
        add(scope,pc,pc+i.size,'ov_absent_enqueue_callback',
            'The fixed ROM API table has a NULL enqueue slot. The wrapper always takes its supported '
            'error return; entering an enqueue callback requires a different driver/API table. The observed '
            'unsupported-operation return stays in scope.')
        a=fw.resolve('ov2640_set_ctrl')
        for off,txt in [(4,'cmp r1, r3'),(10,'cmp.w r1, #0x10000'),(28,'sub.w r1, r1, #0x10000'),(32,'cmp r1, #8')]:check(scope,a+off,txt)
        literal=(a+4)&~3;literal+=fw.instructions[a].operands[1].mem.disp
        assert subject.word(literal)==0x10008
        pc=a+34;i=fw.instructions[pc];assert base(i)=='bhi'
        add(scope,pc,target(i),'ov_redundant_control_range',
            'Earlier unsigned guards require 0x10000<=control_id<=0x10008. Subtracting 0x10000 '
            'therefore yields 0..8; the subsequent >8 jump-table guard cannot be true.')
        a=fw.resolve('ov2640_set_fmt');pc=a+0x13e;i=fw.instructions[pc];assert base(i)=='bne'
        add(scope,pc,target(i),'ov_redundant_pixel_format_guard',
            'Entry accepts only RGB565 or JPEG before copying the format. The later dispatch reloads the '
            'same caller-owned pixel format and has already rejected one accepted value. The second '
            'mismatch is impossible with a serialized, immutable format argument and disjoint bus buffers; '
            'concurrent mutation/corruption is outside the existing transaction contract.')
        a=fw.resolve('z_impl_device_is_ready');i=fw.instructions[a];assert base(i)=='cbz'
        add(scope,a,target(i),'ov_fixed_nonnull_bus',
            'Within the declared camera transaction roots, device_is_ready receives the bus device '
            'pointer stored in the immutable OV2640 configuration. That linked device pointer is non-NULL. '
            'Its mutable readiness status remains modeled; only a NULL device argument is excluded.')
        contexts[scope].add(fw.resolve('ov2640_init_0'))

    sources=[ROOT/'revision_experiments/e1_sensor_service_bridge/subjects/mag3110/replayer_template/replayer_i2c_riot.c',
      ROOT/'revision_artifacts/e1_current_20261017/native_source_snapshot/source/zephyr/drivers/timer/nrf_rtc_timer.c',
      ROOT/'revision_artifacts/e1_current_20261017/native_source_snapshot/source/zephyr/kernel/sem.c',
      ROOT/'revision_artifacts/e1_current_20261017/native_source_snapshot/source/zephyr/include/zephyr/sys/dlist.h',
      ROOT/'revision_artifacts/e1_current_20261017/native_source_snapshot/source/zephyr/drivers/i2c/i2c_nrfx_twim_common.c',
      ROOT/'revision_artifacts/e1_current_20261017/native_source_snapshot/source/modules/hal/nordic/nrfx/drivers/src/nrfx_twim.c']
    with (out/'binary_context.txt').open('w') as f:
        for scope,funcs in sorted(contexts.items()):
            fw=getfw(scope);f.write('\nSCOPE '+scope+' ELF '+scopes[scope]['elf_sha256']+'\n')
            for a in sorted(funcs):
                f.write('\n'+','.join(fw.functions[a]['names'])+'\n')
                for pc,i in sorted(fw.instructions.items()):
                    if a<=pc<fw.functions[a]['end']:f.write('%08x %s %s\n'%(pc,i.mnemonic,i.op_str))
    csvout(out/'exclusions.csv',outrows)
    save(out/'audit.json',dict(status='passed',script_sha256=sha(Path(__file__).resolve()),
        inventory_sha256=sha(inventory),prior_exclusions_sha256=sha(PAPER/'build/pre_table4_95_20261019/evidence/coverage_contract_exclusions.csv'),
        rules=rules,checked_anchors=checks,exclusions=len(outrows),
        source_hashes={str(s.relative_to(ROOT)):sha(s) for s in sources},
        post_capture_manual_binary_audit=True,whole_program_feasibility_proof=False,
        runtime_assumptions_enforced=False,no_old_observation_excluded=True,
        summary={s:sum(r['scope']==s for r in outrows) for s in sorted(contexts)}))
    print(json.dumps({'status':'passed','additional_exclusions':len(outrows)},indent=2))

if __name__=='__main__':main()
