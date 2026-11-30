#!/usr/bin/env python3
"""Execute the new capture service on nRF5340 with a SOFTWARE DVP fixture.

This proves real TF-M boot/IPC/CPU execution, not physical OV2640 input.
Application flash is freshly backed up, verified, and restored in finally.
"""
import argparse
import ctypes as C
import fcntl
import json
from pathlib import Path
import time
import pylink
from run_tfm_probe import ROOT,PROBE_SERIAL,IntelHex,backup_flash,digest,jlink
from run_original_mpu_nack import symbol
from run_e1_capture_host import Request,Reply,cases,decode,reference,fnv,request

class Evidence(C.Structure):
    _fields_=[(x,C.c_uint32) for x in ['magic','version','gate','done','round']]+[
        ('transport_status',C.c_int32)]+[(x,C.c_uint32) for x in ['output_length','clock_hz','elapsed_cycles']]+[
        ('request',Request),('reply',Reply),('output',C.c_uint8*8192)]

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build',required=True,type=Path)
    parser.add_argument('--out',required=True,type=Path)
    parser.add_argument('--repeat',type=int,choices=(1,3),default=3)
    args=parser.parse_args();build=args.build.resolve();out=args.out.resolve()
    manifest=json.loads((build/'build.json').read_text())
    if manifest['build_status']!='passed' or manifest['board']!='nrf5340dk/nrf5340/cpuapp/ns':
        raise ValueError('Expected completed nRF secure build')
    for name,row in manifest['binaries'].items():
        if digest(build/name)!=row['sha256']:raise ValueError('Changed build artifact '+name)
    image=IntelHex(str(build/'tfm_merged.hex'))
    if not image.segments() or any(lo<0 or hi>0x100000 for lo,hi in image.segments()):
        raise ValueError('Image outside application flash')
    address,size=symbol(build/'zephyr.elf','e1_capture_evidence')
    if size!=C.sizeof(Evidence):raise ValueError('Evidence ABI mismatch')
    out.mkdir(parents=True,exist_ok=False)
    meta=dict(evidence_class='physical_nRF_CPU_TFM_IPC_with_software_DVP_fixture',
        physical_camera=False,original_generator=False,build=str(build.relative_to(ROOT)),
        build_manifest_sha256=digest(build/'build.json'),image_sha256=digest(build/'tfm_merged.hex'),
        runner_sha256=digest(Path(__file__)),repeats=args.repeat,restored=False,rows=[])
    def save():(out/'manifest.json').write_text(json.dumps(meta,indent=2,sort_keys=True)+'\n')
    save()
    suite=[]
    for case in cases():
        suite.append(case)
        if case['expected_status']:
            suite.append(dict(name=case['name']+'_recovery',expected_status=0,
                request=request(profile=case['request']['profile'],seed=19)))
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            commands=['h','loadfile '+str(build/'tfm_merged.hex')]
            for i,(lo,hi) in enumerate(image.segments()):
                path=out/('segment-%d.bin'%i)
                path.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                commands.append('verifybin %s %#x'%(path,lo))
            if jlink(commands,out/'flash.log').count('Verify successful.')!=len(image.segments()):
                raise ValueError('Image verification failed')
            for repeat in range(1,args.repeat+1):
                p=pylink.JLink()
                try:
                    p.open(serial_no=int(PROBE_SERIAL));p.set_tif(pylink.enums.JLinkInterfaces.SWD)
                    p.connect('NRF5340_XXAA_APP',speed=4000);p.exec_command('SetEnableMemCache = 0')
                    p.reset(halt=True);p.breakpoint_clear_all();p.memory_write8(address,[0]*size);p.restart()
                    limit=time.monotonic()+10
                    while p.memory_read32(address,1)[0]!=0x45314342:
                        if time.monotonic()>limit:raise RuntimeError('TF-M client failed to start')
                        time.sleep(.02)
                    for index,case in enumerate(suite):
                        q=Request(**case['request'])
                        p.memory_write32(address+Evidence.done.offset,[0])
                        p.memory_write8(address+Evidence.request.offset,list(bytes(q)))
                        p.memory_write32(address+Evidence.gate.offset,[1])
                        limit=time.monotonic()+5
                        while p.memory_read32(address+Evidence.done.offset,1)[0]!=0x434f4d50:
                            if time.monotonic()>limit:raise RuntimeError('Capture service did not return: '+case['name'])
                            time.sleep(.005)
                        raw=bytes(p.memory_read8(address,size));state=Evidence.from_buffer_copy(raw)
                        path=out/('r%d_%03d_%s.bin'%(repeat,index,case['name']));path.write_bytes(raw)
                        row=dict(case,repeat=repeat,actual=decode(state.reply),
                            transport_status=state.transport_status,output_length=state.output_length,
                            clock_hz=state.clock_hz,elapsed_cycles=state.elapsed_cycles,
                            elapsed_us=state.elapsed_cycles*1000000.0/state.clock_hz,
                            evidence=path.name,evidence_sha256=digest(path))
                        good=(state.transport_status==0 and state.reply.capture.status==case['expected_status'] and
                            state.reply.guards_ok==1 and state.round==index+1 and
                            state.output_length==state.reply.capture.length)
                        if not state.reply.capture.status:
                            expected=reference((48,64)[q.profile],q.seed)
                            good &= bytes(state.output[:len(expected)])==expected and state.reply.hash==fnv(expected)
                            good &= bytes(state.output[len(expected):])==b'\xa5'*(8192-len(expected))
                            frame=out/('r%d_%03d.rgb565'%(repeat,index))
                            frame.write_bytes(bytes(state.output[:state.output_length]))
                            row['frame_sha256']=digest(frame)
                        else:good &= not state.output_length and bytes(state.output)==b'\xa5'*8192
                        row['passed']=bool(good);meta['rows'].append(row);save()
                        if not good:raise AssertionError('Board oracle failed: '+case['name'])
                    print('boot %d: %d service calls passed'%(repeat,len(suite)),flush=True)
                finally:p.close()
        except Exception as error:meta['error']=str(error);save()
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in log;save()
    print(json.dumps(dict(out=str(out),passed=sum(r['passed'] for r in meta['rows']),
                         restored=meta['restored'],error=meta.get('error'))),flush=True)
    return int('error' in meta or not meta['restored'])

if __name__=='__main__':raise SystemExit(main())
