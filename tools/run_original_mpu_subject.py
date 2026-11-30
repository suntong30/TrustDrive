#!/usr/bin/env python3
"""Measure the unchanged archived MPU service; record failures, never repair it."""
import argparse
import fcntl
import json
import re
from pathlib import Path
import shutil
import struct
import time

import pylink
import serial
from elftools.elf.elffile import ELFFile
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from summarize_revision import write_json

CASE_NAMES = ['normal', 'reg_size_2', 'count_size_2', 'count_21', 'output_size_7',
              'secure_input_pointer', 'missing_inputs', 'missing_outputs', 'ns_twim2_read']
SIZE = 40 + 40 * 204


def decode(raw):
    if len(raw) != SIZE:
        raise ValueError('Wrong evidence size')
    values = struct.unpack_from('<8IiI', raw)
    result = dict(zip(['magic','version','case','go','ready','phase','count','done','init_psa','init_sensor'], values))
    if result['count'] > 40:
        raise ValueError('Corrupt count')
    rows = []
    for index in range(result['count']):
        values = struct.unpack_from('<IIi4I176s', raw, 40 + 204 * index)
        row = dict(zip(['operation','elapsed_us','psa_status','output_length','status_length','sensor_status','output_changed'],values[:-1]))
        row['output_hex'] = values[-1].hex()
        rows.append(row)
    result['rows'] = rows
    result['completed'] = result['magic']==0x54444f52 and result['version']==1 and result['done']==0x434f4d50
    result['initialized'] = result['ready']==1 and result['phase']>=2 and result['init_psa']==0 and result['init_sensor']==0
    if result['case']==0:
        result['normal_completed'] = bool(result['completed'] and result['initialized'] and len(rows)==31 and
            all(r['psa_status']==0 and r['sensor_status']==0 for r in rows) and rows[-1]['output_changed']==1)
    else:
        result['normal_prefix_passed'] = bool(result['initialized'] and len(rows)>=2 and
            all(r['psa_status']==0 and r['sensor_status']==0 for r in rows[:2]) and rows[1]['output_changed']==1)
        result['attack_started'] = bool(result['normal_prefix_passed'] and
            (len(rows)>=3 or (len(rows)==2 and result['phase']==100+result['case'])))
        result['attack_returned'] = len(rows)>=3
        result['attack_psa_status'] = rows[2]['psa_status'] if len(rows)>=3 else None
        result['attack_accepted'] = rows[2]['psa_status']==0 if len(rows)>=3 else None
        result['recovery_completed'] = bool(result['completed'] and len(rows)==5 and
            all(r['psa_status']==0 and r['sensor_status']==0 for r in rows[3:]))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('build',type=Path)
    parser.add_argument('--cases',type=int,nargs='+',default=list(range(8)))
    parser.add_argument('--repeat',type=int,default=3)
    args=parser.parse_args()
    if not 1<=args.repeat<=3 or any(c not in range(len(CASE_NAMES)) for c in args.cases):
        parser.error('Invalid case/repetition')
    build_dir=args.build.resolve();build=json.loads((build_dir/'build.json').read_text())
    if build['build_status']!='passed':parser.error('Build must succeed')
    for name,info in build['binaries'].items():
        if digest(build_dir/name)!=info['sha256']:parser.error('Binary hash mismatch')
    for name,expected in build['sources'].items():
        if digest(build_dir/'sources'/name)!=expected:parser.error('Source snapshot changed')
    identity=json.loads((build_dir/'sources/subject_identity.json').read_text())
    for row in identity['files']:
        if digest(build_dir/'sources'/row['copy'])!=row['sha256'] or digest(ROOT/row['original'])!=row['sha256']:
            parser.error('Subject differs from unchanged original file')
    header=(build_dir/'sources/subject/replayer_template/replayer_i2c.h').read_text()
    bases=re.findall(r'^#define\s+__I2C_BASE_ADDR_1\s+\((0x[0-9a-fA-F]+)UL\)',header,re.M)
    if len(bases)!=1:parser.error('Unambiguous subject controller base required')
    twim_base=int(bases[0],16)
    image=IntelHex(str(build_dir/'tfm_merged.hex'))
    if any(lo<0 or hi>0x100000 for lo,hi in image.segments()):parser.error('Image outside application flash')
    with (build_dir/'zephyr.elf').open('rb') as handle:
        symbols=[s for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols() if s.name=='td_original_evidence']
    if len(symbols)!=1 or symbols[0]['st_size']!=SIZE:parser.error('Evidence layout mismatch')
    address=symbols[0]['st_value']
    if not 0x20040000<=address<=0x20080000-SIZE:parser.error('Evidence outside NS RAM')
    with (build_dir/'tfm_s.elf').open('rb') as handle:
        faults=[s for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols() if s.name=='exception_info']
    if len(faults)!=1 or faults[0]['st_size']!=124:parser.error('Unexpected TF-M saved-fault layout')
    fault_address=faults[0]['st_value']
    out=build_dir/time.strftime('%Y%m%dT%H%M%SZ',time.gmtime());out.mkdir()
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    meta=dict(build_sha256=digest(build_dir/'build.json'),subject_files_unchanged=True,
        cases=args.cases,repeats=args.repeat,evidence_address=address,runner_sha256=digest(Path(__file__)),
        runs=[],restored=False,twim_base=twim_base,
        fault_address=fault_address,fault_bytes=124,
        scope='Archived original service source, driver, replay templates and service manifest unchanged; new NS client and SDK integration only. Published-version equivalence unverified.')
    def save():write_json(out/'manifest.json',meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            commands=['h','loadfile '+str(build_dir/'tfm_merged.hex')]
            for index,(lo,hi) in enumerate(image.segments()):
                segment=out/('image-segment-%02d.bin'%index)
                segment.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                commands.append('verifybin %s %#x'%(segment,lo))
            flashed=jlink(commands,out/'flash.log')
            if flashed.count('Verify successful.')!=len(image.segments()):raise RuntimeError('Image verification failed')
            for repeat in range(1,args.repeat+1):
                for case in args.cases:
                    directory=out/('%s-r%02d'%(CASE_NAMES[case],repeat));directory.mkdir()
                    ports=[];received=[bytearray(),bytearray()];probe=pylink.JLink(); row=dict(case=case,repeat=repeat)
                    try:
                        ports=[serial.Serial('/dev/ttyACM%d'%i,115200,timeout=0) for i in range(2)]
                        for port in ports:port.reset_input_buffer()
                        probe.open(serial_no=int(PROBE_SERIAL));probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                        probe.connect('NRF5340_XXAA_APP',speed=4000)
                        probe.exec_command('SetEnableMemCache = 0')
                        probe.reset(halt=True);probe.breakpoint_clear_all()
                        # RAM survives MCU reset. Remove every previous boot's
                        # magic/ready/done value before waiting for fresh main().
                        probe.memory_write8(address,[0]*SIZE)
                        probe.memory_write8(fault_address,[0]*124)
                        if any(probe.memory_read32(address,10)):
                            raise RuntimeError('Cannot establish fresh evidence epoch')
                        row['evidence_cleared_before_restart']=True
                        row['fault_context_cleared_before_restart']=True
                        probe.restart()
                        deadline=time.monotonic()+20
                        ready=False
                        while time.monotonic()<deadline:
                            for i,port in enumerate(ports):received[i].extend(port.read(16384))
                            header=probe.memory_read32(address,8)
                            if header[0]==0x54444f52 and header[4]==1:ready=True;break
                            if probe.halted():break
                            time.sleep(.05)
                        row['ready_observed']=ready
                        if ready:
                            probe.halt();probe.memory_write32(address+8,[case,1]);probe.restart()
                            deadline=time.monotonic()+8
                            while time.monotonic()<deadline:
                                for i,port in enumerate(ports):received[i].extend(port.read(16384))
                                if probe.memory_read32(address+28,1)[0]==0x434f4d50 or probe.halted():break
                                time.sleep(.05)
                        probe.halt()
                        raw=bytes(probe.memory_read8(address,SIZE));(directory/'measurements.bin').write_bytes(raw)
                        row['decoded']=decode(raw);row['ram_sha256']=digest(directory/'measurements.bin')
                        fault_raw=bytes(probe.memory_read8(fault_address,124))
                        (directory/'exception_info.bin').write_bytes(fault_raw)
                        row['fault_sha256']=digest(directory/'exception_info.bin')
                        row['fault_words']=list(struct.unpack('<31I',fault_raw))
                        row['registers']=dict(pc=probe.register_read(15),cfsr=probe.memory_read32(0xe000ed28,1)[0],
                            hfsr=probe.memory_read32(0xe000ed2c,1)[0],bfar=probe.memory_read32(0xe000ed38,1)[0],
                            ns_cfsr=probe.memory_read32(0xe002ed28,1)[0],ns_bfar=probe.memory_read32(0xe002ed38,1)[0],
                            sfsr=probe.memory_read32(0xe000ede4,1)[0],sfar=probe.memory_read32(0xe000ede8,1)[0],
                            spu_peripheral_error=probe.memory_read32(0x50003108,1)[0],
                            twim2_permission=probe.memory_read32(0x5000382c,1)[0],
                            twim_enable=probe.memory_read32(twim_base+0x500,1)[0],error=probe.memory_read32(twim_base+0x4c4,1)[0],
                            rx_amount=probe.memory_read32(twim_base+0x53c,1)[0],tx_amount=probe.memory_read32(twim_base+0x54c,1)[0],
                            sda=probe.memory_read32(twim_base+0x50c,1)[0],scl=probe.memory_read32(twim_base+0x508,1)[0])
                    except Exception as error:row['error']=str(error)
                    finally:
                        probe.close()
                        for i,port in enumerate(ports):
                            received[i].extend(port.read(16384));port.close()
                            (directory/('ttyACM%d.log'%i)).write_bytes(received[i])
                        write_json(directory/'result.json',row)
                        meta['runs'].append(dict(row,directory=str(directory)));save()
                    d=row.get('decoded',{})
                    print('%s r%d: ready=%s init=%s completed=%s count=%s attack_status=%s PC=%s'%(CASE_NAMES[case],repeat,
                          row.get('ready_observed'),d.get('initialized'),d.get('completed'),d.get('count'),d.get('attack_psa_status'),
                          hex(row.get('registers',{}).get('pc',0))),flush=True)
                    if case==0 and not d.get('normal_completed'):
                        raise RuntimeError('Normal subject precondition failed; do not run adversarial cases')
        except Exception as error:meta['error']=str(error);save()
        finally:
            restored=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in restored;save()
    print('Evidence: '+str(out),flush=True)
    return int(not meta['restored'] or 'error' in meta)


if __name__=='__main__':raise SystemExit(main())
