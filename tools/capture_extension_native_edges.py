#!/usr/bin/env python3
"""Observe original ADC/SPI event branches on physical M33 without patching code.

Normal IRQs originate from the actual peripherals. The idle-IRQ case writes
NVIC pending (privileged fault stimulus) while verified physical event values
remain zero; it does not fabricate device status. These are supplemental native
witnesses, not new recorder paths, synthesis results, or performance timings.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import struct
import time

import pylink
import serial
from elftools.elf.elffile import ELFFile
from analyze_extension_coverage import BUILD, ELF_SHA
from run_original_mpu_nack import hw_breakpoint
from run_tfm_probe import ROOT, PROBE_SERIAL, backup_flash, digest, jlink
from summarize_revision import write_json

OPERATIONS={5:dict(irq=14,branch=0x2182,event=0x5000e104,register=2,length=2,
                   destinations={0:0x2244,1:0x2184}),
            6:dict(irq=10,branch=0x8f9e,event=0x5000a118,register=0,length=4,
                   destinations={0:0x8fae,1:0x8fa0})}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat',type=int,default=3)
    args=parser.parse_args()
    if not 1<=args.repeat<=3:parser.error('Repeat must be 1..3')
    build=json.loads((BUILD/'build.json').read_text())
    if build['build_status']!='passed' or digest(BUILD/'zephyr.elf')!=ELF_SHA:
        raise ValueError('Pinned image identity mismatch')
    for name,info in build['binaries'].items():
        if digest(BUILD/name)!=info['sha256']:raise ValueError('Build artifact changed')
    with (BUILD/'zephyr.elf').open('rb') as handle:
        symbols={s.name:(s['st_value'],s['st_size']) for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols()}
    entry=symbols['td_transaction'][0]&~1
    if entry!=0x618 or not 0<len((BUILD/'zephyr.bin').read_bytes())<=0x100000:
        raise ValueError('Unexpected image address/size')
    out=ROOT/'revision_artifacts/extensions'/('native_event_witnesses_'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()))
    out.mkdir()
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    meta=dict(build=str(BUILD.relative_to(ROOT)),build_sha256=digest(BUILD/'build.json'),elf_sha256=ELF_SHA,
        runner_sha256=digest(Path(__file__)),repeat=args.repeat,runs=[],restored=False,
        evidence_class='Physical CPU selected branch witnesses; normal and privileged NVIC-pending stimulus; no new recorder execution.',
        timing_scope='Debugger-instrumented execution; never a runtime latency sample.')
    def save():write_json(out/'manifest.json',meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup);save()
        try:
            result=jlink(['h','loadbin %s 0x0'%(BUILD/'zephyr.bin'),'verifybin %s 0x0'%(BUILD/'zephyr.bin')],out/'flash.log')
            if 'Verify successful.' not in result:raise RuntimeError('Flash identity not verified')
            for repeat in range(1,args.repeat+1):
                for op,desc in sorted(OPERATIONS.items()):
                    for case in ['normal','idle_irq']:
                        directory=out/('op%d-%s-r%02d'%(op,case,repeat));directory.mkdir()
                        row=dict(operation=op,case=case,repeat=repeat,passed=False,edges=[])
                        probe=pylink.JLink();ports=[];received=[bytearray(),bytearray()]
                        def drain():
                            for i,port in enumerate(ports):received[i].extend(port.read(16384))
                        def wait_halt(seconds):
                            deadline=time.monotonic()+seconds
                            while time.monotonic()<deadline:
                                drain()
                                if probe.halted():return
                                time.sleep(.005)
                            raise RuntimeError('Expected hardware breakpoint not reached')
                        def witness(pc,event,register,expected_value,expected_destination):
                            wait_halt(5)
                            here=probe.register_read(15)&~1
                            if here!=pc:raise RuntimeError('Unexpected stop PC: %#x'%here)
                            xpsr=probe.register_read('XPSR')
                            event_value=probe.memory_read32(event,1)[0]
                            compared=probe.register_read(register)
                            record=dict(source=hex(pc),event_address=hex(event),event_value=event_value,
                                compared_register='R%d'%register,compared_value=compared,xpsr=hex(xpsr),
                                active_exception=xpsr&0x1ff,expected_exception=desc['irq']+16,
                                instruction_hex=bytes(probe.memory_read8(pc,2)).hex())
                            if event_value!=expected_value or compared!=expected_value or xpsr&0x1ff!=desc['irq']+16:
                                row['failed_witness']=record
                                raise RuntimeError('Physical event, operand or native exception context mismatch')
                            probe.step()
                            record['destination']=hex(probe.register_read(15)&~1)
                            record['branch_taken_as_expected']=int(record['destination'],0)==expected_destination
                            row['edges'].append(record)
                            if not record['branch_taken_as_expected']:raise RuntimeError('Native edge differs from event predicate')
                        try:
                            ports=[serial.Serial('/dev/ttyACM%d'%i,115200,timeout=0) for i in range(2)]
                            for port in ports:port.reset_input_buffer()
                            probe.open(serial_no=int(PROBE_SERIAL));probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                            probe.connect('NRF5340_XXAA_APP',speed=4000);probe.exec_command('SetEnableMemCache = 0')
                            probe.reset(halt=True);probe.breakpoint_clear_all()
                            row['entry_breakpoint']=hw_breakpoint(probe,entry)
                            probe.restart();wait_halt(20)
                            if probe.register_read(15)&~1!=entry:raise RuntimeError('Transaction entry not reached')
                            row['fresh_hardware_entry']=True
                            row['entry_xpsr']=probe.register_read('XPSR')
                            if row['entry_xpsr']&0x1ff:raise RuntimeError('Entry not in thread mode')
                            caller=probe.register_read(14)&~1;row['caller_return']=hex(caller)
                            probe.register_write(0,op);probe.breakpoint_clear_all()
                            row['branch_breakpoint']=hw_breakpoint(probe,desc['branch'])
                            if case=='idle_irq':
                                pending=probe.memory_read32(0xe000e200,1)[0]
                                enabled=probe.memory_read32(0xe000e100,1)[0]
                                events={hex(a):probe.memory_read32(a,1)[0] for a in (
                                    [0x5000e104,0x5000e110] if op==5 else [0x5000a118])}
                                row['stimulus']=dict(nvic_pending_before=pending,nvic_enabled=enabled,
                                    events_before=events,writes=[['0xe000e200',1<<desc['irq']]],
                                    scope='Privileged NVIC pending write, no device-event write and no REE-capability claim.')
                                if pending&(1<<desc['irq']) or not enabled&(1<<desc['irq']) or any(events.values()):
                                    raise RuntimeError('IRQ/event not idle before spurious-IRQ stimulus')
                                probe.memory_write32(0xe000e200,[1<<desc['irq']])
                            probe.restart()
                            value=int(case=='normal')
                            witness(desc['branch'],desc['event'],desc['register'],value,desc['destinations'][value])
                            probe.breakpoint_clear_all()
                            if case=='idle_irq' and op==5:
                                row['secondary_breakpoint']=hw_breakpoint(probe,0x224a)
                                probe.restart();witness(0x224a,0x5000e110,1,0,0x2234)
                                probe.breakpoint_clear_all()
                            row['return_breakpoint']=hw_breakpoint(probe,caller)
                            probe.restart();wait_halt(5)
                            if probe.register_read(15)&~1!=caller:raise RuntimeError('Transaction did not return to its caller')
                            row['return_value']=probe.register_read(0)
                            row['output_length']=probe.memory_read32(symbols['td_output_length'][0],1)[0]
                            if row['output_length']!=desc['length']:raise RuntimeError('Output length mismatch')
                            raw=bytes(probe.memory_read8(symbols['td_output'][0],desc['length']))
                            (directory/'output.bin').write_bytes(raw);row['output_sha256']=digest(directory/'output.bin')
                            row['output_hex']=raw.hex()
                            row['output_valid']=(0<=struct.unpack('<h',raw)[0]<=4095) if op==5 else raw[1:]==bytes.fromhex('c22817')
                            row['returned_thread_mode']=not (probe.register_read('XPSR')&0x1ff)
                            row['passed']=bool(row['return_value']==0 and row['output_valid'] and row['returned_thread_mode'])
                        except Exception as error:row['error']=str(error)
                        finally:
                            try:probe.halt();probe.breakpoint_clear_all()
                            except Exception:pass
                            probe.close()
                            for i,port in enumerate(ports):
                                received[i].extend(port.read(16384));port.close();(directory/('ttyACM%d.log'%i)).write_bytes(received[i])
                            write_json(directory/'result.json',row)
                            meta['runs'].append(dict(row,directory=str(directory),result_sha256=digest(directory/'result.json')));save()
                        print('op%d %s r%d: passed=%s edges=%s error=%s'%(op,case,repeat,row['passed'],
                              [(e['source'],e['destination']) for e in row['edges']],row.get('error')),flush=True)
                        if not row['passed']:raise RuntimeError('Native witness precondition failed; retain failed pilot')
        except Exception as error:meta['error']=str(error);save()
        finally:
            restored=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in restored;save()
    print('Evidence: '+str(out),flush=True)
    return int(not meta['restored'] or 'error' in meta)


if __name__=='__main__':raise SystemExit(main())
