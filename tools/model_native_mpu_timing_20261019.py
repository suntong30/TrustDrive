#!/usr/bin/env python3
"""Additional native MPU6050 RTC/GPIO models, with unchanged ARM firmware.

RTC events follow forward counter movement. Initial epoch/anchor state is
established by the original clock callback. The explicit host IRQ bridge and
its limitations are inherited from model_native_mpu6050_coverage.py.
"""
import argparse
import csv
import gc
import gzip
import json
from pathlib import Path
import struct

import model_native_mpu6050_coverage as N

ROOT=Path(__file__).resolve().parents[1]
MASK=(1<<24)-1

class Machine(N.Machine):
    def __init__(self,case,out):
        super().__init__(case,out)
        self.clock_events=[];self.gpio_events=[];self.time_reads=[]
        self.clock_ready=False;self.compare_writes=0;self.gpio_reads=0
        self.timer_return=[];self.last_timer_value=None
        self.delivery_kind='twim';self.timeout_delivered=False

    def write(self,a,v):
        super().write(a,v)
        if a==0x200003d8 and v==1 and not self.clock_ready:
            # Use the actual timeout callback to establish a coherent last_count
            # and anchor at the declared last announced time, before the sample.
            self.clock_ready=True
            self.rtc=self.case.get('rtc_start',100)
            last=self.case.get('last_count',0)
            assert 0<=last<=self.rtc and self.rtc-last<(1<<24)
            self.write(0x200003dc,last>>24)
            self.invoke('sys_clock_timeout_handler',[0,0,last&0xffffffff,last>>32])
            assert self.read(0x200000c8)==last&0xffffffff
            self.clock_events.append(dict(kind='initialized_clock',absolute_counter=self.rtc,
                last_count=last,anchor=self.read(0x200000d0)|(self.read(0x200000d4)<<32),
                overflow_count=self.read(0x200003dc),method='original sys_clock_timeout_handler'))

    def advance(self,delta,reason):
        assert delta>=0
        old=self.rtc;new=old+delta
        if old>>24!=new>>24:
            self.reg[N.RTC+0x104]=1
        if self.reg.get(N.RTC+0x344,0)&0x10000:
            cc=self.reg.get(N.RTC+0x540,0)&MASK
            distance=(cc-(old&MASK))&MASK
            if 0<distance<=delta:
                self.reg[N.RTC+0x140]=1
                self.clock_events.append(dict(kind='compare_latched',counter=old+distance,
                    compare=cc,reason=reason))
        self.rtc=new
        if delta:
            self.clock_events.append(dict(kind='advance',before=old,after=new,reason=reason))

    def code(self,cpu,pc,size,data):
        if self.phase=='read':
            if (self.case.get('fault')=='timeout' and pc==0x14e0
                    and not self.in_irq and not self.timeout_delivered):
                assert cpu.reg_read(N.A.UC_ARM_REG_BASEPRI)==0
                distance=(self.reg.get(N.RTC+0x540,0)-(self.rtc&MASK))&MASK
                assert 0<distance<(1<<23)
                self.advance(distance+1,'completion deadline expires while TWIM is stuck')
                assert self.reg.get(N.RTC+0x300,0)&0x10000
                assert self.reg.get(N.RTC+0x140,0)==1
                self.delivery_kind='rtc';self.deliver=True;cpu.emu_stop();return
            if pc==self.fw.resolve('z_nrf_rtc_timer_read'):
                self.timer_return.append(cpu.reg_read(N.A.UC_ARM_REG_LR)&~1)
            if self.timer_return and pc==self.timer_return[-1]:
                self.timer_return.pop()
                value=cpu.reg_read(N.A.UC_ARM_REG_R0)|(cpu.reg_read(N.A.UC_ARM_REG_R1)<<32)
                assert self.last_timer_value is None or value>=self.last_timer_value,(
                    'non-monotonic firmware time',self.last_timer_value,value)
                self.last_timer_value=value;self.time_reads.append(value)
        return super().code(cpu,pc,size,data)

    def mmio(self,cpu,access,address,size,value,data):
        write=access==N.U.UC_MEM_WRITE
        if (write and address in (N.TWIM,N.TWIM+8) and value
                and self.case.get('fault')=='timeout' and self.phase=='read'):
            self.reg[address]=value
            self.events.append(dict(phase=self.phase,pc=hex(cpu.reg_read(N.A.UC_ARM_REG_PC)),
                write=write,address=hex(address),size=size,value=value))
            return
        if N.RTC<=address<N.RTC+0x1000:
            if write:
                if address==N.RTC+0x540 and self.phase=='read':
                    self.compare_writes+=1
                    if self.compare_writes==1 and 'compare_margin_ticks' in self.case:
                        margin=self.case['compare_margin_ticks']
                        distance=(value-(self.rtc&MASK))&MASK
                        assert distance>=margin and distance<(1<<23)
                        self.advance(distance-margin,'CPU pause before first compare write')
                prior=self.reg.get(address,0);self.reg[address]=value
                if address in (N.RTC+0x304,N.RTC+0x344):
                    self.reg[address]=prior|value
                    if address==N.RTC+0x304:self.reg[N.RTC+0x300]=self.reg.get(N.RTC+0x300,0)|value
                elif address in (N.RTC+0x308,N.RTC+0x348):
                    target=address-8 if address==N.RTC+0x308 else address-4
                    self.reg[target]=self.reg.get(target,0)&~value
            else:
                if address==N.RTC+0x504:
                    self.read_clock+=1
                    step=self.case.get('rtc_step',1)
                    self.advance(step,'counter read interval')
                    value=self.rtc&MASK
                else:value=self.reg.get(address,0)
                cpu.mem_write(address,value.to_bytes(size,'little'))
            self.events.append(dict(phase=self.phase,pc=hex(cpu.reg_read(N.A.UC_ARM_REG_PC)),
                write=write,address=hex(address),size=size,value=value))
            return
        if not write and address in (0x50842510,0x50842810):
            self.gpio_reads+=1
            low=(self.phase=='read' and self.gpio_reads<=self.case.get('sda_low_reads',0))
            # Fixed firmware pins: P1.03 SCL, P1.02 SDA. A peripheral may
            # hold SDA low through up to nine recovery clock pulses.
            value=0xffffffff & (~(1<<2) if low and address==0x50842810 else 0xffffffff)
            cpu.mem_write(address,value.to_bytes(size,'little'))
            event=dict(phase=self.phase,pc=hex(cpu.reg_read(N.A.UC_ARM_REG_PC)),
                write=False,address=hex(address),size=size,value=value)
            self.events.append(event);self.gpio_events.append(event);return
        return super().mmio(cpu,access,address,size,value,data)

    def invoke(self,name,args=(),stack=0x2007a000):
        cpu=self.cpu;cpu.reg_write(N.A.UC_ARM_REG_SP,stack);cpu.reg_write(N.A.UC_ARM_REG_LR,N.STOP|1)
        for reg,v in zip(N.REGS[:4],args[:4]):cpu.reg_write(reg,v)
        for i,v in enumerate(args[4:]):self.write(stack+4*i,v)
        pc=self.fw.resolve(name)
        while True:
            cpu.emu_start(pc|1,N.STOP,count=250000)
            pc=cpu.reg_read(N.A.UC_ARM_REG_PC)&~1
            if not self.deliver:break
            self.deliver=False;self.pending=False
            snapshot={r:cpu.reg_read(r) for r in N.REGS}
            self.trace.append(0xffffffff);self.previous=None;self.in_irq=True
            rtc=self.delivery_kind=='rtc';phase=self.phase
            if rtc:
                # RTC ISR is outside the frozen direct-callee/TWIM closure.
                # Execute it for timeout state, but do not count its helpers
                # as transaction-coverage witnesses.
                self.phase='timer_irq';self.timeout_delivered=True
            cpu.reg_write(N.A.UC_ARM_REG_XPSR,(snapshot[N.A.UC_ARM_REG_XPSR]&~511)|(37 if rtc else 25))
            self.invoke('rtc_nrf_isr' if rtc else 'nrfx_twim_1_irq_handler',stack=0x20079000)
            self.phase=phase
            self.irq_log.append(dict(interrupted_pc=hex(pc),kind='rtc_timeout' if rtc else 'twim',
                kernel_current=hex(self.read(N.KERNEL+8)),ready_cache=hex(self.read(N.KERNEL+0x14)),
                main_flags=int(cpu.mem_read(N.MAIN+13,1)[0])))
            self.in_irq=False;self.previous=None;self.trace.append(0xffffffff)
            for reg,value in snapshot.items():cpu.reg_write(reg,value)
            assert self.read(N.KERNEL+8)==self.read(N.KERNEL+0x14)==N.MAIN
            self.delivery_kind='twim'
        if pc!=N.STOP:raise RuntimeError('did not return: %s at %#x'%(name,pc))
        return N.s32(cpu.reg_read(N.A.UC_ARM_REG_R0))

    def run(self):
        result=super().run()
        result.update(clock_events=self.clock_events,firmware_time_reads=self.time_reads,
            clock_monotonic=all(a<=b for a,b in zip(self.time_reads,self.time_reads[1:])),
            gpio_inputs=self.gpio_events,physical_validations_added=0,
            limitations=['Model only; inherited host IRQ bridge, not a full NVIC model.',
                'RTC compare/overflow events latch while delivery is deferred during the transaction.',
                'Original clock callback establishes the initialized epoch/anchor; no full boot.'])
        assert result['clock_monotonic']
        N.save(self.out/'result.json',result);return result

