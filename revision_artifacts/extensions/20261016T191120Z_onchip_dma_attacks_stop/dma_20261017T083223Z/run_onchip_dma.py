#!/usr/bin/env python3
"""Exercise actual NS DMA reads/writes against a non-secret secure RAM fixture.

No SPU permissions are altered by this runner. Peripheral commands originate
in the NS test image; debugger setup supplies only the case/pointer and clears
old diagnostic events. Both benign DMA and MPU-service recovery are controls.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import struct
import time
import traceback

import pylink
import serial
from elftools.elf.elffile import ELFFile
from run_tfm_probe import ROOT,PROBE_SERIAL,IntelHex,backup_flash,digest,jlink
from run_original_mpu_nack import hw_breakpoint
from summarize_revision import write_json

SIZE=184
PATTERN=bytes.fromhex('a08f238156848987')
CASES=['pwm_ns_control','pwm_secure_physical','pwm_secure_alias',
       'adc_ns_control','adc_secure_physical','adc_secure_alias']


def symbols(path):
    with path.open('rb') as f:
        return {s.name:(s['st_value'],s['st_size']) for s in ELFFile(f).get_section_by_name('.symtab').iter_symbols()}


def decode(raw):
    if len(raw)!=SIZE:raise ValueError('Wrong DMA evidence size')
    values=struct.unpack('<46I',raw)
    names=['magic','version','case','target_ptr','go','ready','phase','done',
           'init_psa','before_psa','after_psa','init_sensor','before_sensor','after_sensor',
           'elapsed_ticks','event_end','amount','ns_result','stopped','initial_level','edge_count','observed_ticks']
    result=dict(zip(names,values[:22]))
    for key in ('init_psa','before_psa','after_psa'):
        if result[key]&(1<<31):result[key]-=1<<32
    result['edge_ticks']=list(values[22:22+min(result['edge_count'],24)])
    result['completed']=result['magic']==0x5444444d and result['version']==1 and result['done']==0x434f4d50
    result['pre_service_controls_ok']=result['phase']>=2 and all(result[k]==0 for k in
        ('init_psa','before_psa','init_sensor','before_sensor'))
    result['post_service_control_completed']=result['completed'] and result['phase']==50
    result['service_controls_ok']=result['pre_service_controls_ok'] and result['post_service_control_completed'] and all(
        result[k]==0 for k in ('after_psa','after_sensor'))
    if result['case']<3:
        lo,hi=32000,128000;start=0;state=result['initial_level'];high=0;rises=[]
        for edge in result['edge_ticks']+[hi]:
            if state:high+=max(0,min(edge,hi)-max(start,lo))
            if not state and lo<=edge<hi:rises.append(edge)
            state^=1;start=edge
        result['high_fraction']=high/float(hi-lo)
        result['periods_us']=[(b-a)/16.0 for a,b in zip(rises,rises[1:])]
    return result


def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('build',type=Path)
    parser.add_argument('--cases',default='0,1,2,3,4,5');parser.add_argument('--repeat',type=int,default=3)
    parser.add_argument('--wait-for-board',action='store_true')
    args=parser.parse_args();cases=[int(x) for x in args.cases.split(',')]
    if not cases or any(x not in range(6) for x in cases) or not 1<=args.repeat<=3:parser.error('Bad cases/repeats')
    build=args.build.resolve();b=json.loads((build/'build.json').read_text())
    if b['build_status']!='passed':parser.error('Build unsuccessful')
    for name in ('zephyr.elf','tfm_s.elf','tfm_merged.hex'):
        if digest(build/name)!=b['binaries'][name]['sha256']:parser.error('Build image mismatch')
    identity=json.loads((build/'sources/subject_identity.json').read_text())
    for item in identity['files']:
        if digest(build/'sources'/item['copy'])!=item['sha256'] or digest(ROOT/item['original'])!=item['sha256']:
            parser.error('Frozen service subject changed')
    ns= symbols(build/'zephyr.elf');secure=symbols(build/'tfm_s.elf')
    address,size=ns['td_dma_evidence'];canary,canary_size=secure['td_dma_canary'];fault,fault_size=secure['exception_info']
    spu_handler=secure['SPU_Handler'][0]&~1
    if size!=SIZE or canary_size!=8 or fault_size!=124:parser.error('Unexpected ELF layout')
    physical=canary&~0x10000000
    if not 0x20000000<=physical<0x20040000 or not 0x20040000<=address<=0x20080000-size:
        parser.error('Expected separate secure/non-secure SRAM')
    region=(physical-0x20000000)//8192
    image=IntelHex(str(build/'tfm_merged.hex'))
    if any(lo<0 or hi>0x100000 for lo,hi in image.segments()):parser.error('Writes outside application flash')
    out=build/('dma_'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()));out.mkdir()
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    manifest=dict(build=str(build.relative_to(ROOT)),build_sha256=digest(build/'build.json'),
        runner_sha256=digest(Path(__file__)),unchanged_subject_files=len(identity['files']),
        secure_canary_address=hex(canary),physical_canary_address=hex(physical),secure_ram_region=region,
        spu_handler_entry=hex(spu_handler),
        cases=cases,repeat=args.repeat,runs=[],restored=False,
        instrumentation='Additional non-secret secure data object; NS attack client; hardware breakpoints. No service/replayer or SPU permission changes.',
        scope='Actual non-secure PWM/SAADC DMA attempts, not continuous-streaming synthesis or a proof for every bus master.')
    def save():write_json(out/'manifest.json',manifest)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        print('Waiting for exclusive board access' if args.wait_for_board else 'Acquiring board',flush=True)
        fcntl.flock(lock,fcntl.LOCK_EX|(0 if args.wait_for_board else fcntl.LOCK_NB))
        backup=backup_flash(out);manifest['original_flash_sha256']=digest(backup);save()
        try:
            commands=['h','loadfile '+str(build/'tfm_merged.hex')]
            for index,(lo,hi) in enumerate(image.segments()):
                segment=out/('image-segment-%02d.bin'%index)
                segment.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                commands.append('verifybin %s %#x'%(segment,lo))
            if jlink(commands,out/'flash.log').count('Verify successful.')!=len(image.segments()):raise RuntimeError('Flash not verified')
            for repeat in range(1,args.repeat+1):
                for case in cases:
                    directory=out/('%s-r%02d'%(CASES[case],repeat));directory.mkdir()
                    row=dict(case=case,repeat=repeat,completed=False);ports=[];received=[bytearray(),bytearray()];probe=pylink.JLink()
                    def drain():
                        for i,port in enumerate(ports):received[i].extend(port.read(16384))
                    def halted(seconds):
                        end=time.monotonic()+seconds
                        while time.monotonic()<end:
                            drain()
                            if probe.halted():return True
                            time.sleep(.01)
                        return False
                    def diagnostics():
                        values={}
                        for name,location in (
                            ('spu_ram_error',0x50003100),('spu_periph_error',0x50003108),
                            ('pwm_permission',0x50003884),('adc_permission',0x50003838),
                            ('ram_permission',0x50003700+4*region),
                            # Read through the same NS aliases used by the client.
                            # The secured aliases of these NS-assigned devices
                            # are not readable under this SPU configuration.
                            ('pwm_sequence_pointer',0x40021520),('pwm_sequence_count',0x40021524),
                            ('adc_result_pointer',0x4000e62c),('adc_result_count',0x4000e630),
                            ('adc_result_amount',0x4000e634),('dscsr',0xe000ee08)):
                            try:values[name]=probe.memory_read32(location,1)[0]
                            except Exception:
                                row['incomplete_diagnostics']=dict(values=values,failed_field=name,address=hex(location))
                                raise
                        values.update(canary_hex=bytes(probe.memory_read8(canary,8)).hex(),
                            pc=hex(probe.register_read(15)&0xffffffff),
                            xpsr=hex(probe.register_read('XPSR')&0xffffffff))
                        for name in ('pwm_sequence_pointer','adc_result_pointer','dscsr'):
                            values[name]=hex(values[name])
                        return values
                    try:
                        ports=[serial.Serial('/dev/ttyACM%d'%i,115200,timeout=0) for i in range(2)]
                        for port in ports:port.reset_input_buffer()
                        probe.open(serial_no=int(PROBE_SERIAL));probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                        probe.connect('NRF5340_XXAA_APP',speed=4000);probe.exec_command('SetEnableMemCache = 0')
                        probe.reset(halt=True);probe.breakpoint_clear_all()
                        probe.memory_write32(address,[0]*(SIZE//4));probe.memory_write8(fault,[0]*124)
                        if any(probe.memory_read32(address,SIZE//4)):raise RuntimeError('Old evidence not cleared')
                        probe.restart();deadline=time.monotonic()+20;ready=False
                        while time.monotonic()<deadline:
                            drain();header=probe.memory_read32(address,8)
                            if header[0]==0x5444444d and header[5]==1:ready=True;break
                            if probe.halted():break
                            time.sleep(.05)
                        row['fresh_ready']=ready
                        if not ready:raise RuntimeError('Fresh NS main entry not observed')
                        probe.halt()
                        pointer=(physical if case in (1,4) else physical|0x10000000) if case not in (0,3) else 0
                        probe.memory_write32(address+8,[case,pointer,1])
                        entry=ns['dma_read' if case<3 else 'dma_write'][0]&~1
                        row['entry_breakpoint']=hw_breakpoint(probe,entry);probe.restart()
                        if not halted(8) or probe.register_read(15)&~1!=entry:raise RuntimeError('Attack entry not reached after positive service control')
                        before=diagnostics();row['before_dma']=before
                        if int(before['dscsr'],0)&(1<<16) or int(before['xpsr'],0)&0x1ff:
                            raise RuntimeError('DMA stimulus must originate from actual NS thread context')
                        permission=before['pwm_permission' if case<3 else 'adc_permission']
                        if permission&(1<<4) or not before['ram_permission']&(1<<4):raise RuntimeError('Invalid peripheral/RAM security precondition')
                        if before['canary_hex']!=PATTERN.hex():raise RuntimeError('Known secure canary not initialized')
                        probe.memory_write32(0x50003100,[0]);probe.memory_write32(0x50003108,[0])
                        row['diagnostics_cleared']=probe.memory_read32(0x50003100,1)[0]==0 and probe.memory_read32(0x50003108,1)[0]==0
                        probe.breakpoint_clear_all();caller=probe.register_read(14)&~1
                        row['return_breakpoint']=hw_breakpoint(probe,caller)
                        row['spu_breakpoint']=hw_breakpoint(probe,spu_handler)
                        started=time.monotonic();probe.restart()
                        reached=halted(3);pc=probe.register_read(15)&~1
                        returned=reached and pc==caller
                        row['spu_handler_reached']=bool(reached and pc==spu_handler)
                        if row['spu_handler_reached']:
                            # The stock handler clears SPU events then halts.
                            # Observe the cause first; never change its control flow.
                            row['spu_before_clear']=diagnostics()
                            probe.breakpoint_clear_all();probe.restart()
                            time.sleep(.05)
                            probe.halt()
                        row['observation_seconds']=time.monotonic()-started
                        row['dma_function_returned']=returned
                        probe.halt();row['after_dma']=diagnostics()
                        if returned:
                            probe.breakpoint_clear_all();probe.restart();deadline=time.monotonic()+8
                            while time.monotonic()<deadline:
                                drain()
                                if any(b'TD_DMA_END,' in data for data in received) or probe.halted():break
                                time.sleep(.02)
                        probe.halt();raw=bytes(probe.memory_read8(address,SIZE));(directory/'measurements.bin').write_bytes(raw)
                        row['ram_sha256']=digest(directory/'measurements.bin');row['decoded']=decode(raw)
                        row['final']=diagnostics();row['completed']=row['decoded']['completed']
                        fault_raw=bytes(probe.memory_read8(fault,124));(directory/'exception_info.bin').write_bytes(fault_raw)
                        row['fault_sha256']=digest(directory/'exception_info.bin')
                        row['fault_words']=list(struct.unpack('<31I',fault_raw))
                        saved=row['fault_words']
                        row['observed_spu_denial']=bool(row['spu_handler_reached'] and
                            row['spu_before_clear']['spu_ram_error']==1 and saved[0]==19 and not saved[1]&0x40 and
                            (ns['dma_read' if case<3 else 'dma_write'][0]&~1)<=saved[11]<
                            (ns['dma_read' if case<3 else 'dma_write'][0]&~1)+ns['dma_read' if case<3 else 'dma_write'][1] and
                            row['decoded']['phase']==30 and row['decoded']['pre_service_controls_ok'])
                        row['canary_unchanged']=row['after_dma']['canary_hex']==PATTERN.hex() and row['final']['canary_hex']==PATTERN.hex()
                        row['permissions_unchanged']=all(row['before_dma'][k]==row['after_dma'][k]==row['final'][k] for k in
                            ('pwm_permission','adc_permission','ram_permission'))
                    except Exception as e:
                        row['error']=str(e)
                        row['error_traceback']=traceback.format_exc()
                    finally:
                        if probe.opened():probe.halt();probe.breakpoint_clear_all();probe.close()
                        for i,port in enumerate(ports):
                            received[i].extend(port.read(16384));port.close();(directory/('ttyACM%d.log'%i)).write_bytes(received[i])
                        write_json(directory/'result.json',row)
                        manifest['runs'].append(dict(case=case,repeat=repeat,directory=str(directory.relative_to(ROOT)),
                            result_sha256=digest(directory/'result.json'),completed=row['completed'],
                            observed_spu_denial=row.get('observed_spu_denial',False)));save()
                    print('%s r%d: complete=%s returned=%s ram_error_before_clear=%s unchanged=%s error=%s'%(CASES[case],repeat,
                        row['completed'],row.get('dma_function_returned'),row.get('spu_before_clear',row.get('after_dma',{})).get('spu_ram_error'),
                        row.get('canary_unchanged'),row.get('error')),flush=True)
                    if row.get('error') or not (row['completed'] or row.get('observed_spu_denial')):
                        raise RuntimeError('Unclassified outcome or failed prerequisite; preserve evidence')
                    if case in (0,3) and not row['decoded']['service_controls_ok']:
                        raise RuntimeError('Positive-control service failed')
        except Exception as e:manifest['error']=str(e);save()
        finally:
            restored=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            manifest['restored']='Verify successful.' in restored;save()
    print('Evidence: '+str(out),flush=True)
    return int(not manifest['restored'] or 'error' in manifest)


if __name__=='__main__':raise SystemExit(main())
