#!/usr/bin/env python3
"""Paired native/TF-M measurements on the MCU with identical modeled inputs.

The archived source bugs are observations, not exclusions. Times include fixture
interpretation and are not device sampling times. Fresh flash backup/restoration.
"""
import argparse
import ctypes as C
import fcntl
import json
from pathlib import Path
import time
import pylink
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from run_original_mpu_nack import symbol
from run_e1_sensor_service_board import Evidence as Sensor, unpack
from analyze_e1_sensor_simulation import decode as sensor_decode, reference as sensor_reference
from run_e1_capture_board import Evidence as Camera
from run_e1_capture_host import Request, cases, request, decode, reference, fnv


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--config',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args(); cfg=json.loads(a.config.read_text()); out=a.out.resolve()
    out.mkdir(parents=True,exist_ok=False)
    programs=ROOT/'revision_artifacts/e1_sensor_service_bridge_20261017/programs_v1'
    generation=json.loads((programs/'generation.json').read_text())
    meta=dict(evidence_class='MCU_native_and_TFM_with_modeled_peripheral_inputs',
        physical_sensor=False,original_generator=False,runner_sha256=digest(Path(__file__)),
        config=cfg,config_sha256=digest(a.config),rows=[],restored=False,
        measurement='Per-call CPU time includes fixture/interpreter, init and read for sensors. 32768 Hz clock; boot is replicate unit; warm resets.',
        correctness='Protocol/return checks and independent functional oracle reported separately; known bad outputs retained.')
    def save():(out/'manifest.json').write_text(json.dumps(meta,indent=2,sort_keys=True)+'\n')
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            for item in cfg:
                name,variant=item['subject'],item['variant'];build=ROOT/item['build']
                bm=json.loads((build/'build.json').read_text())
                assert bm['build_status']=='passed'
                for path,row in bm['binaries'].items():assert digest(build/path)==row['sha256']
                for path,sha in bm['sources'].items():assert digest(build/'sources'/path)==sha
                secure=variant=='secure'; imagefile=build/('tfm_merged.hex' if secure else 'zephyr.hex')
                image=IntelHex(str(imagefile));assert image.segments() and all(0<=lo<hi<=0x100000 for lo,hi in image.segments())
                directory=out/(name+'_'+variant);directory.mkdir()
                commands=['h','loadfile '+str(imagefile)]
                for i,(lo,hi) in enumerate(image.segments()):
                    seg=directory/('segment%d.bin'%i);seg.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes())
                    commands.append('verifybin %s %#x'%(seg,lo))
                assert jlink(commands,directory/'flash.log').count('Verify successful.')==len(image.segments())
                is_camera=name=='camera'; E=Camera if is_camera else Sensor
                addr,size=symbol(build/'zephyr.elf','e1_capture_evidence' if is_camera else 'e1_sensor_evidence')
                assert size==C.sizeof(E)
                if is_camera:
                    suite=[dict(c,measurement=False) for c in cases()]
                    for profile in (0,1):
                        suite.extend(dict(name='roi%d_nominal'%((48,64)[profile]),request=request(profile=profile),expected_status=0,measurement=True) for _ in range(30))
                else:
                    pa,ps=symbol(build/'zephyr.elf','e1_sensor_program');assert ps==150000
                    suite=[dict(c,measurement=False) for c in generation['cases'] if c['subject']==name]
                    suite.extend(dict(c,measurement=True) for c in generation['cases'] if c['subject']==name and c['case']['label'].startswith('normal_v') for _ in range(10))
                for repeat in range(1,4):
                    probe=pylink.JLink()
                    try:
                        probe.open(serial_no=int(PROBE_SERIAL));probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                        probe.connect('NRF5340_XXAA_APP',speed=4000);probe.exec_command('SetEnableMemCache = 0')
                        probe.reset(halt=True);probe.breakpoint_clear_all();probe.memory_write8(addr,[0]*size);probe.restart()
                        deadline=time.monotonic()+15;magic=0x45314342 if is_camera else 0x45315342
                        while probe.memory_read32(addr,1)[0]!=magic:
                            if time.monotonic()>deadline:raise RuntimeError('Startup '+name+' '+variant)
                            time.sleep(.02)
                        for index,case in enumerate(suite):
                            if is_camera:
                                q=Request(**case['request']);probe.memory_write8(addr+E.request.offset,list(bytes(q)))
                                label=case['name']
                            else:
                                path=programs/case['program'];assert digest(path)==case['program_sha256']
                                program=path.read_bytes();probe.memory_write8(pa,list(program))
                                probe.memory_write32(addr+E.program_size.offset,[len(program)])
                                label=case['case']['label']
                            probe.memory_write32(addr+E.done.offset,[0]);probe.memory_write32(addr+E.gate.offset,[1])
                            deadline=time.monotonic()+10
                            while probe.memory_read32(addr+E.done.offset,1)[0]!=0x434f4d50:
                                if time.monotonic()>deadline:raise RuntimeError('No return '+name+' '+label)
                                time.sleep(.003)
                            raw=bytes(probe.memory_read8(addr,size));state=E.from_buffer_copy(raw)
                            path=directory/('r%d_%03d.bin'%(repeat,index));path.write_bytes(raw)
                            row=dict(subject=name,variant=variant,repeat=repeat,index=index,case=label,
                                measurement=case['measurement'],clock_hz=state.clock_hz,ticks=state.elapsed_cycles,
                                elapsed_us=state.elapsed_cycles*1e6/state.clock_hz,
                                transport_status=state.transport_status,evidence=str(path.relative_to(out)),sha256=digest(path))
                            good=state.transport_status==0 and state.round==index+1
                            if is_camera:
                                r=state.reply;row['actual']=decode(r)
                                good &= r.capture.status==case['expected_status'] and r.guards_ok==1 and state.output_length==r.capture.length
                                if r.capture.status==0:
                                    expected=reference((48,64)[q.profile],q.seed)
                                    row['functional_match']=bytes(state.output[:len(expected)])==expected and r.hash==fnv(expected)
                                    good &= row['functional_match'] and bytes(state.output[len(expected):])==b'\xa5'*(8192-len(expected))
                                elif secure or r.capture.status==-22:good &= bytes(state.output)==b'\xa5'*8192
                                else:
                                    n=(48,64)[q.profile]**2*2
                                    good &= bytes(state.output[:n])==bytes(n) and bytes(state.output[n:])==b'\xa5'*(8192-n)
                            else:
                                r=state.reply;row['actual']=unpack(r)
                                good &= r.harness_status==case['expected_harness_status']
                                if not r.harness_status:good &= r.events_consumed==case['event_count'] and r.mismatch_address==0
                                n=dict(mpu9250=12,mma845x=6,mpl3115a2=8,mag3110=6,dht11=4)[name]
                                if r.lengths[3]==n:
                                    row['observed_fields']=sensor_decode(name,bytes(r.data[:n]).hex())
                                    row['reference_fields']=sensor_reference(name,case['case']['vector'])
                                    row['functional_match']=row['observed_fields']==row['reference_fields']
                            row['protocol_match']=bool(good);meta['rows'].append(row)
                            if not good:save();raise AssertionError('Protocol/output shape mismatch: '+str(row))
                        save();print(name,variant,'boot',repeat,'calls',len(suite),flush=True)
                    finally:probe.close()
        except Exception as error:meta['error']=repr(error);save()
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in log;save()
    print(json.dumps(dict(calls=len(meta['rows']),restored=meta['restored'],error=meta.get('error'))))
    return int('error' in meta or not meta['restored'])

if __name__=='__main__':raise SystemExit(main())
