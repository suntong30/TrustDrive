#!/usr/bin/env python3
"""Execute the frozen native sample-fetch ELF with explicit peripheral/IRQ models.

Setup uses the original scheduler/thread/I2C initialization routines. The model
injects only peripheral state and asynchronous ISR entry, never branch flags or
driver return values. Evidence is model execution, not physical validation.
"""
import argparse
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import struct

import unicorn as U
from unicorn import arm_const as A
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware, CONDITIONS, base

ROOT=Path(__file__).resolve().parents[1]
ELF=ROOT/'proj/nrf5340dk/mpu6050_trustdrive/zephyr.elf'
EXPECTED='f9e5ec67c958f1a537ba4b36b83b6cfeaae4e1ffb8dc6b48559ea600843985f4'
TWIM=0x50009000
RTC=0x50015000
KERNEL=0x20000410
MAIN=0x20000158
IDLE=0x200000d8
STOP=0x1ff000
REGS=[getattr(A,'UC_ARM_REG_R%d'%i) for i in range(13)]+[A.UC_ARM_REG_SP,A.UC_ARM_REG_LR,A.UC_ARM_REG_PC,A.UC_ARM_REG_XPSR,A.UC_ARM_REG_BASEPRI,A.UC_ARM_REG_CONTROL]

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+'\n')
def s32(n):return n if n<0x80000000 else n-0x100000000

