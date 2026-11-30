#!/usr/bin/env python3
"""Transaction-scoped execution of unchanged ARM ELFs with explicit I/O models.

This is simulation, not TrustZone boot, physical validation, an original
TrustDrive recorder run, or secure-template synthesis. Only printf/psa_write
are host ABI shims; sensor, replay, GPIO, RTC and I2C instructions execute.
"""
import bisect
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import struct

import unicorn as uc
from unicorn import arm_const as arm
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware

TWIM=0x5000b000
RTC=0x50014000
GPIO0=0x50842500
GPIO1=0x50842800
MESSAGE=0x2007c000
STACK=0x2007b000
STOP=0x1ff000
# The model rejects every MMIO address outside this explicit service subset.
TWIM_OFFSETS={0,8,0x14,0x1c,0x20,0x104,0x124,0x148,0x15c,0x160,0x200,
    0x304,0x308,0x4c4,0x500,0x508,0x50c,0x524,0x534,0x538,0x53c,0x540,
    0x544,0x548,0x54c,0x550,0x588}
RTC_OFFSETS={0,4,8,0x140,0x304,0x308,0x344,0x348,0x504,0x508,0x540}
PROFILE={
 'mpu9250':dict(address=0x68,identity_reg=0x75,identity=0x71,status=0x3a,ready=1,data_size=12,params='mpu9x50_params'),
 'mma845x':dict(address=0x1d,identity_reg=0x0d,identity=0x1a,status=0,ready=8,data_size=6,params='mma8x5x_params'),
 'mpl3115a2':dict(address=0x60,identity_reg=0x0c,identity=0xc4,status=0,ready=8,data_size=8,params='mpl3115a2_params'),
 'mag3110':dict(address=0x0e,identity_reg=7,identity=0xc4,status=0,ready=8,data_size=6,params='mag3110_params'),
 'dht11':dict(data_size=4,params='dht_params'),
}

