#!/usr/bin/env python3
"""Full TF-M IPC and native CPU execution with generated MODEL MMIO inputs.

Original sensor/transport sources are retained. This is source-service
deployment with test interception, not the original recorder/generator route.
"""
import argparse
import ctypes as C
import fcntl
import json
from pathlib import Path
import struct
import time
import pylink
from run_tfm_probe import ROOT,PROBE_SERIAL,IntelHex,backup_flash,digest,jlink
from run_original_mpu_nack import symbol
from analyze_e1_sensor_simulation import decode,reference

class Reply(C.Structure):
    _fields_=[(x,C.c_int32) for x in ['harness_status','init_return','read_return']]+[
        (x,C.c_uint32) for x in ['events_consumed','event_count','phase','mismatch_address','expected_value','actual_value']]+[
        ('outputs',C.c_uint32*4),('lengths',C.c_uint32*4),('init_status',C.c_uint8*4),
        ('read_status',C.c_uint8*4),('data',C.c_uint8*16)]
class Evidence(C.Structure):
    _fields_=[(x,C.c_uint32) for x in ['magic','gate','done','round','program_size']]+[
        ('transport_status',C.c_int32)]+[(x,C.c_uint32) for x in ['clock_hz','elapsed_cycles','reply_size']]+[('reply',Reply)]
