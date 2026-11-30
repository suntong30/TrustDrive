#!/usr/bin/env python3
"""Independent pixel oracle and bounded-failure tests for the new DVP adapter."""
import argparse
import ctypes as C
import hashlib
import json
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parents[1]
SOURCE=ROOT/'revision_experiments/e1_capture_bridge'
FIELDS=['profile','fault','seed','sample_high','href_high','vsync_high','hold',
        'max_samples','timeout_us','initial_clock','capacity']
class Request(C.Structure):
    _fields_=[(x,C.c_uint32) for x in FIELDS]
class Result(C.Structure):
    _fields_=[('status',C.c_int32)]+[(x,C.c_uint32) for x in
        ['length','samples','rows','wire_bytes','elapsed_us','stop_reason']]
class Reply(C.Structure):
    _fields_=[('capture',Result),('hash',C.c_uint32),('guards_ok',C.c_uint32)]
class Config(C.Structure):
    _fields_=[(x,C.c_uint32) for x in ['side','max_samples','timeout_us','sample_high','href_high','vsync_high']]
READ=C.CFUNCTYPE(C.c_int,C.c_void_p,C.POINTER(C.c_uint32))
NOW=C.CFUNCTYPE(C.c_uint32,C.c_void_p)
class Source(C.Structure):
    _fields_=[('context',C.c_void_p),('read_port',READ),('now_us',NOW)]