def u32(value):return struct.pack('<I',value&0xffffffff)
def s32(value):return (value&0x7fffffff)-(value&0x80000000)
def trunc_div(a,b):return (abs(a)//b)*(-1 if a<0 else 1)

class Subject:
    def __init__(self,path,name):
        self.path=Path(path);self.name=name;self.fw=Firmware(path)
        self.digest=hashlib.sha256(self.path.read_bytes()).hexdigest()
        with self.path.open('rb') as stream:
            elf=ELFFile(stream)
            self.segments=[(s['p_vaddr'],s.data()) for s in elf.iter_segments() if s['p_type']=='PT_LOAD' and s['p_filesz']]
            self.symbols={s.name:(s['st_value'],s['st_size']) for s in elf.get_section_by_name('.symtab').iter_symbols() if s.name}
            layouts=[]
            for unit in elf.get_dwarf_info().iter_CUs():
                for die in unit.iter_DIEs():
                    if die.tag=='DW_TAG_typedef' and die.attributes.get('DW_AT_name') and die.attributes['DW_AT_name'].value==b'psa_msg_t':
                        target=die.get_DIE_from_attribute('DW_AT_type')
                        layouts.append((target.attributes['DW_AT_byte_size'].value,
                            {x.attributes['DW_AT_name'].value.decode():x.attributes['DW_AT_data_member_location'].value
                            for x in target.iter_children() if x.tag=='DW_TAG_member'}))
            if not layouts or any(x!=layouts[0] for x in layouts):raise ValueError('Ambiguous PSA message layout')
            self.message_size,self.message_fields=layouts[0]
            if self.message_size!=48 or self.message_fields['out_size']!=32:raise ValueError('Unsupported ABI layout')
        self.branch_sites=set()
        from trustdrive_edge_coverage import CONDITIONS,base
        for pc,insn in self.fw.instructions.items():
            if base(insn) in CONDITIONS and pc not in self.fw.predicated:self.branch_sites.add(pc)

class PeripheralModel:
    def __init__(self,machine,case):
        self.m=machine;self.case=case;self.name=machine.subject.name;self.profile=PROFILE[self.name]
        self.regs={};self.bank=bytearray(256);self.pointer=0;self.pending={};self.status_reads=0
        self.phase='setup';self.dma=[];self.reset_reads=0;self.payload_reads=0
        self.rtc_running=False;self.rtc_epoch_ns=0;self.rtc_initial=case.get('rtc_initial',0)
        self.rtc_last=self.rtc_initial;self.idle_ns=0
        self.dht_wave=[];self.dht_times=[];self.dht_low=None;self.dht_frames=[]
        self.wire_samples={};self.expected_fields={}
        self.init_payload()

    def init_payload(self):
        v=self.case.get('vector',0)
        values=[(4096,8192,12288),(-16384,0,16384),(-32768,32764,-16)][v]
        if self.name=='dht11':
            h,t=[(55,24),(75,12),(30,32)][v]
            self.dht_payload=[h,0,t,0,(h+t)&255]
            if self.case['kind']=='bad_checksum':self.dht_payload[-1]^=1
            self.expected_fields=dict(humidity=h*10,temperature=t*10)
            return
        p=self.profile;self.bank[p['identity_reg']]=p['identity'];self.bank[p['status']]=p['ready']
        if self.name=='mpu9250':
            self.bank[0x3b:0x41]=struct.pack('>3h',*values)
            gyro=tuple(reversed(values));self.bank[0x43:0x49]=struct.pack('>3h',*gyro)
            self.wire_samples=dict(accel=list(values),gyro=list(gyro))
            self.expected_fields=dict(accel=[trunc_div(x*2000,32767) for x in values],gyro=[trunc_div(x*2000,32767) for x in gyro])
        elif self.name in ('mma845x','mag3110'):
            self.bank[1:7]=struct.pack('>3h',*values);self.wire_samples=dict(xyz=list(values))
            self.expected_fields=dict(xyz=[trunc_div(x,16) for x in values] if self.name=='mma845x' else list(values))
        else:
            pressure=[100000,101325,85000][v];temp_raw=[6016,-2688,-64][v]
            self.bank[1:4]=(pressure*64).to_bytes(3,'big');self.bank[4:6]=struct.pack('>h',temp_raw)
            self.wire_samples=dict(pressure_pa=pressure,temp_raw=temp_raw)
            self.expected_fields=dict(pressure_pa=pressure,temperature_deci_c=trunc_div(temp_raw*10,256),status=p['ready'])

    def now(self):return self.m.instructions*self.case.get('instruction_ns',1000)+self.idle_ns

    def count(self):
        if not self.rtc_running or self.case['kind']=='rtc_stopped':return self.rtc_initial&0xffffff
        return (self.rtc_initial+(self.now()-self.rtc_epoch_ns)*32768//(1000000000*(self.regs.get(RTC+0x508,0)+1)))&0xffffff

    def advance_rtc(self):
        current=self.count()
        if self.rtc_running and self.case['kind']!='rtc_stopped':
            elapsed=(current-self.rtc_last)&0xffffff
            distance=(self.regs.get(RTC+0x540,0)-self.rtc_last)&0xffffff
            if 0<distance<=elapsed:self.regs[RTC+0x140]=1
        self.rtc_last=current

    def sensor_read(self,reg,size):
        p=self.profile;data=bytearray(self.bank[(reg+i)&255] for i in range(size))
        if reg==p['identity_reg'] and self.case['kind']=='wrong_identity':data[0]=0
        if self.name=='mma845x' and reg==0x2b and self.reset_reads:
            self.reset_reads-=1;data[0]=0x40 if self.reset_reads else 0
            if not self.reset_reads:self.bank[0x2b]=0
        if reg==p['status'] and self.phase=='read':
            self.status_reads+=1
            ready=self.case['kind']!='never_ready' and self.status_reads>self.case.get('ready_after',0)
            data[0]=p['ready'] if ready else 0
        return bytes(data)

    def finish(self,event):
        operation=self.pending.pop(event)
        if operation['direction']=='rx':
            data=operation['payload'];address=operation['ptr']
            self.m.effect(address,data)
            self.dma.append(dict(phase=self.phase,register=operation['register'],address=address,
                requested=operation['requested'],amount=len(data),payload_hex=data.hex()))
        self.regs[TWIM+operation['amount_register']]=operation['amount']
        if not operation.get('suppress_stop'):self.regs[event]=1
        self.regs[TWIM+(0x15c if operation['direction']=='rx' else 0x160)]=1
        if self.phase=='read' and self.case['kind']=='error_with_completion':
            self.regs[TWIM+0x124]=1;self.regs[TWIM+0x4c4]=4

    def transfer(self,receive):
        if self.regs.get(TWIM+0x500)!=6:raise ValueError('TWIM started without ENABLE=6')
        ptr=self.regs.get(TWIM+(0x534 if receive else 0x544),0)
        size=self.regs.get(TWIM+(0x538 if receive else 0x548),0)
        if not 0<size<=64 or not 0x20000000<=ptr<0x20080000-size:raise ValueError('Invalid modeled DMA request')
        if self.regs.get(TWIM+0x588)!=self.profile['address']:raise ValueError('Unexpected sensor address')
        fault=self.phase=='read'
        if fault and self.case['kind']=='address_nack':
            self.regs[TWIM+0x124]=1;self.regs[TWIM+0x4c4]=2;return
        if receive:
            payload=self.sensor_read(self.pointer,size)
            is_data=self.pointer!=self.profile['status'] and size>1
            if is_data:self.payload_reads+=1
            if fault and is_data and self.case['kind']=='short_data':payload=payload[:-1]
            event=TWIM+0x104
            op=dict(direction='rx',ptr=ptr,payload=payload,register=self.pointer,requested=size,
                amount=len(payload),amount_register=0x53c,
                suppress_stop=fault and is_data and self.case['kind']=='missing_stop')
        else:
            data=bytes(self.m.cpu.mem_read(ptr,size));self.pointer=data[0]
            for i,value in enumerate(data[1:]):self.bank[(self.pointer+i)&255]=value
            if self.name=='mma845x' and self.pointer==0x2b and len(data)>1 and data[1]&0x40:self.reset_reads=2
            event=TWIM+(0x148 if self.regs.get(TWIM+0x200,0)&0x100 else 0x104)
            op=dict(direction='tx',amount=size,amount_register=0x54c)
        op['remaining_polls']=self.case.get('completion_delay',0) if fault else 0
        self.pending[event]=op
        if not op['remaining_polls']:self.finish(event)

    def begin_dht(self):
        duration=(self.now()-self.dht_low)/1000 if self.dht_low is not None else 0
        self.dht_low=None
        if not 18000<=duration<=30000 or self.case['kind'] in ('no_response','stuck_low','stuck_high'):return
        # Aosong DHT11 V1.3, Table 4: typical values, all in microseconds.
        when=self.now()+self.case.get('response_delay_us',13)*1000
        wave=[(when,0),(when+83000,1),(when+170000,0)];when+=170000
        bits=[(value>>shift)&1 for value in self.dht_payload for shift in range(7,-1,-1)]
        if self.case['kind']=='truncated_frame':bits=bits[:16]
        for bit in bits:
            when+=54000;wave.append((when,1));when+=(71000 if bit else 24000);wave.append((when,0))
        wave.append((when+54000,1));self.dht_wave=wave;self.dht_times=[x[0] for x in wave]
        self.dht_frames.append(dict(phase=self.phase,host_low_us=duration,payload=self.dht_payload,
            bit_count=len(bits),edges_ns=wave))

    def gpio_input(self,base):
        value=0xffffffff
        for pin in range(32 if base==GPIO0 else 16):
            cnf=self.regs.get(base+0x200+pin*4,2)
            if cnf&2:level=0
            elif cnf&1:level=(self.regs.get(base+4,0)>>pin)&1
            else:level=1
            if self.name=='dht11' and base==GPIO0 and pin==19 and not cnf&1 and not cnf&2:
                if self.case['kind']=='stuck_low':level=0
                elif self.case['kind']=='stuck_high':level=1
                else:
                    ix=bisect.bisect_right(self.dht_times,self.now())-1
                    level=self.dht_wave[ix][1] if ix>=0 else 1
            if not level:value&=~(1<<pin)
        return value

    def access(self,address,write,value):
        known=(address-TWIM in TWIM_OFFSETS or address-RTC in RTC_OFFSETS or
            any(address-base in (4,8,12,16) or
                (base+0x200<=address<base+0x200+pins*4 and address%4==0)
                for base,pins in [(GPIO0,32),(GPIO1,16)]))
        if not known:raise ValueError('Unmodeled MMIO address: '+hex(address))
        self.advance_rtc()
        if write:
            prior=self.regs.get(address,0)
            if address in (GPIO0+8,GPIO0+12,GPIO1+8,GPIO1+12):
                base=GPIO0 if address<GPIO1 else GPIO1
                out=self.regs.get(base+4,0)
                self.regs[base+4]=out|value if address==base+8 else out&~value
                if self.name=='dht11' and base==GPIO0 and value&(1<<19):
                    if address==base+12:self.dht_low=self.now()
                    elif self.dht_low is not None:self.begin_dht()
            elif address==TWIM+0x4c4:self.regs[address]=prior&~value
            elif address in (TWIM+0x304,RTC+0x304,RTC+0x344):self.regs[address]=prior|value
            elif address in (TWIM+0x308,RTC+0x308,RTC+0x348):self.regs[address-4]=self.regs.get(address-4,0)&~value
            else:self.regs[address]=value
            if address==TWIM+8 and value:self.transfer(False)
            elif address==TWIM and value:self.transfer(True)
            elif address==RTC and value:self.rtc_running=True;self.rtc_epoch_ns=self.now();self.rtc_last=self.rtc_initial
            elif address==RTC+8 and value:self.rtc_initial=0;self.rtc_epoch_ns=self.now();self.rtc_last=0
            elif address==RTC+4 and value:self.rtc_initial=self.count();self.rtc_running=False
            return value
        if address in self.pending:
            op=self.pending[address]
            if op['remaining_polls']>0:op['remaining_polls']-=1
            else:self.finish(address)
        if address==RTC+0x504:return self.count()
        if address in (GPIO0+0x10,GPIO1+0x10):return self.gpio_input(address-0x10)
        return self.regs.get(address,0)

class Machine:
    def __init__(self,subject,case,directory,replay=None):
        self.subject=subject;self.case=case;self.directory=Path(directory);self.directory.mkdir(parents=True)
        self.cpu=uc.Uc(uc.UC_ARCH_ARM,uc.UC_MODE_THUMB|uc.UC_MODE_MCLASS)
        for address,size in [(0,0x200000),(0x20000000,0x80000),(TWIM,0x1000),(RTC,0x1000),(0x50842000,0x1000)]:
            self.cpu.mem_map(address,size)
        for address,data in subject.segments:self.cpu.mem_write(address,data)
        self.cpu.mem_protect(0,0x200000,uc.UC_PROT_READ|uc.UC_PROT_EXEC)
        self.cpu.mem_write(0x20070000,bytes([case.get('stack_fill',0)])*0x10000)
        self.instructions=0;self.events=[];self.effects=[];self.replay=replay;self.replay_pos=0
        self.model=PeripheralModel(self,case);self.shims=Counter();self.outputs=[];self.calls=[]
        self.trace=None;self.trace_hash=None;self.previous=None;self.edges=Counter();self.ended=False
        self.callback_error=None
        self.printf=subject.symbols['printf'][0]&~1;self.psa_write=subject.symbols['psa_write'][0]&~1
        self.cpu.hook_add(uc.UC_HOOK_CODE,self.safe_code)
        for lo,hi in [(TWIM,TWIM+0xfff),(RTC,RTC+0xfff),(0x50842000,0x50842fff)]:
            self.cpu.hook_add(uc.UC_HOOK_MEM_READ|uc.UC_HOOK_MEM_WRITE,self.safe_mmio,begin=lo,end=hi)

    def safe_code(self,*args):
        try:self.on_code(*args)
        except Exception as exc:
            self.callback_error=repr(exc);self.cpu.emu_stop()

    def safe_mmio(self,*args):
        try:self.on_mmio(*args)
        except Exception as exc:
            self.callback_error=repr(exc);self.cpu.emu_stop()

    def effect(self,address,data):
        self.cpu.mem_write(address,data);self.effects.append(dict(address=address,data_hex=data.hex()))

    def on_mmio(self,cpu,access,address,size,value,data):
        if size!=4:raise ValueError('Unmodeled MMIO access width')
        write=access==uc.UC_MEM_WRITE;self.effects=[]
        if self.replay is not None:
            if self.replay_pos>=len(self.replay):raise ValueError('Playback transcript exhausted')
            record=self.replay[self.replay_pos];self.replay_pos+=1
            if (record['write'],record['address'],record['size'])!=(write,address,size):raise ValueError('Playback access order mismatch')
            if write and record['value']!=value:raise ValueError('Playback write value mismatch')
            value=record['value']
            for effect in record['effects']:self.effect(effect['address'],bytes.fromhex(effect['data_hex']))
        else:value=self.model.access(address,write,value)
        if not write:cpu.mem_write(address,u32(value))
        self.events.append(dict(phase=self.model.phase,instruction=self.instructions,pc=cpu.reg_read(arm.UC_ARM_REG_PC),
            write=write,address=address,size=size,value=value&0xffffffff,effects=list(self.effects)))

    def on_code(self,cpu,pc,size,data):
        self.instructions+=1
        encoded=u32(pc);self.trace.write(encoded);self.trace_hash.update(encoded)
        if self.previous in self.subject.branch_sites:self.edges[(self.previous,pc)]+=1
        self.previous=pc
        if pc in (self.printf,self.psa_write):
            name='printf' if pc==self.printf else 'psa_write';self.shims[name]+=1
            if pc==self.psa_write:
                handle,index,ptr,length=[cpu.reg_read(reg) for reg in [arm.UC_ARM_REG_R0,arm.UC_ARM_REG_R1,arm.UC_ARM_REG_R2,arm.UC_ARM_REG_R3]]
                if index>1 or length>32:raise ValueError('Unmodeled PSA output')
                self.outputs.append(dict(handle=handle,index=index,pointer=ptr,size=length,
                    payload_hex=bytes(cpu.mem_read(ptr,length)).hex()))
            cpu.reg_write(arm.UC_ARM_REG_R0,0);cpu.reg_write(arm.UC_ARM_REG_PC,cpu.reg_read(arm.UC_ARM_REG_LR))

    def call(self,name,args=(),budget=60000):
        self.previous=None;self.edges=Counter();self.outputs=[];self.trace_hash=hashlib.sha256();self.callback_error=None
        start=self.instructions;first_event=len(self.events)
        path=self.directory/('%02d_%s.pc.gz'%(len(self.calls),name))
        self.trace=gzip.open(str(path),'wb')
        self.cpu.reg_write(arm.UC_ARM_REG_SP,STACK)
        self.cpu.reg_write(arm.UC_ARM_REG_LR,STOP|1)
        for reg,value in zip([arm.UC_ARM_REG_R0,arm.UC_ARM_REG_R1,arm.UC_ARM_REG_R2,arm.UC_ARM_REG_R3],args):self.cpu.reg_write(reg,value)
        error=None
        try:self.cpu.emu_start(self.subject.symbols[name][0]|1,STOP,count=budget)
        except Exception as exc:error=str(exc)
        finally:self.trace.close();self.trace=None
        if self.callback_error:error=self.callback_error
        pc=self.cpu.reg_read(arm.UC_ARM_REG_PC)&~1
        row=dict(function=name,phase=self.model.phase,returned=pc==STOP,return_value=s32(self.cpu.reg_read(arm.UC_ARM_REG_R0)),
            final_pc=hex(pc),instruction_budget=budget,instructions=self.instructions-start,
            pc_trace=path.name,pc_trace_sha256=hashlib.sha256(path.read_bytes()).hexdigest(),uncompressed_pc_sha256=self.trace_hash.hexdigest(),
            edges=[dict(source=hex(a),destination=hex(b),count=n) for (a,b),n in sorted(self.edges.items())],
            outputs=list(self.outputs),mmio_begin=first_event,mmio_end=len(self.events),error=error)
        self.calls.append(row)
        if error:raise RuntimeError(error)
        return row

    def message(self,data_size,status_size=4):
        words=[0,7,1,0,0,0,0,0,status_size,data_size,0,0]
        self.cpu.mem_write(MESSAGE,struct.pack('<12I',*words))

    def run(self):
        name=self.subject.name;p=PROFILE[name]
        a,n=self.subject.symbols['params'];source,size=self.subject.symbols[p['params']]
        if n!=size:raise ValueError('Parameter size mismatch')
        self.cpu.mem_write(a,bytes(self.cpu.mem_read(source,size)))
        self.call('replayer_rtc_init' if name=='dht11' else 'replayer_i2c_init')
        self.model.phase='init';self.message(p['data_size'])
        init=self.call('tfm_sensor_init',[MESSAGE],budget=250000)
        init_sensor=s32(int.from_bytes(bytes.fromhex(init['outputs'][0]['payload_hex']),'little')) if init['outputs'] else None
        if init['returned']:
            self.model.idle_ns+=self.case.get('inter_call_idle_us',2100000 if name=='dht11' else 0)*1000
            self.model.phase='read'
            self.message(p['data_size']-1 if self.case['kind']=='bad_data_size' else p['data_size'],
                0 if self.case['kind']=='bad_status_size' else 4)
            self.call('tfm_sensor_read',[MESSAGE],budget=400000 if name=='dht11' else 60000)
        if self.replay is not None and self.replay_pos!=len(self.replay):raise ValueError('Playback transcript not fully consumed')
        result=dict(subject=name,case=self.case,elf_sha256=self.subject.digest,evidence_class='modeled_peripheral_execution',
            mode='strict_mmio_transcript_playback' if self.replay is not None else 'stateful_model',
            init_sensor_status=init_sensor,calls=self.calls,shim_counts=dict(self.shims),
            status_register_reads=self.model.status_reads,model_dma=self.model.dma,
            model_dht_frames=self.model.dht_frames,wire_samples=self.model.wire_samples,
            expected_fields=self.model.expected_fields,physical_validations_added=0,
            model_controller_registers={hex(k):v for k,v in self.model.regs.items() if TWIM<=k<TWIM+0x1000})
        with gzip.open(str(self.directory/'mmio.json.gz'),'wb') as stream:stream.write(json.dumps(self.events,separators=(',',':')).encode())
        result['mmio_trace_sha256']=hashlib.sha256((self.directory/'mmio.json.gz').read_bytes()).hexdigest()
        (self.directory/'result.json').write_text(json.dumps(result,indent=2)+'\n')
        return result