class Machine:
    def __init__(self,case,out):
        assert sha(ELF)==EXPECTED
        self.case=case;self.out=out;out.mkdir(parents=True,exist_ok=False)
        self.fw=Firmware(ELF)
        self.cpu=U.Uc(U.UC_ARCH_ARM,U.UC_MODE_THUMB|U.UC_MODE_MCLASS)
        self.cpu.ctl_set_cpu_model(A.UC_CPU_ARM_CORTEX_M33)
        for start,size in [(0,0x200000),(0x20000000,0x80000),(0x50000000,0x200000),(0x50842000,0x2000),(0xe0000000,0x100000)]:
            self.cpu.mem_map(start,size)
        with ELF.open('rb') as f:
            elf=ELFFile(f)
            for seg in elf.iter_segments():
                if seg['p_type']=='PT_LOAD' and seg['p_filesz']:self.cpu.mem_write(seg['p_vaddr'],seg.data())
        self.cpu.mem_protect(0,0x200000,U.UC_PROT_READ|U.UC_PROT_EXEC)
        self.reg={};self.events=[];self.edges=Counter();self.previous=None;self.trace=[]
        self.count=0;self.phase='setup';self.pending=False;self.in_irq=False;self.deliver=False
        self.irq_log=[];self.exclusive=None;self.compat=[];self.error=None
        self.pointer=0;self.rx_data=struct.pack('>7h',4096,-8192,12288,-340,32767,-32768,-16)
        self.rtc=case.get('rtc_start',100);self.read_clock=0
        self.cpu.hook_add(U.UC_HOOK_CODE,self.code)
        for lo,hi in [(0x50000000,0x501fffff),(0x50842000,0x50843fff),(0xe0000000,0xe00fffff)]:
            self.cpu.hook_add(U.UC_HOOK_MEM_READ|U.UC_HOOK_MEM_WRITE,self.mmio,begin=lo,end=hi)

    def read(self,a):return int.from_bytes(self.cpu.mem_read(a,4),'little')
    def write(self,a,v):self.cpu.mem_write(a,struct.pack('<I',v&0xffffffff))

    def irq_asserted(self):
        enabled=self.reg.get(TWIM+0x300,0)
        return any(enabled&mask and self.reg.get(TWIM+event,0)
                   for event,mask in [(0x104,2),(0x124,0x200),(0x148,0x40000),
                                      (0x15c,0x800000),(0x160,0x1000000)])

    def code(self,cpu,pc,size,_):
        self.count+=1
        if self.count>250000:raise RuntimeError('instruction budget')
        if self.phase=='read':
            trigger=0x14e0 if self.case['delivery']=='after_pend' else 0x24e2
            if self.pending and not self.in_irq and pc==trigger:
                assert self.irq_asserted(),'no enabled TWIM event at IRQ delivery'
                self.deliver=True;cpu.emu_stop();return
            self.trace.append(pc)
            if self.previous is not None:
                i=self.fw.instructions.get(self.previous)
                if i and base(i) in CONDITIONS and self.previous not in self.fw.predicated:
                    self.edges[(self.previous,pc)]+=1
            self.previous=pc
        i=self.fw.instructions.get(pc)
        if i is None:return

    def mmio(self,cpu,access,address,size,value,_):
        write=access==U.UC_MEM_WRITE
        if write:
            prior=self.reg.get(address,0)
            self.reg[address]=value
            if address in (TWIM+0x304,RTC+0x304):self.reg[address-4]=self.reg.get(address-4,0)|value
            elif address in (TWIM+0x308,RTC+0x308):self.reg[address-8]=self.reg.get(address-8,0)&~value
            elif address==TWIM+0x4c4:self.reg[address]=prior&~value
            elif address==TWIM+0x14 and value:
                self.reg[TWIM+0x104]=1;self.pending=True
            elif address in (TWIM, TWIM+8) and value:
                receive=address==TWIM
                ptr=self.reg.get(TWIM+(0x534 if receive else 0x544),0)
                length=self.reg.get(TWIM+(0x538 if receive else 0x548),0)
                assert length in (1,14),(hex(ptr),length)
                assert 0x20000000<=ptr<0x20080000-length
                fault=self.case.get('fault','normal')
                if receive:
                    payload=self.rx_data[:length-(1 if fault=='short' else 0)]
                    cpu.mem_write(ptr,payload);self.reg[TWIM+0x53c]=len(payload)
                else:
                    self.pointer=bytes(cpu.mem_read(ptr,length))[0];self.reg[TWIM+0x54c]=length
                self.reg[TWIM+(0x15c if receive else 0x160)]=1
                if fault in ('dnack','overrun','anack','error_before_stop'):
                    self.reg[TWIM+0x124]=1
                    self.reg[TWIM+0x4c4]={'dnack':4,'overrun':1,'anack':2,'error_before_stop':4}[fault]
                    self.reg[TWIM+0x104]=int(fault!='error_before_stop')
                else:
                    self.reg[TWIM+(0x104 if receive else 0x148)]=1
                self.pending=True
        else:
            if address==RTC+0x504:
                self.read_clock+=1
                self.rtc+=self.case.get('rtc_step',1)
                value=self.rtc&0xffffff
            elif address in (0x50842510,0x50842810):value=0xffffffff
            else:value=self.reg.get(address,0)
            cpu.mem_write(address,value.to_bytes(size,'little'))
        self.events.append(dict(phase=self.phase,pc=hex(cpu.reg_read(A.UC_ARM_REG_PC)),write=write,address=hex(address),size=size,value=value))

    def invoke(self,name,args=(),stack=0x2007a000):
        cpu=self.cpu;cpu.reg_write(A.UC_ARM_REG_SP,stack);cpu.reg_write(A.UC_ARM_REG_LR,STOP|1)
        for reg,v in zip(REGS[:4],args[:4]):cpu.reg_write(reg,v)
        for i,v in enumerate(args[4:]):self.write(stack+4*i,v)
        pc=self.fw.resolve(name)
        while True:
            cpu.emu_start(pc|1,STOP,count=250000)
            pc=cpu.reg_read(A.UC_ARM_REG_PC)&~1
            if not self.deliver:break
            self.deliver=False;self.pending=False
            snapshot={r:cpu.reg_read(r) for r in REGS}
            self.trace.append(0xffffffff) # asynchronous boundary, never a CFG edge
            self.previous=None;self.in_irq=True;self.exclusive=None
            cpu.reg_write(A.UC_ARM_REG_XPSR,(snapshot[A.UC_ARM_REG_XPSR]&~511)|25)
            self.invoke('nrfx_twim_1_irq_handler',stack=0x20079000)
            self.irq_log.append(dict(interrupted_pc=hex(pc),kernel_current=hex(self.read(KERNEL+8)),
                ready_cache=hex(self.read(KERNEL+0x14)),main_flags=int(cpu.mem_read(MAIN+13,1)[0])))
            self.in_irq=False;self.previous=None
            self.trace.append(0xffffffff)
            for reg,value in snapshot.items():cpu.reg_write(reg,value)
            # At the modeled PendSV boundary this campaign has only the current
            # main thread ready again. No thread-context switch is necessary.
            if pc==0x14e0 and not self.pending:assert self.read(KERNEL+8)==self.read(KERNEL+0x14)==MAIN
        if pc!=STOP:raise RuntimeError('did not return: %s at %#x'%(name,pc))
        return s32(cpu.reg_read(A.UC_ARM_REG_R0))

    def run(self):
        self.write(KERNEL+8,IDLE)
        self.invoke('z_sched_init')
        self.invoke('z_init_cpu',[0])
        self.invoke('z_setup_new_thread',[MAIN,0x20000dc0,1024,self.fw.resolve('bg_thread_main')|1,0,0,0,0,1,0])
        self.cpu.mem_write(MAIN+13,bytes([0]))
        self.invoke('z_ready_thread',[MAIN])
        self.write(KERNEL+8,MAIN)
        assert self.invoke('i2c_nrfx_twim_init',[0x768c])==0
        self.write(0x200003d8,1)
        self.write(0x200000c8,self.case.get('last_count',0))
        self.phase='read';self.previous=None;before=self.count
        result=self.invoke('mpu6050_sample_fetch',[0x76a0])
        ptr=self.read(0x76a0+16)
        raw=bytes(self.cpu.mem_read(ptr,6))+bytes(self.cpu.mem_read(ptr+8,8))
        expected=struct.pack('<7h',*struct.unpack('>7h',self.rx_data))
        assert result==(0 if self.case.get('fault','normal')=='normal' else -5),(result,self.case)
        if result==0:assert raw==expected,(raw.hex(),expected.hex())
        trace=self.out/'read.pc.gz'
        with gzip.open(str(trace),'wb') as f:f.write(struct.pack('<%dI'%len(self.trace),*self.trace))
        with gzip.open(str(self.out/'mmio.json.gz'),'wb') as f:f.write(json.dumps(self.events).encode())
        row=dict(case=self.case,elf_sha256=EXPECTED,evidence='model',result=result,
            payload_oracle_match=raw==expected if result==0 else None,
            instructions=self.count-before,irq_delivery=self.irq_log,
            trace_sha256=sha(trace),trace=trace.name,
            edges=[dict(source=hex(a),destination=hex(b),count=n) for (a,b),n in sorted(self.edges.items())],
            isa_compatibility=self.compat,physical_validations_added=0,complete=True)
        save(self.out/'result.json',row);return row

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    args=p.parse_args();args.out.mkdir(parents=True,exist_ok=False)
    cases=[dict(label=delivery+'_'+fault,delivery=delivery,fault=fault)
           for delivery in ['before_wait','after_pend'] for fault in ['normal','short','anack','dnack','overrun','error_before_stop']]
    cases.append(dict(label='late_counter_after_pend',delivery='after_pend',fault='normal',rtc_start=0x100100,last_count=0x100100))
    rows=[]
    for case in cases:
        row=Machine(case,args.out/case['label']).run();rows.append(row)
        print(case['label'],row['result'],len(row['edges']),'edges',flush=True)
    deps=Path(U.__file__).resolve().parent
    dependency_files={str(p.relative_to(deps)):sha(p) for p in
        [deps/'unicorn.py',deps/'lib/libunicorn.so.2',deps/'python36_compatibility.json']}
    save(args.out/'manifest.json',dict(complete=True,script_sha256=sha(Path(__file__).resolve()),
        elf_sha256=EXPECTED,cases=rows,physical_validations_added=0,
        emulator_version=U.__version__,cpu_model='Cortex-M33',dependencies=dependency_files,
        scope='Unmodified native sample-fetch and original ISR; host IRQ bridge, completion before PendSV.',
        limitations=['Model evidence only; no new board executions.',
          'Initialized kernel/thread context, not a full boot or NVIC simulation.',
          'Original scheduler executes, but main is ready before PendSV; no actual context switch.',
          'DMA, GPIO inputs, RTC and TWIM events are explicitly modeled.',
          'Model assertions cover return status and normal sample bytes; they do not validate the model against hardware.']))

if __name__=='__main__':main()
