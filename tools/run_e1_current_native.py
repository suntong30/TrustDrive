#!/usr/bin/env python3
"""Native GPIO observations and absent-OV2640 API probes on nRF5340.

Uses an unchanged Zephyr driver build. GPIO OUT is a latch observation, not
motor motion or voltage; an unready camera is never a successful frame test.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import struct
import time
import pylink
from analyze_e1_current_scopes import verify_build
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from run_original_mpu_nack import hw_breakpoint, symbol
from run_e1_current_startup import signed, wait_halt
from trustdrive_edge_coverage import Firmware, make_scope

BASE=ROOT/'revision_artifacts/e1_current_20261017'
CASES=[('gpio_configure',0,0,0,'e1_gpio_configure'),
       ('gpio_toggle',1,0,0,'e1_gpio_toggle'),
       ('camera_48',2,48,48,'e1_camera_configure'),
       ('camera_64',2,64,64,'e1_camera_configure'),
       ('camera_enqueue',3,0,0,'e1_camera_enqueue_probe')]

def snapshot(p,pin):
    base=0x50842500
    return dict(pc=p.register_read(15)&0xffffffff,lr=p.register_read(14)&0xffffffff,
        r0=p.register_read(0)&0xffffffff,xpsr=p.register_read(16)&0xffffffff,
        gpio_base=base,pin=pin,out=p.memory_read32(base+4,1)[0],
        input=p.memory_read32(base+0x10,1)[0],direction=p.memory_read32(base+0x14,1)[0],
        pin_cnf=p.memory_read32(base+0x200+4*pin,1)[0],
        twim_address=p.memory_read32(0x50009588,1)[0],
        cfsr=p.memory_read32(0xe000ed28,1)[0],hfsr=p.memory_read32(0xe000ed2c,1)[0])

def pad_observation(p,pin):
    """Read the real digital input with its buffer temporarily connected.

    The driver leaves INPUT disconnected for an output-only pin. Clearing
    this one bit is an explicit privileged fixture; output drive/latch stay
    unchanged, and the exact configuration is restored before continuing.
    """
    base=0x50842500;cnf=base+0x200+4*pin
    before=p.memory_read32(cnf,1)[0]
    out=p.memory_read32(base+4,1)[0];direction=p.memory_read32(base+0x14,1)[0]
    row=dict(pin=pin,configuration_address=cnf,original_configuration=before,
        fixture_configuration=before&~2,original_out=out,original_direction=direction,
        fixture='Temporarily connect INPUT buffer; preserve output drive and restore PIN_CNF.')
    try:
        p.memory_write32(cnf,[before&~2])
        row['observed_configuration']=p.memory_read32(cnf,1)[0]
        row['input_word']=p.memory_read32(base+0x10,1)[0]
        row['level']=(row['input_word']>>pin)&1
    finally:p.memory_write32(cnf,[before])
    row['restored_configuration']=p.memory_read32(cnf,1)[0]
    row['restored_out']=p.memory_read32(base+4,1)[0]
    row['restored_direction']=p.memory_read32(base+0x14,1)[0]
    if (row['observed_configuration']!=before&~2 or row['restored_configuration']!=before or
        row['restored_out']!=out or row['restored_direction']!=direction):
        raise ValueError('Digital pad fixture did not preserve driver configuration')
    return row

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat',type=int,choices=(1,3),default=1)
    args=parser.parse_args()
    builds=sorted((ROOT/'revision_artifacts/extensions').glob('*_e1_current_native_nrf'))
    if len(builds)!=1:raise ValueError('Ambiguous native build')
    build=builds[0];verify_build(build);fw=Firmware(build/'zephyr.elf')
    addr,size=symbol(build/'zephyr.elf','td_current_native_evidence')
    if size!=72:raise ValueError('Wrong evidence layout')
    image=IntelHex(str(build/'zephyr.hex'))
    if any(lo<0 or hi>0x100000 for lo,hi in image.segments()):raise ValueError('Wrong flash range')
    out=BASE/('native_'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()));out.mkdir()
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    meta=dict(repeat=args.repeat,build=str(build.relative_to(ROOT)),
        elf_sha256=digest(build/'zephyr.elf'),runner_sha256=digest(Path(__file__)),
        runs=[],restored=False,successful_camera_frames=0,motor_motion_observations=0,
        scope='Native API, output latch, and GPIO digital-input observations with temporary INPUT connection restored before continuation; wrapper branch witnesses only. Camera is unready. No motor/recorder/symbolic/performance claim.')
    def save():(out/'manifest.json').write_text(json.dumps(meta,indent=2)+'\n')
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            commands=['h','loadfile '+str(build/'zephyr.hex')]
            for i,(lo,hi) in enumerate(image.segments()):
                seg=out/('segment-%d.bin'%i);seg.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                commands.append('verifybin %s %#x'%(seg,lo))
            if jlink(commands,out/'flash.log').count('Verify successful.')!=len(image.segments()):
                raise ValueError('Flash verify failed')
            for name,op,width,height,root in CASES:
                entry=fw.resolve(root)
                selected,allowed,unresolved=make_scope(fw,{'functions':[root]})
                sites=sorted({a for a,b in allowed if fw.owner(a)==entry})
                if len(sites)>4:raise ValueError('Too many wrapper breakpoints')
                for repeat in range(1,args.repeat+1):
                    run=out/(name+'_r%02d'%repeat);run.mkdir()
                    row=dict(case=name,repeat=repeat,operation=op,width=width,height=height,
                        entry=hex(entry),evidence_address=addr,branch_witnesses=[],collection_complete=False)
                    p=pylink.JLink()
                    try:
                        p.open(serial_no=int(PROBE_SERIAL));p.set_tif(pylink.enums.JLinkInterfaces.SWD)
                        p.connect('NRF5340_XXAA_APP',speed=4000);p.exec_command('SetEnableMemCache = 0')
                        p.reset(halt=True);p.breakpoint_clear_all();p.memory_write8(addr,[0]*size)
                        row['evidence_epoch_cleared']=not any(p.memory_read8(addr,size))
                        p.restart();deadline=time.monotonic()+10
                        while time.monotonic()<deadline:
                            words=p.memory_read32(addr,18)
                            if words[0]==0x45314e41 and words[2]==1:break
                            time.sleep(.02)
                        else:raise ValueError('No client ready')
                        p.halt()
                        pin=words[15]
                        if pin!=28:raise ValueError('Unexpected GPIO pin')
                        row['client_ready_words']=words
                        if op>=2 and words[10]!=0:raise ValueError('Camera became ready; select a normal-camera protocol')
                        p.memory_write32(addr+16,[op,width,height]);p.memory_write32(addr+12,[1])
                        hw_breakpoint(p,entry);p.restart()
                        if not wait_halt(p,10) or p.register_read(15)&~1!=entry:raise ValueError('API entry not reached')
                        row['before']=snapshot(p,pin);caller=p.register_read(14)&~1
                        if op<=1:row['pad_before']=pad_observation(p,pin)
                        p.breakpoint_clear_all()
                        for site in sites+[caller]:hw_breakpoint(p,site)
                        p.restart()
                        for _ in range(16):
                            if not wait_halt(p,10):raise ValueError('No bounded API halt')
                            pc=p.register_read(15)&~1
                            if pc==caller:break
                            if pc not in sites:raise ValueError('Unexpected breakpoint')
                            before=snapshot(p,pin);p.breakpoint_clear_all();p.step();after=snapshot(p,pin)
                            edge=(pc,after['pc']&~1)
                            if edge not in allowed:raise ValueError('Witness not in static scope')
                            row['branch_witnesses'].append(dict(edge=[hex(x) for x in edge],before=before,after=after))
                            for site in sites+[caller]:hw_breakpoint(p,site)
                            p.restart()
                        else:raise ValueError('Wrapper branch observation limit')
                        row['after']=snapshot(p,pin);row['api_return']=signed(p.register_read(0))
                        if op<=1:row['pad_after']=pad_observation(p,pin)
                        p.breakpoint_clear_all();p.restart();deadline=time.monotonic()+5
                        while time.monotonic()<deadline:
                            words=p.memory_read32(addr,18)
                            if words[9]==0x434f4d50:break
                            time.sleep(.02)
                        else:raise ValueError('No client completion')
                        p.halt();raw=bytes(p.memory_read8(addr,size));(run/'client.bin').write_bytes(raw)
                        row['client_sha256']=digest(run/'client.bin');row['client_words']=list(struct.unpack('<18I',raw))
                        if signed(row['client_words'][11])!=row['api_return']:raise ValueError('Client status mismatch')
                        row['input_buffer_connected']=not bool(row['after']['pin_cnf']&2)
                        row['collection_complete']=True
                    except Exception as error:row['error']=str(error)
                    finally:
                        p.close();(run/'result.json').write_text(json.dumps(row,indent=2)+'\n')
                        meta['runs'].append(dict(case=name,repeat=repeat,result=str((run/'result.json').relative_to(ROOT)),
                            result_sha256=digest(run/'result.json'),collection_complete=row['collection_complete']));save()
                    print(name,repeat,row.get('api_return'),row.get('error',''),flush=True)
                    if row.get('error'):raise RuntimeError(row['error'])
        except Exception as error:meta['error']=str(error);save()
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in log;save()
    print(str(out),flush=True)
    return int('error' in meta or not meta['restored'])

if __name__=='__main__':raise SystemExit(main())
