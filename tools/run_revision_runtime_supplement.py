#!/usr/bin/env python3
"""Execute the newly isolated DAC and advisory-helper service on native/TF-M."""
import argparse
import ctypes as C
import fcntl
import json
from pathlib import Path
import time
import traceback
import pylink
from run_tfm_probe import ROOT,PROBE_SERIAL,IntelHex,backup_flash,digest,jlink
from run_original_mpu_nack import symbol

class Request(C.Structure):
    _fields_=[(x,C.c_uint32) for x in 'kind op value fault delay initial pd dc busy cookie length pointer'.split()]
class Reply(C.Structure):
    _fields_=[('status',C.c_int32)]+[(x,C.c_uint32) for x in 'value code power polls errors cookie active attempts accepted trace_count guard'.split()]
class Evidence(C.Structure):
    _fields_=[(x,C.c_uint32) for x in 'magic gate done round bad_shape'.split()]+[('transport_status',C.c_int32)]+[(x,C.c_uint32) for x in 'clock_hz ticks reply_size'.split()]+[('request',Request),('reply',Reply)]


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--native',type=Path,required=True);p.add_argument('--secure',type=Path,required=True)
    a=p.parse_args();out=a.out.resolve();out.mkdir(parents=True,exist_ok=False)
    builds=[('native',a.native.resolve()),('secure',a.secure.resolve())]
    meta=dict(evidence_class='MCU_execution_of_new_revision_adapter_with_modeled_DAC',restored=False,rows=[],
        helper_scope='Actual REE-to-secure typed advisory-return handshake. REE values never supply trusted data or time. Attempt budget cannot prevent withheld helper calls.',
        original_helper_interface=False,physical_DAC=False,runner_sha256=digest(Path(__file__)),
        builds={k:dict(path=str(v.relative_to(ROOT)),sha256=digest(v/'build.json')) for k,v in builds})
    def save():(out/'manifest.json').write_text(json.dumps(meta,indent=2,sort_keys=True)+'\n')
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            for variant,build in builds:
                bm=json.loads((build/'build.json').read_text());assert bm['build_status']=='passed'
                for name,r in bm['binaries'].items():assert digest(build/name)==r['sha256']
                for name,sha in bm['sources'].items():assert digest(build/'sources'/name)==sha
                imagefile=build/('tfm_merged.hex' if variant=='secure' else 'zephyr.hex')
                image=IntelHex(str(imagefile));assert image.segments() and all(0<=lo<hi<=0x100000 for lo,hi in image.segments())
                directory=out/variant;directory.mkdir();commands=['h','loadfile '+str(imagefile)]
                for i,(lo,hi) in enumerate(image.segments()):
                    seg=directory/('segment%d.bin'%i);seg.write_bytes(image.tobinarray(start=lo,size=hi-lo).tobytes());commands.append('verifybin %s %#x'%(seg,lo))
                assert jlink(commands,directory/'flash.log').count('Verify successful.')==len(image.segments())
                addr,size=symbol(build/'zephyr.elf','rev_evidence');assert size==C.sizeof(Evidence)
                fixture_addr,fixture_size=symbol(build/('tfm_s.elf' if variant=='secure' else 'zephyr.elf'),'rev_fixture_ready');assert fixture_size==4
                if variant=='secure':assert 0x20000000<=(fixture_addr&~0x10000000)<0x20040000
                for repeat in range(1,4):
                    probe=pylink.JLink()
                    try:
                        probe.open(serial_no=int(PROBE_SERIAL));probe.set_tif(pylink.enums.JLinkInterfaces.SWD);probe.connect('NRF5340_XXAA_APP',speed=4000)
                        probe.exec_command('SetEnableMemCache = 0');probe.reset(halt=True);probe.breakpoint_clear_all();probe.memory_write8(addr,[0]*size);probe.restart()
                        deadline=time.monotonic()+15
                        while probe.memory_read32(addr,1)[0]!=0x52565350:
                            if time.monotonic()>deadline:raise RuntimeError('Startup timeout '+variant)
                            time.sleep(.02)
                        permission=None
                        if variant=='secure':
                            region=((fixture_addr&~0x10000000)-0x20000000)//8192
                            permission=probe.memory_read32(0x50003700+4*region,1)[0]
                            assert permission&16, 'Helper fixture must be in SPU-secure RAM'
                        counter=[0]
                        def call(label,q,expected,measurement=False,shape=0,category='DAC'):
                            counter[0]+=1;rq=Request(**q)
                            probe.memory_write8(addr+Evidence.request.offset,list(bytes(rq)));probe.memory_write32(addr+Evidence.bad_shape.offset,[shape])
                            probe.memory_write32(addr+Evidence.done.offset,[0]);probe.memory_write32(addr+Evidence.gate.offset,[1])
                            deadline=time.monotonic()+3
                            while probe.memory_read32(addr+Evidence.done.offset,1)[0]!=0x434f4d50:
                                if time.monotonic()>deadline:raise RuntimeError('No return '+label)
                                time.sleep(.002)
                            raw=bytes(probe.memory_read8(addr,size));state=Evidence.from_buffer_copy(raw)
                            file=directory/('r%d_%04d.bin'%(repeat,counter[0]));file.write_bytes(raw)
                            actual={k:getattr(state.reply,k) for k,_ in Reply._fields_}
                            checks=dict(round=state.round==counter[0],transport=state.transport_status==(-135 if shape else 0))
                            if shape:checks['no_output']=bytes(state.reply)==b'\xa5'*C.sizeof(Reply)
                            else:
                                checks['guard']=state.reply.guard==0xc0decafe
                                checks.update({k:actual[k]==v for k,v in expected.items()})
                            row=dict(variant=variant,repeat=repeat,index=counter[0],case=label,category=category,request=q,bad_shape=shape,
                                measurement=measurement,expected=expected,actual=actual,checks=checks,passed=all(checks.values()),
                                transport_status=state.transport_status,ticks=state.ticks,clock_hz=state.clock_hz,elapsed_us=state.ticks*1e6/state.clock_hz,
                                evidence=str(file.relative_to(out)),sha256=digest(file))
                            meta['rows'].append(row)
                            if not row['passed']:save();raise AssertionError('Unexpected result '+label+': '+str(row))
                            return actual
                        for sample in range(30):
                            for kind in ((0,1) if sample%2==0 else (1,0)):
                                for op in range(2,6):
                                    q=dict(kind=kind,op=op,value=0xabcd,initial=0x123)
                                    expected=dict(status=0,code=0xabc if op==2 else 0x123,power=3 if op==4 else 0,polls=1,errors=0,trace_count=1)
                                    if op==3:expected['value']=0x1230
                                    call(('source' if kind==0 else 'generated')+'_op%d'%op,q,expected,True)
                            for n in range(1,5):
                                call('stateful_%d_ops'%n,dict(kind=4,op=n,value=0xabcd,initial=0x123),
                                    dict(status=0,code=0xabc,power=3 if n==3 else 0,attempts=n,polls=n,errors=0,trace_count=n),True,category='stateful_growth')
                        for kind in (0,1):
                            for op in range(2,6):
                                for fault in range(1,4):
                                    call(('source' if kind==0 else 'generated')+'_op%d_fault%d'%(op,fault),
                                        dict(kind=kind,op=op,value=0xabcd,initial=0x123,fault=fault),
                                        dict(status=0 if kind==0 else -110 if fault==2 else -5,code=0x123,power=0,polls=16 if fault==2 else 1),category='DAC_fault')
                            for dc in (0,1,15):
                                call('read_low_bits_%d_%d'%(kind,dc),dict(kind=kind,op=3,initial=0x123,dc=dc),
                                    dict(status=0,value=0x1230+(dc if kind==0 else 0)),category='DAC_source_discrepancy')
                            call('busy_write_%d'%kind,dict(kind=kind,op=2,value=0xabcd,initial=0x123,busy=1),dict(status=0,code=0x123),category='unsupported_busy_state')
                            for delay in (0,14,15,16,1000):
                                call('delay_%d_%d'%(kind,delay),dict(kind=kind,op=2,value=0xabcd,initial=0x123,delay=delay),
                                    dict(status=-110 if kind==1 and delay>=16 else 0,code=0x123 if delay>=16 else 0xabc,polls=min(delay+1,16)),category='DAC_boundary')
                        for shape in (1,2):
                            call('malformed_shape_%d'%shape,dict(kind=1,op=2,value=1),{},shape=shape,category='PSA_boundary')
                            call('after_shape_recovery',dict(kind=1,op=2,value=16),dict(status=0,code=1),category='recovery')
                        for kind,op,value in [(1,1,0),(1,6,0),(1,2,65536),(4,0,0),(4,5,0),(99,0,0)]:
                            call('invalid_operation',dict(kind=kind,op=op,value=value),dict(status=-22),category='request_boundary')
                        def begin(ready=1):
                            probe.memory_write32(fixture_addr,[ready])
                            token=call('helper_begin_ready%d'%ready,dict(kind=2),dict(status=-11,active=1),category='helper')['cookie']
                            meta['rows'][-1]['trusted_fixture_setup']=dict(address=fixture_addr,ready=ready,spu_ram_permission=permission,origin='privileged_debugger_not_REE')
                            return token
                        def reply(token,changes=None,label='helper_return',expected=None):
                            q=dict(kind=3,op=1,cookie=token);q.update(changes or {})
                            return call(label,q,expected or dict(status=0,value=0xabc0,active=0,accepted=1),category='helper')
                        mutations=[('wrong_opcode',dict(op=2)),('wrong_cookie',dict(cookie=0)),('oversized_hint',dict(value=0xffffffff)),
                            ('positive_status',dict(fault=1)),('unknown_negative_status',dict(fault=0xffffff92)),('nonzero_length',dict(length=1)),
                            ('huge_length',dict(length=0xffffffff)),('null_payload_claim',dict(length=4,pointer=0)),
                            ('secure_pointer',dict(pointer=0x30000000)),('ns_pointer',dict(pointer=0x20040000)),('timestamp_claim',dict(delay=123)),
                            ('reserved_field',dict(dc=1))]
                        for label,changes in mutations:
                            token=begin();reply(token,changes,label,dict(status=-22,active=0,accepted=0,value=0))
                            token=begin();reply(token,label='after_'+label+'_recovery')
                        token=begin();reply(token);reply(token,label='replayed_return',expected=dict(status=-74,active=0,accepted=0,value=0))
                        token=begin();reply(token,dict(fault=0xfffffffb),'helper_error',dict(status=-5,active=0,value=0,accepted=1))
                        token=begin(0)
                        call('REE_begin_cannot_set_ready',dict(kind=2,value=1),dict(status=-22,value=0),category='helper')
                        call('concurrent_begin_busy',dict(kind=2),dict(status=-16,active=1),category='helper')
                        for attempt in range(1,5):
                            reply(token,dict(value=1),'forged_ready_hint_%d'%attempt,
                                dict(status=-110 if attempt==4 else -11,active=int(attempt<4),value=0,accepted=1,attempts=attempt))
                        token=begin();reply(token,label='after_budget_recovery')
                        save();print(variant,'boot',repeat,'calls',counter[0],flush=True)
                    finally:probe.close()
        except Exception as exc:meta['error']=repr(exc);meta['traceback']=traceback.format_exc();save()
        finally:
            log=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in log;save()
    print(json.dumps(dict(calls=len(meta['rows']),restored=meta['restored'],error=meta.get('error'))))
    return int('error' in meta or not meta['restored'])

if __name__=='__main__':raise SystemExit(main())