def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def reference(side,seed):
    data=bytearray()
    for y in range((120-side)//2,(120+side)//2):
        for x in range((160-side)//2,(160+side)//2):
            pixel=((x+seed)%32)*2048+((y+seed)%64)*32+(x+y+seed)%32
            data.extend([pixel>>8,pixel&255])
    return bytes(data)
def fnv(data):
    value=2166136261
    for b in data:value=((value^b)*16777619)&0xffffffff
    return value
def request(**values):
    row=dict(profile=0,fault=0,seed=7,sample_high=0,href_high=1,vsync_high=1,
             hold=1,max_samples=350000,timeout_us=300000,initial_clock=0,capacity=8192)
    row.update(values)
    return row
def cases():
    rows=[]
    for profile in (0,1):
        for edge in (0,1):
            for seed in (0,7,29):
                rows.append(dict(name='roi%d_edge%d_seed%d'%((48,64)[profile],edge,seed),
                    request=request(profile=profile,sample_high=edge,seed=seed),expected_status=0))
        for fault in range(1,13):
            status=0 if fault==11 else -5 if fault==10 else -74 if fault in (5,6,7,8) else -110
            rows.append(dict(name='roi%d_fault%d'%((48,64)[profile],fault),
                request=request(profile=profile,fault=fault),expected_status=status))
        rows.extend([
            dict(name='roi%d_polarity_hold3'%((48,64)[profile]),expected_status=0,
                 request=request(profile=profile,sample_high=1,href_high=0,vsync_high=0,hold=3)),
            dict(name='roi%d_clock_wrap'%((48,64)[profile]),expected_status=0,
                 request=request(profile=profile,initial_clock=0xffff0000)),
            dict(name='roi%d_midframe_deadline'%((48,64)[profile]),expected_status=-110,
                 request=request(profile=profile,timeout_us=40000)),
            dict(name='roi%d_midframe_poll_budget'%((48,64)[profile]),expected_status=-110,
                 request=request(profile=profile,max_samples=40000)),
            dict(name='roi%d_short_buffer'%((48,64)[profile]),expected_status=-22,
                 request=request(profile=profile,capacity=(48,64)[profile]**2*2-1))])
    rows.extend([
        dict(name='invalid_edge',request=request(sample_high=2),expected_status=-22),
        dict(name='zero_deadline',request=request(timeout_us=0),expected_status=-22),
        dict(name='zero_poll_budget',request=request(max_samples=0),expected_status=-22),
        dict(name='ambiguous_wrap_deadline',request=request(timeout_us=0x80000000),expected_status=-22)])
    return rows
def decode(reply):
    result={name:getattr(reply.capture,name) for name,_ in Result._fields_}
    result.update(hash=reply.hash,guards_ok=bool(reply.guards_ok))
    return result

def independent_wave(lib,side,edge):
    """Different stimulus implementation: explicit bit transitions and random bytes.

    It does not call fixture.c or reuse the gradient/pixel generator.
    """
    import random
    rng=random.Random(938+side+edge)
    wire=bytes(rng.randrange(256) for _ in range(160*120*2))
    levels=[0x400|((1-edge)<<8)]*5+[0]
    for y in range(120):
        for b in wire[y*320:(y+1)*320]:
            levels += [b|0x200|((1-edge)<<8), b|0x200|(edge<<8)]
        levels += [((1-edge)<<8)]*5
    levels += [0x400|((1-edge)<<8)]
    index=[0]
    @READ
    def read(_,out):
        if index[0]>=len(levels):return -1
        out[0]=levels[index[0]];index[0]+=1;return 0
    @NOW
    def now(_):return index[0]
    cfg=Config(side,100000,100000,edge,1,1)
    src=Source(None,read,now); out=(C.c_uint8*8192)(); result=Result()
    status=lib.e1_capture(C.byref(cfg),C.byref(src),out,8192,C.byref(result))
    expected=b''.join(wire[y*320+(160-side):y*320+(160+side)]
                      for y in range((120-side)//2,(120+side)//2))
    if status or bytes(out[:result.length])!=expected:
        raise AssertionError('Independent random DVP waveform mismatch')
    return dict(name='independent_random_%d_edge%d'%(side,edge),status=status,
                samples=result.samples,length=result.length,sha256=hashlib.sha256(expected).hexdigest())

def run(out):
    out.mkdir(parents=True,exist_ok=False)
    command=['gcc','-std=c11','-Wall','-Wextra','-Werror','-O2','-g','-shared','-fPIC',
             str(SOURCE/'capture.c'),str(SOURCE/'fixture.c'),'-o',str(out/'capture.so')]
    result=subprocess.run(command,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (out/'compile.log').write_bytes(result.stdout)
    if result.returncode:raise RuntimeError('Host compilation failed')
    lib=C.CDLL(str(out/'capture.so'));lib.e1_run.argtypes=[C.POINTER(Request),C.POINTER(Reply),C.POINTER(C.c_uint8)]
    lib.e1_capture.argtypes=[C.POINTER(Config),C.POINTER(Source),C.POINTER(C.c_uint8),C.c_size_t,C.POINTER(Result)]
    evidence=[]
    for case in cases():
        q=Request(**case['request']);reply=Reply();frame=(C.c_uint8*8192)()
        lib.e1_run(C.byref(q),C.byref(reply),frame)
        row=dict(case,actual=decode(reply)); data=bytes(frame);side=(48,64)[q.profile]
        assert reply.capture.status==case['expected_status'],row
        assert reply.guards_ok,row
        if not reply.capture.status:
            expected=reference(side,q.seed)
            assert reply.capture.length==len(expected) and data[:len(expected)]==expected,row
            assert reply.hash==fnv(expected) and reply.capture.rows==120 and reply.capture.wire_bytes==38400,row
            (out/(case['name']+'.rgb565')).write_bytes(data[:len(expected)])
            row['frame_sha256']=hashlib.sha256(expected).hexdigest()
        elif reply.capture.status==-22:
            assert data==b'\xa5'*8192 and reply.capture.samples==0,row
        else:
            assert not reply.capture.length and data[:side*side*2]==bytes(side*side*2),row
            assert reply.capture.samples<=q.max_samples,row
        evidence.append(row)
    independent=[independent_wave(lib,side,edge) for side in (48,64) for edge in (0,1)]
    summary=dict(evidence_class='host_C_protocol_fixture_not_physical_camera',command=command,
        cases=evidence,independent_waveforms=independent,passed=len(evidence)+len(independent),
        sources={p.name:digest(p) for p in SOURCE.glob('*') if p.is_file()},
        binary_sha256=digest(out/'capture.so'),runner_sha256=digest(Path(__file__)))
    (out/'results.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n')
    print(json.dumps(dict(passed=summary['passed'],out=str(out))))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out',required=True,type=Path)
    run(parser.parse_args().out.resolve())
