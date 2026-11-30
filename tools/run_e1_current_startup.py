#!/usr/bin/env python3
"""Observe current unchanged sensor-service startup on the available nRF5340.

This is an absent-device/platform-boundary experiment, not successful sampling
of unconnected sensors. MPU9250's first address argument is changed to unused
0x69 before any transfer, so this test cannot reset the attached MPU6050.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import struct
import time

import pylink
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from run_original_mpu_nack import hw_breakpoint, symbol
from analyze_e1_current_scopes import verify_build
from trustdrive_edge_coverage import Firmware, make_scope

BASE = ROOT / 'revision_artifacts/e1_current_20261017'
INIT = dict(mpu9250='mpu9x50_init', mma845x='mma8x5x_init',
            mpl3115a2='mpl3115a2_init', mag3110='mag3110_init', dht11='dht_init')
TWIM = 0x5000b000


def signed(value):
    value &= 0xffffffff
    return value - 0x100000000 if value & 0x80000000 else value


def state(p):
    result = dict(pc=p.register_read(15), lr=p.register_read(14),
                  r0=p.register_read(0), sp=p.register_read(13),
                  xpsr=p.register_read(16), cfsr=p.memory_read32(0xe000ed28, 1)[0],
                  hfsr=p.memory_read32(0xe000ed2c, 1)[0],
                  sfsr=p.memory_read32(0xe000ede4, 1)[0])
    result['twim'] = {name:p.memory_read32(TWIM+offset, 1)[0] for name,offset in
        [('enable',0x500),('address',0x588),('error',0x124),('errorsrc',0x4c4),
         ('suspended',0x148),('stopped',0x104),('tx_amount',0x54c),('rx_amount',0x53c),
         ('scl',0x508),('sda',0x50c)]}
    return result


def wait_halt(p, seconds):
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        if p.halted(): return True
        time.sleep(.01)
    return p.halted()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--subjects', nargs='+', choices=sorted(INIT), default=list(INIT))
    parser.add_argument('--repeat', type=int, choices=(1,3), default=1)
    args = parser.parse_args()
    builds = {r['subject']:ROOT/r['build_directory'] for r in json.loads((BASE/'build_index.json').read_text())}
    out = BASE / ('startup_' + time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()))
    out.mkdir()
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    meta = dict(repeat=args.repeat, subjects=args.subjects, runs=[], restored=False,
                runner_sha256=digest(Path(__file__)), new_successful_sensor_samples=0,
                scope='Startup only. Absent/wrong devices and platform faults are retained; never counts as the read transaction or actual sensor sampling.')
    def save(): (out/'manifest.json').write_text(json.dumps(meta,indent=2)+'\n')
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            for name in args.subjects:
                build=builds[name]; verify_build(build)
                elf=build/'tfm_s.elf';fw=Firmware(elf)
                entry=fw.resolve(INIT[name]); image=IntelHex(str(build/'tfm_merged.hex'))
                if any(lo<0 or hi>0x100000 for lo,hi in image.segments()):
                    raise ValueError('Image outside application flash')
                client,size=symbol(build/'zephyr.elf','td_corpus_evidence')
                fault,fault_size=symbol(elf,'exception_info')
                if size!=80 or fault_size!=124: raise ValueError('Unexpected evidence layout')
                directory=out/name;directory.mkdir()
                commands=['h','loadfile '+str(build/'tfm_merged.hex')]
                for i,(lo,hi) in enumerate(image.segments()):
                    segment=directory/('segment-%d.bin'%i)
                    segment.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                    commands.append('verifybin %s %#x'%(segment,lo))
                if jlink(commands,directory/'flash.log').count('Verify successful.')!=len(image.segments()):
                    raise ValueError('Application image verification failed')
                spec={'functions':[INIT[name]]}
                selected,allowed,unresolved=make_scope(fw,spec)
                for repeat in range(1,args.repeat+1):
                    run=directory/('r%02d'%repeat);run.mkdir()
                    row=dict(subject=name,repeat=repeat,build=str(build.relative_to(ROOT)),
                             elf_sha256=digest(elf),init_entry=hex(entry),evidence_address=client,
                             result_class='not_classified',collection_complete=False)
                    p=pylink.JLink()
                    try:
                        p.open(serial_no=int(PROBE_SERIAL));p.set_tif(pylink.enums.JLinkInterfaces.SWD)
                        p.connect('NRF5340_XXAA_APP',speed=4000);p.exec_command('SetEnableMemCache = 0')
                        p.reset(halt=True);p.breakpoint_clear_all()
                        p.memory_write8(client,[0]*size);p.memory_write8(fault,[0]*fault_size)
                        row['evidence_epoch_cleared']=not any(p.memory_read8(client,size))
                        hw_breakpoint(p,entry);p.restart()
                        stopped=wait_halt(p,5)
                        if not stopped:p.halt()
                        row['init_entry_seen']=stopped and p.register_read(15)&~1==entry
                        row['entry_state']=state(p)
                        if row['init_entry_seen']:
                            caller=p.register_read(14)&~1
                            row['caller_return']=hex(caller)
                            if name=='mpu9250':
                                # The first write is intercepted before DMA/controller setup.
                                first=fw.resolve('replayer_i2c_write')
                                p.breakpoint_clear_all();hw_breakpoint(p,first);p.restart()
                                if not wait_halt(p,5) or p.register_read(15)&~1!=first:
                                    raise ValueError('Could not stop before first MPU configuration write')
                                if p.register_read(0)!=0x68: raise ValueError('Unexpected MPU address argument')
                                row['first_write_pre_stimulus']=state(p)
                                p.register_write(0,0x69)
                                row['address_stimulus']=dict(old=0x68,new=0x69,site=hex(first),
                                    kind='privileged_argument_stimulus_before_first_transfer')
                            p.breakpoint_clear_all();hw_breakpoint(p,caller)
                            # DHT and ordinary sensors are still at the first instruction.
                            start=time.monotonic();p.restart()
                            returned=wait_halt(p,8.0)
                            elapsed=time.monotonic()-start
                            if not returned:p.halt()
                            row['observation_seconds']=elapsed
                            row['post_observation']=state(p)
                            row['init_returned']=returned and p.register_read(15)&~1==caller
                            if row['init_returned']:
                                row['init_status']=signed(p.register_read(0))
                                row['result_class']='init_returned_without_establishing_correct_sensor'
                                if name == 'dht11':
                                    # The unchanged bootstrap also calls dht_read after
                                    # ignoring its init error. Observe it separately.
                                    read_entry=fw.resolve('dht_read')
                                    p.breakpoint_clear_all();hw_breakpoint(p,read_entry);p.restart()
                                    read_seen=wait_halt(p,5)
                                    row['bootstrap_read_entered']=read_seen and p.register_read(15)&~1==read_entry
                                    if row['bootstrap_read_entered']:
                                        row['bootstrap_read_entry_state']=state(p)
                                        row['bootstrap_output_addresses']=[p.register_read(1)&0xffffffff,p.register_read(2)&0xffffffff]
                                        read_caller=p.register_read(14)&~1
                                        p.breakpoint_clear_all();hw_breakpoint(p,read_caller);p.restart()
                                        done=wait_halt(p,8)
                                        if not done:p.halt()
                                        row['bootstrap_read_returned']=done and p.register_read(15)&~1==read_caller
                                        row['bootstrap_read_exit_state']=state(p)
                                        if row['bootstrap_read_returned']:
                                            row['bootstrap_read_status']=signed(p.register_read(0))
                                            row['bootstrap_output_hex']=[bytes(p.memory_read8(a,2)).hex() for a in row['bootstrap_output_addresses']]
                                    p.halt();p.breakpoint_clear_all();p.restart()
                                    deadline=time.monotonic()+10
                                    while time.monotonic()<deadline:
                                        words=p.memory_read32(client,12)
                                        if words[0]==0x45314350 and words[2]==1:break
                                        time.sleep(.02)
                                    row['client_ready_seen']=words[0]==0x45314350 and words[2]==1
                                    if row['client_ready_seen']:
                                        p.memory_write32(client+12,[1])
                                        deadline=time.monotonic()+10
                                        while time.monotonic()<deadline:
                                            words=p.memory_read32(client,12)
                                            if words[5]==0x434f4d50:break
                                            time.sleep(.02)
                                        row['client_completed']=words[5]==0x434f4d50
                                        row['client_words']=words
                                    p.halt()
                            elif returned:
                                row['result_class']='fault_or_unexpected_halt_during_init'
                            else:
                                row['result_class']='init_no_return_within_external_window'
                                # A selected native outcome; never a complete instruction trace.
                                owner=fw.owner(p.register_read(15)&~1)
                                if owner is not None and 'replayer_read32' in fw.functions[owner]['names']:
                                    owner=fw.owner(p.register_read(14)&~1)
                                sites=sorted({a for a,b in allowed if fw.owner(a)==owner})
                                if 0<len(sites)<=5:
                                    p.breakpoint_clear_all()
                                    for site in sites:hw_breakpoint(p,site)
                                    p.restart()
                                    if wait_halt(p,1):
                                        pc=p.register_read(15)&~1
                                        if pc in sites:
                                            before=state(p);p.breakpoint_clear_all();p.step()
                                            after=state(p);edge=(pc,after['pc']&~1)
                                            if edge not in allowed:raise ValueError('Witness outside static init scope')
                                            row['selected_native_branch']=dict(edge=[hex(x) for x in edge],
                                                function=fw.functions[owner]['names'],before=before,after=after)
                                    p.halt()
                        else:
                            row['result_class']='startup_did_not_reach_sensor_init'
                        p.halt();row['final_state']=state(p)
                        raw=bytes(p.memory_read8(client,size));(run/'client.bin').write_bytes(raw)
                        row['client_sha256']=digest(run/'client.bin')
                        fault_raw=bytes(p.memory_read8(fault,fault_size));(run/'fault.bin').write_bytes(fault_raw)
                        row['fault_sha256']=digest(run/'fault.bin')
                        row['saved_fault_words']=list(struct.unpack('<31I',fault_raw))
                        row['collection_complete']=True
                    except Exception as error:
                        row['error']=str(error)
                    finally:
                        p.close();(run/'result.json').write_text(json.dumps(row,indent=2)+'\n')
                        meta['runs'].append(dict(subject=name,repeat=repeat,result=str((run/'result.json').relative_to(ROOT)),
                            result_sha256=digest(run/'result.json'),collection_complete=row['collection_complete']))
                        save()
                    print(name,repeat,row['result_class'],row.get('error',''),flush=True)
                    if row.get('error'):raise RuntimeError(row['error'])
        except Exception as error:
            meta['error']=str(error);save()
        finally:
            text=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in text;save()
    print('Evidence: '+str(out),flush=True)
    return int('error' in meta or not meta['restored'])


if __name__=='__main__':raise SystemExit(main())