def cases():
    out=[dict(label='same_counter',rtc_step=0),
         dict(label='past_deadline',rtc_step=16384),
         dict(label='long_unannounced',rtc_start=0x900000),
         dict(label='overflow_delayed',rtc_start=0xfffff8,last_count=0xd00000,rtc_step=8),
         dict(label='sda_low_nine_pulses',sda_low_reads=9),
         dict(label='sda_low_three_pulses',sda_low_reads=3)]
    for margin in (1,2,3):
        for step in (0,1,2,3,4):
            out.append(dict(label='compare_margin%d_step%d'%(margin,step),
                compare_margin_ticks=margin,rtc_step=step))
    for case in out:case.update(delivery='after_pend',fault=('timeout' if 'sda_low_reads' in case else 'normal'))
    return out

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--formal',action='store_true')
    args=p.parse_args();args.out=args.out.resolve();args.out.mkdir(parents=True,exist_ok=False)
    gaps={(int(r['source'],16),int(r['destination'],16)) for r in csv.DictReader(
        (ROOT/'revision_artifacts/mpu_native_model_20261019/audit_v1/unobserved.csv').open())
        if r['scope']=='mpu6050.native.default'}
    rows=[];added=set();manifests=[]
    chosen=cases()
    if args.formal:chosen=[c for c in chosen if not c['label'].startswith('compare_') or c['label'] in ('compare_margin1_step0','compare_margin1_step1')]
    for case in chosen:
        try:
            m=Machine(case,args.out/case['label']);result=m.run()
            edges={(int(e['source'],16),int(e['destination'],16)) for e in result['edges']}
            new=edges&gaps;added|=new
            row=dict(case=case,complete=True,new_edges=[[hex(a),hex(b)] for a,b in sorted(new)])
            if args.formal:
                repeat=Machine(dict(case),args.out/'repeat'/case['label']);again=repeat.run()
                for key in ['edges','result','payload_oracle_match','clock_events','firmware_time_reads','irq_delivery']:
                    assert result[key]==again[key],key
                for file in ['read.pc.gz','mmio.json.gz']:
                    assert gzip.open(str(m.out/file),'rb').read()==gzip.open(str(repeat.out/file),'rb').read()
                manifests.append(dict(case=case,result=str((m.out/'result.json').relative_to(args.out)),
                    result_sha256=N.sha(m.out/'result.json'),
                    repeat_result=str((repeat.out/'result.json').relative_to(args.out)),
                    repeat_result_sha256=N.sha(repeat.out/'result.json'),repeat_pc_and_mmio_identical=True))
                del repeat
        except Exception as e:row=dict(case=case,complete=False,error=repr(e))
        rows.append(row);N.save(args.out/'progress.json',dict(cases=rows,
            new_edges=[[hex(a),hex(b)] for a,b in sorted(added)]))
        print(case['label'],row.get('new_edges',row.get('error')),'union',len(added),flush=True)
        del m;gc.collect()
    if args.formal:
        assert all(r['complete'] for r in rows),rows
        N.save(args.out/'manifest.json',dict(complete=True,cases=manifests,elf_sha256=N.EXPECTED,
            script_sha256=N.sha(Path(__file__).resolve()),
            dependency_sha256=N.sha(ROOT/'tools/model_native_mpu6050_coverage.py'),
            physical_validations_added=0,evidence_class='model_only',
            original_transaction_scope_unchanged=True,rtc_isr_executed_but_excluded_from_transaction_trace=True))

if __name__=='__main__':main()