def unpack(reply):
    return {name:(list(getattr(reply,name)) if isinstance(getattr(reply,name),C.Array) else getattr(reply,name)) for name,_ in Reply._fields_}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build',action='append',required=True,help='subject=build_directory')
    parser.add_argument('--programs',required=True,type=Path);parser.add_argument('--out',required=True,type=Path)
    args=parser.parse_args();out=args.out.resolve();programs=args.programs.resolve()
    builds={k:Path(v).resolve() for k,v in (x.split('=',1) for x in args.build)}
    generation=json.loads((programs/'generation.json').read_text())
    for name,build in builds.items():
        m=json.loads((build/'build.json').read_text())
        if m['build_status']!='passed' or m['board']!='nrf5340dk/nrf5340/cpuapp/ns':raise ValueError('Unexpected build')
        for p,v in m['binaries'].items():
            if digest(build/p)!=v['sha256']:raise ValueError('Changed artifact')
        for p,v in m['sources'].items():
            if digest(build/'sources'/p)!=v:raise ValueError('Changed source snapshot')
    out.mkdir(parents=True,exist_ok=False)
    meta=dict(evidence_class='physical_nRF_CPU_TFM_IPC_with_model_MMIO_transcript',
        physical_sensor_validation=False,original_generator=False,restored=False,rows=[],
        generation_sha256=digest(programs/'generation.json'),runner_sha256=digest(Path(__file__)),
        builds={k:dict(directory=str(v.relative_to(ROOT)),manifest_sha256=digest(v/'build.json')) for k,v in builds.items()},
        limitations=generation['limitations']+['PSA writes inside archived callbacks captured by a test shim; extension entry uses real IPC.',
            'printf/puts suppressed; old startup manager/SPU debug routine not executed.',
            'MPL3115A2 output bytes 4 and 5 contain an uninitialized status/padding; compare separately.'])
    def save():(out/'manifest.json').write_text(json.dumps(meta,indent=2,sort_keys=True)+'\n')
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            for name,build in builds.items():
                address,size=symbol(build/'zephyr.elf','e1_sensor_evidence')
                program_address,program_size=symbol(build/'zephyr.elf','e1_sensor_program')
                if size!=C.sizeof(Evidence) or program_size!=150000:raise ValueError('ABI mismatch')
                image=IntelHex(str(build/'tfm_merged.hex'))
                if any(lo<0 or hi>0x100000 for lo,hi in image.segments()):raise ValueError('Flash range invalid')
                directory=out/name;directory.mkdir();commands=['h','loadfile '+str(build/'tfm_merged.hex')]
                for i,(lo,hi) in enumerate(image.segments()):
                    p=directory/('segment-%d.bin'%i);p.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                    commands.append('verifybin %s %#x'%(p,lo))
                if jlink(commands,directory/'flash.log').count('Verify successful.')!=len(image.segments()):raise ValueError('Flash verification')
                suite=[dict(r) for r in generation['cases'] if r['subject']==name]
                normal=next(r for r in suite if r['case']['label']=='normal_v0')
                # State not represented by the supplied normal transcript: alter
                # its next expected MMIO address, then prove same-service recovery.
                altered=dict(normal,mutation='unexpected_mmio',expected_harness_status=-74)
                altered['case']=dict(normal['case'],label='unexpected_mmio')
                suite += [altered,dict(normal,case=dict(normal['case'],label='after_unexpected_recovery'))]
                p=pylink.JLink()
                try:
                    p.open(serial_no=int(PROBE_SERIAL));p.set_tif(pylink.enums.JLinkInterfaces.SWD)
                    p.connect('NRF5340_XXAA_APP',speed=4000);p.exec_command('SetEnableMemCache = 0')
                    p.reset(halt=True);p.breakpoint_clear_all();p.memory_write8(address,[0]*size);p.restart()
                    deadline=time.monotonic()+10
                    while p.memory_read32(address,1)[0]!=0x45315342:
                        if time.monotonic()>deadline:raise RuntimeError('Service bootstrap timeout')
                        time.sleep(.02)
                    for index,case in enumerate(suite):
                        program=bytearray((programs/case['program']).read_bytes())
                        if digest(programs/case['program'])!=case['program_sha256']:raise ValueError('Changed program')
                        if case.get('mutation'):
                            # The first dictionary entry changes, while the program
                            # remains well-formed. Do not alter the archived program.
                            addr0=struct.unpack_from('<I',program,24)[0]
                            struct.pack_into('<I',program,24,addr0^4)
                        p.memory_write8(program_address,list(program))
                        p.memory_write32(address+Evidence.program_size.offset,[len(program)])
                        p.memory_write32(address+Evidence.done.offset,[0]);p.memory_write32(address+Evidence.gate.offset,[1])
                        deadline=time.monotonic()+10
                        while p.memory_read32(address+Evidence.done.offset,1)[0]!=0x434f4d50:
                            if time.monotonic()>deadline:raise RuntimeError('Service did not return: '+case['case']['label'])
                            time.sleep(.005)
                        raw=bytes(p.memory_read8(address,size));e=Evidence.from_buffer_copy(raw);r=e.reply
                        target=directory/('%02d_%s.bin'%(index,case['case']['label']));target.write_bytes(raw)
                        row=dict(subject=name,case=case['case'],mutation=case.get('mutation'),
                            program=case['program'],program_sha256=case['program_sha256'],
                            actual_program_sha256=__import__('hashlib').sha256(program).hexdigest(),
                            source=case['source'],source_sha256=case['source_sha256'],
                            evidence=str(target.relative_to(out)),evidence_sha256=digest(target),
                            transport_status=e.transport_status,reply=unpack(r),elapsed_cycles=e.elapsed_cycles,
                            clock_hz=e.clock_hz,elapsed_us=e.elapsed_cycles*1000000.0/e.clock_hz)
                        good=(e.transport_status==0 and e.reply_size==C.sizeof(Reply) and
                              r.harness_status==case['expected_harness_status'] and e.round==index+1)
                        if not case.get('mutation'):
                            good &= r.events_consumed==case['event_count']
                            compares=[]; payloads_match=True
                            for call in case['source_calls']:
                                if call['phase']=='setup':continue
                                phase=call['phase']; observed_return=r.init_return if phase=='init' else r.read_return
                                if call['returned']:good &= observed_return==call['return_value']
                                for output in call['outputs']:
                                    expected=bytes.fromhex(output['payload_hex']);idx=output['index'];slot=(2 if phase=='read' else 0)+idx
                                    observed=bytes(r.init_status if phase=='init' else r.read_status if idx==0 else r.data)[:len(expected)]
                                    ignored=[4,5] if name=='mpl3115a2' and idx==1 else []
                                    matched=(r.outputs[slot]==1 and r.lengths[slot]==len(expected) and all(a==b for i,(a,b) in enumerate(zip(expected,observed)) if i not in ignored))
                                    # Preserve data discrepancies instead of aborting
                                    # the remaining experiment matrix. In particular,
                                    # a rejected short DMA can leave the caller's local
                                    # sensor buffer uninitialized in the archived code.
                                    payloads_match &= matched
                                    good &= r.outputs[slot]==1 and r.lengths[slot]==len(expected)
                                    compares.append(dict(phase=phase,index=idx,expected=expected.hex(),observed=observed.hex(),
                                        ignored_uninitialized_bytes=ignored,defined_bytes_match=bool(matched),all_bytes_match=expected==observed))
                            row['source_output_comparisons']=compares
                            row['defined_output_matches_prior_model']=bool(payloads_match)
                            row['short_DMA_uninitialized_caller_buffer']=case['case']['kind']=='short_data'
                            if r.lengths[3] and r.lengths[3]==dict(mpu9250=12,mma845x=6,mpl3115a2=8,mag3110=6,dht11=4)[name]:
                                row['observed_fields']=decode(name,bytes(r.data[:r.lengths[3]]).hex())
                                row['reference_fields']=reference(name,case['case']['vector'])
                                row['functional_oracle_match']=row['observed_fields']==row['reference_fields']
                        row['protocol_and_return_shape_match']=bool(good);meta['rows'].append(row);save()
                        print(name,case['case']['label'],r.harness_status,'match',bool(good),flush=True)
                        if not good:raise AssertionError('Transcript/source mismatch; evidence retained')
                finally:p.close()
        except Exception as error:meta['error']=str(error);save()
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in log;save()
    print(json.dumps(dict(calls=len(meta['rows']),restored=meta['restored'],error=meta.get('error'))),flush=True)
    return int('error' in meta or not meta['restored'])

if __name__=='__main__':raise SystemExit(main())
