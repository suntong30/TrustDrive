#!/usr/bin/env python3
"""Execute unchanged OV2640 driver ELFs with an explicit SCCB API model.

No pixel capture, RTOS boot, MCU bus-controller execution or hardware validation
is inferred. Driver retry and configuration instructions execute unchanged.
"""
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import struct
import unicorn as uc
from unicorn import arm_const as arm
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware, CONDITIONS, base

REGISTERS=[arm.UC_ARM_REG_R0,arm.UC_ARM_REG_R1,arm.UC_ARM_REG_R2,arm.UC_ARM_REG_R3]
RGB565=0x50424752
JPEG=0x4745504a

def u32(v):return struct.pack('<I',v&0xffffffff)
def s32(v):return v if v<0x80000000 else v-0x100000000
def sha(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()


class CameraSubject:
    def __init__(self,path,platform):
        self.path=Path(path);self.platform=platform;self.digest=sha(path);self.fw=Firmware(path)
        with self.path.open('rb') as stream:
            elf=ELFFile(stream)
            self.segments=[(x['p_vaddr'],x['p_memsz'],x.data()) for x in elf.iter_segments() if x['p_type']=='PT_LOAD']
            self.symbols={x.name:(x['st_value'],x['st_size']) for x in elf.get_section_by_name('.symtab').iter_symbols() if x.name}
            layouts={}
            for unit in elf.get_dwarf_info().iter_CUs():
                for die in unit.iter_DIEs():
                    if die.tag!='DW_TAG_structure_type' or not die.attributes.get('DW_AT_name') or not die.attributes.get('DW_AT_byte_size'):continue
                    name=die.attributes['DW_AT_name'].value.decode()
                    if name not in ['device','i2c_msg','video_format']:continue
                    item=dict(size=die.attributes['DW_AT_byte_size'].value,fields={x.attributes['DW_AT_name'].value.decode():x.attributes['DW_AT_data_member_location'].value
                        for x in die.iter_children() if x.tag=='DW_TAG_member' and x.attributes.get('DW_AT_data_member_location')})
                    if name in layouts and layouts[name]!=item:raise ValueError('Ambiguous structure layout')
                    layouts[name]=item
            self.layouts=layouts
        expected={'device':(20,{'name':0,'config':4,'api':8,'state':12,'data':16}),
            'i2c_msg':(12,{'buf':0,'len':4,'flags':8}),
            'video_format':(16,{'pixelformat':0,'width':4,'height':8,'pitch':12})}
        for name,(size,fields) in expected.items():
            if layouts[name]['size']!=size or any(layouts[name]['fields'].get(k)!=v for k,v in fields.items()):
                raise ValueError('Unsupported '+name+' ABI')
        api=self.symbols['ov2640_driver_api'][0]
        matches=[a for name,(a,n) in self.symbols.items() if name.startswith('__device_dts_ord_') and n==20 and self.word(a+8)==api]
        if len(matches)!=1:raise ValueError('Ambiguous camera device')
        self.device=matches[0];self.config=self.word(self.device+4);self.data=self.word(self.device+16)
        self.bus=self.word(self.config);self.bus_state=self.word(self.bus+12)
        self.flash=0 if platform=='nrf' else 0x10000000
        self.ram=0x20000000 if platform=='nrf' else 0x30000000
        self.branch_sites={pc for pc,insn in self.fw.instructions.items() if base(insn) in CONDITIONS and pc not in self.fw.predicated}
        self.bus_transfer='i2c_nrfx_twim_transfer' if platform=='nrf' else 'mcux_flexcomm_transfer'
        self.bus_configure='i2c_nrfx_twim_configure' if platform=='nrf' else 'mcux_flexcomm_configure'

    def read(self,address,size):
        for a,n,data in self.segments:
            if a<=address and address+size<=a+len(data):return data[address-a:address-a+size]
        raise ValueError('ELF data unavailable at '+hex(address))

    def word(self,address):return struct.unpack('<I',self.read(address,4))[0]


class SCCBModel:
    def __init__(self,case):
        self.case=case;self.bank=0;self.regs=[bytearray(256),bytearray(256)]
        self.fault=case.get('fault','none');self.fault_attempts=0
        self.regs[1][0x0a]=case.get('pid',0x26);self.regs[1][0x0b]=case.get('version',0x42)
        self.attempts=0;self.failures=0;self.successes=0;self.fault_hits=0;self.resets=0

    def transfer(self,request):
        self.attempts+=1
        messages=request['messages'];is_read=len(messages)==2
        reg=bytes.fromhex(messages[0]['write_hex'])[0]
        self.fault_attempts+=1;kind=self.fault
        should_fail=(kind=='all' or kind=='read_only' and is_read or
            kind=='first_two' and self.fault_attempts<=2 or
            kind=='after_12' and self.attempts>=12 or
            kind=='default_table' and not is_read and self.bank==0 and reg==0x2c or
            kind=='resolution_table' and not is_read and self.bank==1 and reg==0x03)
        event=dict(bank_before=self.bank,register=reg,read=is_read,attempt=self.attempts)
        if should_fail:
            self.failures+=1;self.fault_hits+=1
            return dict(return_value=-5,read_payloads=[],model_event=dict(event,failed=True))
        self.successes+=1;reads=[]
        if is_read:reads=[bytes([self.regs[self.bank][reg]]).hex()]
        else:
            value=bytes.fromhex(messages[0]['write_hex'])[1]
            if reg==0xff:
                if value not in [0,1]:raise ValueError('Unsupported OV2640 register bank')
                self.bank=value
            elif self.bank==1 and reg==0x12 and value&0x80:
                pid,ver=self.regs[1][0x0a],self.regs[1][0x0b]
                self.regs=[bytearray(256),bytearray(256)];self.regs[1][0x0a]=pid;self.regs[1][0x0b]=ver
                self.resets+=1
            elif not (self.bank==1 and reg in (0x0a,0x0b)):self.regs[self.bank][reg]=value
        return dict(return_value=0,read_payloads=reads,model_event=dict(event,failed=False,bank_after=self.bank))

    def summary(self):
        r=self.regs[0]
        return dict(bank=self.bank,attempts=self.attempts,failures=self.failures,successes=self.successes,
            fault_hits=self.fault_hits,resets=self.resets,banks_hex=[bytes(x).hex() for x in self.regs],
            output_width=4*(r[0x5a]+((r[0x5c]&3)<<8)),
            output_height=4*(r[0x5b]+((r[0x5c]&4)<<6)),image_mode=r[0xda])


class CameraMachine:
    def __init__(self,subject,case,directory,replay=None):
        self.subject=subject;self.case=case;self.directory=Path(directory);self.directory.mkdir(parents=True)
        self.cpu=uc.Uc(uc.UC_ARCH_ARM,uc.UC_MODE_THUMB|uc.UC_MODE_MCLASS)
        self.cpu.mem_map(subject.flash,0x100000);self.cpu.mem_map(subject.ram,0x80000)
        for address,size,data in subject.segments:
            if data:self.cpu.mem_write(address,data)
        self.cpu.mem_protect(subject.flash,0x100000,uc.UC_PROT_EXEC|uc.UC_PROT_READ)
        self.stop=subject.flash+0xff000;self.stack=subject.ram+0x7b000;self.scratch=subject.ram+0x7c000
        self.cpu.mem_write(subject.ram+0x70000,b'\xa5'*0x10000)
        # Explicit post-bootstrap precondition, not a simulated RTOS boot.
        self.cpu.mem_write(subject.bus_state,bytes([0,0 if case.get('bus_not_ready') else 1]))
        self.model=SCCBModel(case);self.events=[];self.replay=replay;self.replay_pos=0
        self.calls=[];self.instructions=0;self.callback_error=None;self.trace=None
        self.previous=None;self.edges=Counter();self.phase='idle';self.shims=Counter()
        self.shim_addresses={subject.symbols[name][0]&~1:name for name in
            [subject.bus_transfer,subject.bus_configure,'z_impl_k_sleep']}
        self.cpu.hook_add(uc.UC_HOOK_CODE,self.safe_code)

    def safe_code(self,*args):
        try:self.on_code(*args)
        except Exception as exc:self.callback_error=repr(exc);self.cpu.emu_stop()

    def exchange(self,request):
        if self.replay is not None:
            if self.replay_pos>=len(self.replay):raise ValueError('Transcript exhausted')
            event=self.replay[self.replay_pos];self.replay_pos+=1
            if request!=event['request']:raise ValueError('API transcript request mismatch')
            response=event['response']
        else:
            if request['kind']=='sccb_transfer':response=self.model.transfer(request)
            elif request['kind']=='bus_configure':response=dict(return_value=-5 if self.case.get('configure_error') else 0)
            elif request['kind']=='sleep':response=dict(return_value=0)
            else:raise ValueError('Unknown model boundary')
        self.events.append(dict(request=request,response=response))
        return response

    def on_code(self,cpu,pc,size,user):
        self.instructions+=1;word=u32(pc);self.trace.write(word);self.trace_hash.update(word)
        if self.previous in self.subject.branch_sites:self.edges[(self.previous,pc)]+=1
        self.previous=pc
        if pc not in self.shim_addresses:return
        name=self.shim_addresses[pc];self.shims[name]+=1
        args=[cpu.reg_read(r) for r in REGISTERS]
        request=dict(phase=self.phase,pc=pc,instruction=self.instructions,arguments=args)
        if name==self.subject.bus_transfer:
            bus,ptr,count,address=args
            if bus!=self.subject.bus or address!=0x30 or count not in [1,2]:raise ValueError('Unknown SCCB transaction')
            messages=[]
            for i in range(count):
                buf,n,flags=struct.unpack('<IIH',bytes(cpu.mem_read(ptr+12*i,10)))
                if n not in [1,2] or not self.subject.ram<=buf<self.subject.ram+0x80000-n:raise ValueError('Invalid SCCB buffer')
                messages.append(dict(buffer=buf,size=n,flags=flags,write_hex=None if flags&1 else bytes(cpu.mem_read(buf,n)).hex()))
            if count==1:
                if messages[0]['size']!=2 or messages[0]['flags']&1:raise ValueError('Unknown SCCB write')
            elif messages[0]['size']!=1 or messages[0]['flags']&1 or messages[1]['size']!=1 or not messages[1]['flags']&1:
                raise ValueError('Unknown SCCB read')
            request.update(kind='sccb_transfer',messages=messages)
            response=self.exchange(request)
            if response['return_value']==0:
                readers=[m for m in messages if m['flags']&1]
                if len(readers)!=len(response['read_payloads']):raise ValueError('Missing read result')
                for m,payload in zip(readers,response['read_payloads']):
                    value=bytes.fromhex(payload)
                    if len(value)!=m['size']:raise ValueError('Incorrect read payload size')
                    cpu.mem_write(m['buffer'],value)
        else:
            request['kind']='bus_configure' if name==self.subject.bus_configure else 'sleep'
            response=self.exchange(request)
        cpu.reg_write(arm.UC_ARM_REG_R0,response['return_value']&0xffffffff)
        cpu.reg_write(arm.UC_ARM_REG_PC,cpu.reg_read(arm.UC_ARM_REG_LR))

    def call(self,name,args=(),phase=None,budget=150000):
        self.phase=phase or name;self.previous=None;self.edges=Counter();self.callback_error=None
        self.trace_hash=hashlib.sha256();start=self.instructions;event_start=len(self.events)
        path=self.directory/('%02d_%s.pc.gz'%(len(self.calls),self.phase))
        self.trace=gzip.open(str(path),'wb');self.cpu.reg_write(arm.UC_ARM_REG_SP,self.stack)
        self.cpu.reg_write(arm.UC_ARM_REG_LR,self.stop|1)
        for reg,value in zip(REGISTERS,args):self.cpu.reg_write(reg,value&0xffffffff)
        error=None
        try:self.cpu.emu_start(self.subject.symbols[name][0]|1,self.stop,count=budget)
        except Exception as exc:error=str(exc)
        finally:self.trace.close();self.trace=None
        if self.callback_error:error=self.callback_error
        pc=self.cpu.reg_read(arm.UC_ARM_REG_PC)&~1
        row=dict(function=name,phase=self.phase,arguments=list(args),returned=pc==self.stop,
            return_value=s32(self.cpu.reg_read(arm.UC_ARM_REG_R0)),final_pc=hex(pc),
            instruction_budget=budget,instructions=self.instructions-start,pc_trace=path.name,
            pc_trace_sha256=sha(path),uncompressed_pc_sha256=self.trace_hash.hexdigest(),
            edges=[dict(source=hex(a),destination=hex(b),count=n) for (a,b),n in sorted(self.edges.items())],
            events_begin=event_start,events_end=len(self.events),error=error,
            cached_format=list(struct.unpack('<4I',bytes(self.cpu.mem_read(self.subject.data,16)))),
            sccb_state=self.model.summary() if self.replay is None else None)
        self.calls.append(row)
        if error:raise RuntimeError(error)
        return row

    def run(self):
        dev=self.subject.device
        for step in self.case['steps']:
            if 'fault' in step:
                self.model.fault=step['fault'];self.model.fault_attempts=0
            op=step['operation'];phase=step.get('label',op)
            if op=='init':self.call('ov2640_init_0',[dev],phase)
            elif op=='format':
                pixel,width,height,pitch=step['format'];self.cpu.mem_write(self.scratch,struct.pack('<4I',pixel,width,height,pitch))
                self.call('ov2640_set_fmt',[dev,0xfffffffc,self.scratch],phase)
            elif op=='configure':self.call('e1_camera_configure',[step['width'],step['height']],phase)
            elif op=='control':self.call('ov2640_set_ctrl',[dev,step['cid'],step['value']],phase)
            elif op=='get_format':
                self.cpu.mem_write(self.scratch,b'\xa5'*16);row=self.call('ov2640_get_fmt',[dev,0xfffffffc,self.scratch],phase)
                row['get_format']=list(struct.unpack('<4I',bytes(self.cpu.mem_read(self.scratch,16))))
            elif op=='caps':
                self.cpu.mem_write(self.scratch,b'\xa5'*32);row=self.call('ov2640_get_caps',[dev,0xfffffffc,self.scratch],phase)
                row['caps_pointer']=hex(struct.unpack('<I',bytes(self.cpu.mem_read(self.scratch,4)))[0])
            elif op=='enqueue':self.call('e1_camera_enqueue_probe',phase=phase)
            elif op in ['stream_start','stream_stop']:self.call('ov2640_'+op,[dev],phase)
            else:raise ValueError('Unknown declared camera operation')
        if self.replay is not None and self.replay_pos!=len(self.replay):raise ValueError('Unconsumed replay records')
        event_path=self.directory/'api_trace.json.gz'
        with gzip.open(str(event_path),'wb') as stream:stream.write(json.dumps(self.events,separators=(',',':')).encode())
        result=dict(platform=self.subject.platform,elf_sha256=self.subject.digest,case=self.case,
            mode='strict_api_transcript_playback' if self.replay is not None else 'stateful_sccb_model',
            evidence_class='simulation_at_sccb_api_boundary',calls=self.calls,shim_counts=dict(self.shims),
            api_trace_sha256=sha(event_path),state=self.model.summary() if self.replay is None else None,
            physical_validations_added=0,frames_captured=0,recorder_edges_added=0,symbolic_validations_added=0,
            generated_template_deployments_added=0)
        (self.directory/'result.json').write_text(json.dumps(result,indent=2)+'\n')
        return result
