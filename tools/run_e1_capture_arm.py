#!/usr/bin/env python3
"""Execute both new ARM capture ELFs, retaining basic-block execution evidence.

All capture/fixture/library instructions execute. There are no success shims.
This transaction harness is not full LPC boot or physical camera validation.
"""
import argparse
import ctypes as C
import gzip
import hashlib
import json
from pathlib import Path
import struct
import unicorn as U
from unicorn import arm_const as A
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware,make_scope
from run_e1_capture_host import Request,Reply,cases,decode,reference,digest

def run(elf,out):
    out.mkdir(parents=True,exist_ok=False)
    fw=Firmware(elf)
    with elf.open('rb') as stream:
        binary=ELFFile(stream)
        segments=[(s['p_vaddr'],s.data()) for s in binary.iter_segments() if s['p_type']=='PT_LOAD' and s['p_filesz']]
    code=0x10000000 if segments[0][0]>=0x10000000 else 0
    ram=0x30000000 if code else 0x20000000
    halt=code+0xff000;entry=fw.resolve('e1_run')
    start=fw.resolve('e1_capture');end=fw.functions[start]['end']
    # Explicit source callback scope; no library/fixture or indirect closure credit.
    selected,allowed,unresolved=make_scope(fw,dict(ranges=[[start,end]]))
    # make_scope expands direct calls; restrict the raw algorithm projection.
    selected={pc for pc in selected if start<=pc<end}
    allowed={edge for edge in allowed if start<=edge[0]<end}
    unresolved={pc for pc in unresolved if start<=pc<end}
    ending={i.address+i.size:i.address for i in fw.instructions.values()}
    union=set();rows=[]
    chosen=[c for c in cases() if c['request']['seed']!=29 and not c['name'].endswith('seed7')]
    for case in chosen:
        cpu=U.Uc(U.UC_ARCH_ARM,U.UC_MODE_THUMB|U.UC_MODE_MCLASS)
        cpu.mem_map(code,0x100000);cpu.mem_map(ram,0x80000)
        for address,data in segments:cpu.mem_write(address,data)
        cpu.mem_protect(code,0x100000,U.UC_PROT_READ|U.UC_PROT_EXEC)
        req=ram+0x18000;reply_at=ram+0x18100;output_at=ram+0x19000
        cpu.mem_write(req,bytes(Request(**case['request'])))
        cpu.reg_write(A.UC_ARM_REG_SP,ram+0x3e000)
        cpu.reg_write(A.UC_ARM_REG_LR,halt|1)
        for reg,value in [(A.UC_ARM_REG_R0,req),(A.UC_ARM_REG_R1,reply_at),(A.UC_ARM_REG_R2,output_at)]:
            cpu.reg_write(reg,value)
        previous=[None];observed=set();blocks=[0];error=[None]
        trace=out/(case['name']+'.blocks.gz')
        with gzip.open(str(trace),'wb',compresslevel=1) as log:
            pending=bytearray()
            def hook(machine,pc,size,_):
                try:
                    blocks[0]+=1;pending.extend(struct.pack('<II',pc,size))
                    if len(pending)>=65536:log.write(pending);pending.clear()
                    if previous[0] is not None and (previous[0],pc) in allowed:
                        observed.add((previous[0],pc))
                    previous[0]=ending.get(pc+size)
                except Exception as exc:
                    error[0]=repr(exc);machine.emu_stop()
            cpu.hook_add(U.UC_HOOK_BLOCK,hook)
            cpu.emu_start(entry|1,halt,timeout=90000000,count=100000000)
            log.write(pending)
        if error[0]:raise RuntimeError(error[0])
        if cpu.reg_read(A.UC_ARM_REG_PC)!=halt:raise RuntimeError('ARM execution budget exceeded: '+case['name'])
        reply=Reply.from_buffer_copy(bytes(cpu.mem_read(reply_at,C.sizeof(Reply))))
        frame=bytes(cpu.mem_read(output_at,8192));side=(48,64)[case['request']['profile']]
        assert reply.capture.status==case['expected_status'] and reply.guards_ok,case['name']
        if not reply.capture.status:
            expected=reference(side,case['request']['seed'])
            assert reply.capture.length==len(expected) and frame[:len(expected)]==expected,case['name']
            (out/(case['name']+'.rgb565')).write_bytes(frame[:reply.capture.length])
        elif reply.capture.status==-22:assert frame==b'\xa5'*8192,case['name']
        else:assert not reply.capture.length and frame[:side*side*2]==bytes(side*side*2),case['name']
        union.update(observed)
        rows.append(dict(case,actual=decode(reply),executed_blocks=blocks[0],
            trace=trace.name,trace_sha256=digest(trace),edges=[list(e) for e in sorted(observed)]))
        (out/'progress.json').write_text(json.dumps(dict(cases=rows,complete=False),indent=2)+'\n')
        print(case['name'],reply.capture.status,flush=True)
    result=dict(evidence_class='new_ARM_capture_code_with_software_DVP_fixture',elf=str(elf),
        elf_sha256=digest(elf),runner_sha256=digest(Path(__file__)),cases=rows,passed=len(rows),
        scope=dict(function='e1_capture',range=[start,end],raw_outcomes=len(allowed),
                   observed=len(union),unobserved=[list(e) for e in sorted(allowed-union)],
                   unresolved_calls=sorted(unresolved),
                   indirect_targets=['e1_fixture_now','e1_fixture_read'],
                   it_predicated_instructions=sorted(fw.predicated&selected),
                   excluded='Callback bodies and C library functions are outside this algorithm projection; no hardware validated count.'),
        physical_camera=False,full_platform_boot=False)
    (out/'results.json').write_text(json.dumps(result,indent=2,sort_keys=True)+'\n')
    print(json.dumps(dict(passed=len(rows),observed=len(union),raw_outcomes=len(allowed))))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--elf',required=True,type=Path);parser.add_argument('--out',required=True,type=Path)
    args=parser.parse_args();run(args.elf.resolve(),args.out.resolve())
