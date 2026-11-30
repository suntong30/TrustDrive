#!/usr/bin/env python3
"""Induce a physical address NACK in unchanged MPU code using hardware breakpoints.

The debugger changes only the slave-address argument on the second fetch.
The first fetch is a same-boot physical positive control. No secure code,
MMIO status value, instruction, or peripheral implementation is patched.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import time

import pylink
import serial
from elftools.elf.elffile import ELFFile
from run_original_mpu_subject import SIZE, decode
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from summarize_revision import write_json


def symbol(path, name):
    with path.open('rb') as handle:
        matches = [s for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols() if s.name == name]
    if len(matches) != 1:
        raise ValueError('Expected one symbol: ' + name)
    return matches[0]['st_value'], matches[0]['st_size']


def hw_breakpoint(probe, address):
    flags = pylink.enums.JLinkBreakpoint.HW | pylink.enums.JLinkBreakpoint.THUMB
    handle = probe._dll.JLINKARM_SetBPEx(address & ~1, flags)
    if handle <= 0:
        raise RuntimeError('Cannot install hardware breakpoint')
    info = probe.breakpoint_info(handle=handle)
    if info.software_breakpoint() or not info.hardware_breakpoint():
        raise RuntimeError('Hardware-only breakpoint required')
    return dict(handle=handle, address=info.Addr, type=info.Type, flags=info.ImpFlags)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('build', type=Path)
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--observation-seconds', type=float, default=8)
    args = parser.parse_args()
    if not 1 <= args.repeat <= 3 or not 1 <= args.observation_seconds <= 10:
        parser.error('Invalid repetition or observation bound')
    directory = args.build.resolve()
    build = json.loads((directory/'build.json').read_text())
    if build['build_status'] != 'passed':
        raise ValueError('Build did not pass')
    for name, info in build['binaries'].items():
        if digest(directory/name) != info['sha256']:
            raise ValueError('Binary changed: ' + name)
    for name, expected in build['sources'].items():
        if digest(directory/'sources'/name) != expected:
            raise ValueError('Source snapshot changed: ' + name)
    identity = json.loads((directory/'sources/subject_identity.json').read_text())
    for item in identity['files']:
        if (digest(directory/'sources'/item['copy']) != item['sha256'] or
                digest(ROOT/item['original']) != item['sha256']):
            raise ValueError('Subject no longer equals original archive')
    image = IntelHex(str(directory/'tfm_merged.hex'))
    if any(lo < 0 or hi > 0x100000 for lo, hi in image.segments()):
        raise ValueError('Image outside application flash')
    address, size = symbol(directory/'zephyr.elf', 'td_original_evidence')
    if size != SIZE or not 0x20040000 <= address <= 0x20080000-SIZE:
        raise ValueError('Unexpected NS evidence layout')
    fetch, _ = symbol(directory/'tfm_s.elf', 'mpu6050_sample_fetch')
    setup, _ = symbol(directory/'tfm_s.elf', 'replayer_i2c_rtx_template_init')
    out = directory/(time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())+'_nack')
    out.mkdir()
    shutil.copy2(str(Path(__file__)), str(out/Path(__file__).name))
    meta = dict(build_sha256=digest(directory/'build.json'), runner_sha256=digest(Path(__file__)),
                evidence_address=address, fetch_address=fetch, setup_address=setup,
                subject_files_unchanged=True, repeats=args.repeat, runs=[], restored=False,
                observation_seconds=args.observation_seconds,
                scope='Privileged debugger stimulus; not a demonstrated REE capability. Source and flash instructions unchanged.')
    def save(): write_json(out/'manifest.json', meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock', 'a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        backup = backup_flash(out)
        meta['original_flash_sha256'] = digest(backup); save()
        try:
            commands = ['h', 'loadfile '+str(directory/'tfm_merged.hex')]
            for i, (lo, hi) in enumerate(image.segments()):
                segment = out/('image-segment-%02d.bin'%i)
                segment.write_bytes(image.tobinarray(start=lo, size=hi-lo).tobytes())
                commands.append('verifybin %s %#x'%(segment, lo))
            if jlink(commands, out/'flash.log').count('Verify successful.') != len(image.segments()):
                raise RuntimeError('Image verification failed')
            for repeat in range(1, args.repeat+1):
                run = out/('r%02d'%repeat); run.mkdir()
                row = dict(repeat=repeat)
                probe = pylink.JLink(); ports=[]; received=[bytearray(),bytearray()]
                def drain():
                    for i, port in enumerate(ports): received[i].extend(port.read(16384))
                def wait_halt(seconds=20):
                    deadline = time.monotonic()+seconds
                    while time.monotonic() < deadline:
                        drain()
                        if probe.halted(): return
                        time.sleep(.02)
                    raise RuntimeError('Expected breakpoint was not reached')
                try:
                    ports = [serial.Serial('/dev/ttyACM%d'%i,115200,timeout=0) for i in range(2)]
                    for port in ports: port.reset_input_buffer()
                    probe.open(serial_no=int(PROBE_SERIAL)); probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                    probe.connect('NRF5340_XXAA_APP',speed=4000)
                    probe.exec_command('SetEnableMemCache = 0')
                    probe.reset(halt=True); probe.breakpoint_clear_all()
                    probe.memory_write8(address,[0]*SIZE)
                    if any(probe.memory_read32(address,10)): raise RuntimeError('Stale evidence')
                    row['evidence_cleared_before_restart']=True
                    probe.restart(); deadline=time.monotonic()+20
                    while time.monotonic()<deadline:
                        drain(); header=probe.memory_read32(address,10)
                        if header[0]==0x54444f52 and header[4]==1: break
                        time.sleep(.05)
                    else: raise RuntimeError('No fresh client entry')
                    probe.halt(); row['fetch_breakpoint']=hw_breakpoint(probe,fetch)
                    probe.memory_write32(address+8,[0,1]); probe.restart()
                    wait_halt()
                    if probe.register_read(15)&~1 != fetch&~1: raise RuntimeError('Unexpected first halt')
                    # Run the first physical fetch, then stop at the second call.
                    probe.step(); probe.restart(); wait_halt()
                    if probe.register_read(15)&~1 != fetch&~1: raise RuntimeError('Unexpected second halt')
                    before=bytes(probe.memory_read8(address,SIZE)); (run/'before.bin').write_bytes(before)
                    prior=decode(before); row['before_sha256']=digest(run/'before.bin')
                    row['normal_fetch_before_injection']=bool(prior['initialized'] and prior['count']==1 and
                        prior['rows'][0]['operation']==0 and prior['rows'][0]['psa_status']==0 and prior['rows'][0]['sensor_status']==0)
                    if not row['normal_fetch_before_injection']: raise RuntimeError('Physical positive control failed')
                    probe.breakpoint_clear_all(); row['setup_breakpoint']=hw_breakpoint(probe,setup)
                    probe.restart(); wait_halt()
                    if probe.register_read(15)&~1 != setup&~1: raise RuntimeError('Unexpected setup halt')
                    row['original_address_argument']=probe.register_read(0)
                    if row['original_address_argument'] != 0x68: raise RuntimeError('Unexpected MPU address argument')
                    probe.register_write(0,0x69); row['injected_address_argument']=0x69
                    probe.breakpoint_clear_all(); start=time.monotonic(); probe.restart()
                    while time.monotonic()-start<args.observation_seconds:
                        drain()
                        if probe.halted() or probe.memory_read32(address+24,1)[0] != 1: break
                        time.sleep(.05)
                    row['host_observation_seconds']=time.monotonic()-start
                    probe.halt()
                    raw=bytes(probe.memory_read8(address,SIZE)); (run/'measurements.bin').write_bytes(raw)
                    row['ram_sha256']=digest(run/'measurements.bin'); row['decoded']=decode(raw)
                    regs={'pc':probe.register_read(15)}
                    for name, loc in [('cfsr',0xe000ed28),('hfsr',0xe000ed2c),('ns_cfsr',0xe002ed28),
                                      ('error_event',0x5000b124),('error_source',0x5000b4c4),
                                      ('suspended',0x5000b148),('stopped',0x5000b104),
                                      ('tx_amount',0x5000b54c),('rx_amount',0x5000b53c),('address',0x5000b588)]:
                        regs[name]=probe.memory_read32(loc,1)[0]
                    row['registers']=regs
                    row['physical_anack_observed']=bool(regs['error_event']==1 and regs['error_source']&2 and regs['address']==0x69)
                    row['second_fetch_returned']=row['decoded']['count']>1
                except Exception as error: row['error']=str(error)
                finally:
                    try: probe.breakpoint_clear_all()
                    except Exception: pass
                    probe.close()
                    for i,port in enumerate(ports):
                        received[i].extend(port.read(16384));port.close();(run/('ttyACM%d.log'%i)).write_bytes(received[i])
                    write_json(run/'result.json',row);meta['runs'].append(dict(row,directory=str(run)));save()
                print('r%d: control=%s physical_ANACK=%s returned=%s error=%s'%(repeat,
                      row.get('normal_fetch_before_injection'),row.get('physical_anack_observed'),
                      row.get('second_fetch_returned'),row.get('error')),flush=True)
                if 'error' in row: raise RuntimeError('Injection precondition failed; preserve pilot')
        except Exception as error: meta['error']=str(error);save()
        finally:
            result=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in result;save()
    print('Evidence: '+str(out),flush=True)
    return int(not meta['restored'] or 'error' in meta)


if __name__ == '__main__': raise SystemExit(main())
