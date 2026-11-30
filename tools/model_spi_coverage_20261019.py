#!/usr/bin/env python3
"""Frozen MX25R6435F JEDEC-read ELF with SPIM/EasyDMA/IRQ models.

Runs original initialization, a warmup transaction and measured transactions.
Only peripheral state and asynchronous exception entry are supplied by the host.
This is model execution; no physical validation or synthesis is inferred.
"""
import argparse
import gzip
import json
from pathlib import Path
import struct
from collections import Counter
import model_native_mpu6050_coverage as M
from trustdrive_edge_coverage import CONDITIONS, base

M.ELF=M.ROOT/'revision_artifacts/extensions/20261016T060245Z_native_extensions/zephyr.elf'
M.EXPECTED='cd8a273e974483d89ed576e9677ff5a2a8632438cb714ef576058d784c165ca3'
M.KERNEL=0x20001fc8
M.MAIN=0x20000260
M.IDLE=0x200001e0
A=M.A;U=M.U
SPIM=0x5000a000
DEVICE=0x94a4

class Machine(M.Machine):
    def __init__(self,case,out):
        super().__init__(case,out)
        self.pending=False;self.stop_reads=0;self.started=0;self.in_idle_irq=False;self.stop_pending=False
        self.rx_data=bytes.fromhex(case.get('payload','00c22817'))
        self.dma=[]
        self.clock_events=[];self.compare_writes=0;self.delivery_kind='spi';self.timeout_delivered=False
        self.timer_returns=[];self.times=[]
        self.late_delivered=False

    def advance(self,delta,reason):
        old=self.rtc;new=old+delta;mask=0xffffff
        assert delta>=0
        if old>>24!=new>>24:self.reg[M.RTC+0x104]=1
        if self.reg.get(M.RTC+0x344,0)&0x10000:
            distance=(self.reg.get(M.RTC+0x540,0)-(old&mask))&mask
            if 0<distance<=delta:self.reg[M.RTC+0x140]=1
        self.rtc=new
        self.clock_events.append(dict(before=old,after=new,reason=reason))

    def irq_asserted(self):
        return bool(self.reg.get(SPIM+0x300,0)&0x40 and self.reg.get(SPIM+0x118,0))

    def code(self,cpu,pc,size,_):
        self.count+=1
        if self.count>300000:raise RuntimeError('instruction budget at %#x'%pc)
        if self.phase=='read':
            late=self.case.get('late_completion')
            if late and self.timeout_delivered and not self.late_delivered and not self.in_irq and pc==late:
                self.late_delivered=True
                self.cpu.mem_write(self.reg[SPIM+0x534],self.rx_data)
                self.reg[SPIM+0x53c]=self.reg[SPIM+0x54c]=4;self.reg[SPIM+0x118]=1
                self.dma.append(dict(phase=self.phase,kind='late_completion',rx=hex(self.reg[SPIM+0x534]),rx_length=4,payload=self.rx_data.hex()))
                assert self.irq_asserted() and cpu.reg_read(A.UC_ARM_REG_BASEPRI)==0
                self.delivery_kind='spi';self.deliver=True;cpu.emu_stop();return
            if self.case.get('timeout') and pc==0x149c and not self.in_irq and not self.timeout_delivered:
                assert cpu.reg_read(A.UC_ARM_REG_BASEPRI)==0
                distance=(self.reg.get(M.RTC+0x540,0)-(self.rtc&0xffffff))&0xffffff
                assert 0<distance<0x800000
                self.advance(distance+1,'completion deadline expires')
                assert self.reg.get(M.RTC+0x300,0)&0x10000 and self.reg.get(M.RTC+0x140,0)
                self.delivery_kind='rtc';self.deliver=True;cpu.emu_stop();return
            if pc==self.fw.resolve('z_nrf_rtc_timer_read'):self.timer_returns.append(cpu.reg_read(A.UC_ARM_REG_LR)&~1)
            if self.timer_returns and pc==self.timer_returns[-1]:
                self.timer_returns.pop();value=cpu.reg_read(A.UC_ARM_REG_R0)|(cpu.reg_read(A.UC_ARM_REG_R1)<<32)
                assert not self.times or value>=self.times[-1],('nonmonotonic',self.times,value)
                self.times.append(value)
            if pc==0x1f4:
                assert [cpu.reg_read(r) for r in M.REGS[:4]]==[6554599,0,1000,0]
        # Original k_sem_take call or unmasked PendSV entry after a real pend.
        trigger=0x149c if self.case['delivery']=='after_pend' and self.phase in ('read','warmup') else 0x384e
        if self.pending and not self.in_irq and pc==trigger:
            assert self.irq_asserted(),'SPIM IRQ without enabled END event'
            assert cpu.reg_read(A.UC_ARM_REG_BASEPRI)==0
            self.deliver=True;cpu.emu_stop();return
        if self.phase=='read':
            self.trace.append(pc)
            if self.previous is not None:
                i=self.fw.instructions.get(self.previous)
                if i and base(i) in CONDITIONS and self.previous not in self.fw.predicated:
                    self.edges[(self.previous,pc)]+=1
            self.previous=pc

    def mmio(self,cpu,access,address,size,value,_):
        write=access==U.UC_MEM_WRITE
        if M.RTC<=address<M.RTC+0x1000:
            if write:
                if address==M.RTC+0x540 and self.phase=='read':
                    self.compare_writes+=1
                    if self.compare_writes==1 and 'compare_margin' in self.case:
                        distance=(value-(self.rtc&0xffffff))&0xffffff
                        margin=self.case['compare_margin'];assert margin<=distance<0x800000
                        self.advance(distance-margin,'pause before compare write')
                prior=self.reg.get(address,0);self.reg[address]=value
                if address in (M.RTC+0x304,M.RTC+0x344):
                    self.reg[address]=prior|value
                    if address==M.RTC+0x304:self.reg[M.RTC+0x300]=self.reg.get(M.RTC+0x300,0)|value
                elif address in (M.RTC+0x308,M.RTC+0x348):
                    other=address-8 if address==M.RTC+0x308 else address-4
                    self.reg[other]=self.reg.get(other,0)&~value
                    if address==M.RTC+0x308:self.reg[M.RTC+0x304]=self.reg.get(M.RTC+0x304,0)&~value
            else:
                if address==M.RTC+0x504:
                    self.advance(self.case.get('rtc_step',1),'counter read');value=self.rtc&0xffffff
                else:value=self.reg.get(address,0)
                cpu.mem_write(address,value.to_bytes(size,'little'))
            self.events.append(dict(phase=self.phase,pc=hex(cpu.reg_read(A.UC_ARM_REG_PC)),write=write,address=hex(address),size=size,value=value))
            return
        if write:
            self.reg[address]=value
            if address in (SPIM+0x304,M.RTC+0x304):self.reg[address-4]=self.reg.get(address-4,0)|value
            elif address in (SPIM+0x308,M.RTC+0x308):self.reg[address-8]=self.reg.get(address-8,0)&~value
            elif address==SPIM+0x10 and value:
                tx=self.reg[SPIM+0x544];rx=self.reg[SPIM+0x534]
                nt=self.reg[SPIM+0x548];nr=self.reg[SPIM+0x538]
                assert (nt,nr)==(4,4),(nt,nr)
                assert bytes(cpu.mem_read(tx,nt))==bytes.fromhex('9f000000')
                assert rx==0x20001dec
                if self.phase=='read' and self.case.get('timeout'):
                    self.events.append(dict(phase=self.phase,pc=hex(cpu.reg_read(A.UC_ARM_REG_PC)),write=True,address=hex(address),size=size,value=value))
                    return
                payload=self.rx_data
                if self.phase=='read' and self.case.get('short_dma'):payload=payload[:3]
                cpu.mem_write(rx,payload)
                self.reg[SPIM+0x53c]=len(payload);self.reg[SPIM+0x54c]=nt
                self.reg[SPIM+0x118]=1;self.pending=True;self.started+=1
                self.dma.append(dict(phase=self.phase,tx=hex(tx),rx=hex(rx),tx_length=nt,rx_length=len(payload),payload=payload.hex()))
            elif address==SPIM+0x14 and value:
                self.stop_reads=0
                delay=self.case.get('stop_delay',0) if self.phase=='read' else 0
                self.reg[SPIM+0x104]=int(delay==0)
                self.stop_pending=delay!=0
        else:
            if address==M.RTC+0x504:
                self.rtc+=self.case.get('rtc_step',1)
                value=self.rtc&0xffffff
            elif address==SPIM+0x104 and self.stop_pending:
                self.stop_reads+=1
                delay=self.case.get('stop_delay',0) if self.phase=='read' else 0
                if delay>=0 and self.stop_reads>delay:
                    self.reg[address]=1;self.stop_pending=False
                value=self.reg.get(address,0)
            elif address in (0x50842510,0x50842810):value=0xffffffff
            else:value=self.reg.get(address,0)
            cpu.mem_write(address,value.to_bytes(size,'little'))
        self.events.append(dict(phase=self.phase,pc=hex(cpu.reg_read(A.UC_ARM_REG_PC)),write=write,address=hex(address),size=size,value=value))

    def invoke(self,name,args=(),stack=0x2007a000):
        cpu=self.cpu;cpu.reg_write(A.UC_ARM_REG_SP,stack);cpu.reg_write(A.UC_ARM_REG_LR,M.STOP|1)
        for reg,v in zip(M.REGS[:4],args[:4]):cpu.reg_write(reg,v)
        for i,v in enumerate(args[4:]):self.write(stack+4*i,v)
        pc=self.fw.resolve(name)
        while True:
            cpu.emu_start(pc|1,M.STOP,count=300000)
            pc=cpu.reg_read(A.UC_ARM_REG_PC)&~1
            if not self.deliver:break
            self.deliver=False;self.pending=False
            snapshot={r:cpu.reg_read(r) for r in M.REGS}
            if self.phase=='read':self.trace.append(0xffffffff)
            self.previous=None;self.in_irq=True
            rtc=self.delivery_kind=='rtc';phase=self.phase
            if rtc:self.phase='timer_irq';self.timeout_delivered=True
            cpu.reg_write(A.UC_ARM_REG_XPSR,(snapshot[A.UC_ARM_REG_XPSR]&~511)|(37 if rtc else 26))
            self.invoke('rtc_nrf_isr' if rtc else 'nrfx_spim_4_irq_handler',stack=0x20079000)
            self.phase=phase
            self.irq_log.append(dict(phase=self.phase,kind=self.delivery_kind,interrupted_pc=hex(pc),kernel_current=hex(self.read(M.KERNEL+8)),ready_cache=hex(self.read(M.KERNEL+0x14))))
            self.in_irq=False;self.previous=None
            if self.phase=='read':self.trace.append(0xffffffff)
            for reg,value in snapshot.items():cpu.reg_write(reg,value)
            if pc==0x149c:assert self.read(M.KERNEL+8)==self.read(M.KERNEL+0x14)==M.MAIN
            self.delivery_kind='spi'
        if pc!=M.STOP:raise RuntimeError('did not return: %s at %#x'%(name,pc))
        return M.s32(cpu.reg_read(A.UC_ARM_REG_R0))

    def run(self):
        self.write(M.KERNEL+8,M.IDLE)
        self.invoke('z_sched_init');self.invoke('z_init_cpu',[0])
        self.invoke('z_setup_new_thread',[M.MAIN,0x20002988,4096,self.fw.resolve('bg_thread_main')|1,0,0,0,0,1,0])
        self.cpu.mem_write(M.MAIN+13,bytes([0]));self.invoke('z_ready_thread',[M.MAIN]);self.write(M.KERNEL+8,M.MAIN)
        # Device initialization bookkeeping normally supplied by Zephyr boot.
        for dev in (0x9440,0x9454):
            state=self.read(dev+12);self.cpu.mem_write(state,bytes([0,1]))
        assert self.invoke('spi_nrfx_init',[DEVICE])==0
        assert self.invoke('td_spi_read')==0
        assert bytes(self.cpu.mem_read(0x20001dec,4))==self.rx_data
        self.rtc=self.case.get('rtc_start',100)
        last=self.case.get('last_count',0)
        assert 0<=last<=self.rtc and self.rtc-last<0x1000000
        self.write(0x20001f70,last>>24);self.write(0x20001f6c,1)
        self.reg[M.RTC+0x300]=self.reg[M.RTC+0x304]=0x10002
        self.invoke('sys_clock_timeout_handler',[0,0,last&0xffffffff,last>>32])
        assert self.read(0x200001d0)==last&0xffffffff
        if self.case.get('warmup_pending'):
            self.phase='warmup';assert self.invoke('td_spi_read')==0
        self.cpu.mem_write(0x20001dec,bytes(16))
        self.phase='read';self.previous=None;before=self.count
        assert self.read(0x200000b4)==0x971c
        assert self.cpu.mem_read(0x200000b4+0x5d,1)==b'\x01'
        if self.case.get('idle_irq'):
            self.reg[SPIM+0x118]=0
            old=self.cpu.reg_read(A.UC_ARM_REG_XPSR);self.cpu.reg_write(A.UC_ARM_REG_XPSR,(old&~511)|26)
            self.invoke('nrfx_spim_4_irq_handler',stack=0x20079000)
            self.cpu.reg_write(A.UC_ARM_REG_XPSR,old);self.trace.append(0xffffffff);self.previous=None
        result=self.invoke('td_spi_read')
        raw=bytes(self.cpu.mem_read(0x20001dec,4))
        expected=self.rx_data[:3]+b'\0' if self.case.get('short_dma') else self.rx_data
        if self.case.get('timeout') and not self.case.get('late_completion'):expected=bytes(4)
        assert result==(-116 if self.case.get('timeout') else 0),(result,self.case)
        assert raw==expected,(raw.hex(),expected.hex())
        trace=self.out/'read.pc.gz'
        with gzip.open(str(trace),'wb') as f:f.write(struct.pack('<%dI'%len(self.trace),*self.trace))
        with gzip.open(str(self.out/'mmio.json.gz'),'wb') as f:f.write(json.dumps(self.events).encode())
        row=dict(case=self.case,elf_sha256=M.EXPECTED,evidence='model',result=result,payload=raw.hex(),
            model_oracle_match=True,jedec_oracle_match=raw[1:]==bytes.fromhex('c22817'),
            instructions=self.count-before,irq_delivery=self.irq_log,dma=self.dma,clock_events=self.clock_events,firmware_times=self.times,
            trace_sha256=M.sha(trace),trace=trace.name,mmio_sha256=M.sha(self.out/'mmio.json.gz'),
            edges=[dict(source=hex(a),destination=hex(b),count=n) for (a,b),n in sorted(self.edges.items())],
            physical_validations_added=0,complete=True)
        M.save(self.out/'result.json',row);return row

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True);args=p.parse_args()
    args.out.mkdir(parents=True,exist_ok=False)
    cases=[dict(label=d+'_'+s,delivery=d,**kw) for d in ['before_wait','after_pend'] for s,kw in
        [('normal',{}),('idle_irq',dict(idle_irq=True)),('stop_delayed',dict(stop_delay=3)),
         ('stop_missing',dict(stop_delay=-1)),('short_dma',dict(short_dma=True)),('bad_id',dict(payload='00ffffff'))]]
    cases += [dict(label='timeout',delivery='after_pend',timeout=True),
        dict(label='timeout_stop_delayed',delivery='after_pend',timeout=True,stop_delay=3),
        dict(label='timeout_late_end_before_abort',delivery='after_pend',timeout=True,late_completion=0x3852),
        dict(label='timeout_late_end_during_abort',delivery='after_pend',timeout=True,late_completion=0x3864),
        dict(label='same_pending_deadline',delivery='after_pend',rtc_step=0,rtc_start=0,warmup_pending=True),
        dict(label='same_counter',delivery='after_pend',rtc_step=0),
        dict(label='past_deadline',delivery='after_pend',rtc_step=6554),
        dict(label='long_unannounced',delivery='after_pend',rtc_start=0x900000),
        dict(label='overflow_delayed',delivery='after_pend',rtc_start=0xfffff8,last_count=0xd00000,rtc_step=8),
        dict(label='late_compare_no_event',delivery='after_pend',compare_margin=1,rtc_step=0),
        dict(label='late_compare_event',delivery='after_pend',compare_margin=1,rtc_step=1)]
    rows=[]
    for c in cases:
        r=Machine(c,args.out/c['label']).run();rows.append(r);print(c['label'],r['result'],len(r['edges']),flush=True)
    M.save(args.out/'manifest.json',dict(complete=True,elf_sha256=M.EXPECTED,script_sha256=M.sha(Path(__file__)),
        base_script_sha256=M.sha(Path(M.__file__)),cases=rows,physical_validations_added=0,
        dependencies={str(p.relative_to(M.ROOT)):M.sha(p) for p in [Path(M.__file__),M.ROOT/'tools/trustdrive_edge_coverage.py',M.ROOT/'revision_experiments/native_mpu_model_deps/unicorn/lib/libunicorn.so.2']},
        limitations=['Model-only SPIM EasyDMA and RTC; initialized kernel, not full boot.',
          'Original ISR bridged before wait or at unmasked PendSV; no NVIC or actual thread switch.',
          'Bad IDs and short DMA are counted for control flow but are not successful JEDEC validation.',
          'The real RTC ISR executes for timeout state; its entire call stack is excluded from this SPI trace.',
          'IRQ-return-only probes are explicitly separated by asynchronous trace barriers.',
          'Warmup uses the same immutable JEDEC configuration as the prepared application.']))

if __name__=='__main__':main()
