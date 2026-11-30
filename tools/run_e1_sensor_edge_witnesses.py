#!/usr/bin/env python3
"""Witness selected conditional edges on nRF CPU with model input programs.

Flash and frozen instructions are not patched. Hardware FPB breakpoints and
single-step observe actual successors. Debug-stopped runs are not latency
measurements, physical-sensor validation or original-generator evidence.
"""
import argparse
import ctypes as C
import fcntl
import json
from pathlib import Path
import time

import pylink
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from run_original_mpu_nack import hw_breakpoint, symbol
from run_e1_sensor_service_board import Evidence, Reply, unpack
from trustdrive_edge_coverage import Firmware


def save(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def wait_value(probe, address, value, seconds=15):
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        if probe.memory_read32(address, 1)[0] == value:
            return
        time.sleep(.005)
    raise RuntimeError('Service handshake timeout at %#x' % address)


def wait_pc(probe, pc, seconds=15):
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        if probe.halted():
            actual = probe.register_read(15) & ~1
            if actual != pc:
                raise RuntimeError('Unexpected halt %#x, expected %#x' % (actual, pc))
            return
        time.sleep(.002)
    raise RuntimeError('Branch breakpoint timeout at %#x' % pc)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--coverage', required=True, type=Path)
    parser.add_argument('--out', required=True, type=Path)
    parser.add_argument('--subject', action='append')
    args = parser.parse_args()
    out = args.out.resolve(); out.mkdir(parents=True, exist_ok=False)
    planned = []
    for path in sorted(args.coverage.resolve().glob('*/results.json')):
        result = json.loads(path.read_text())
        if args.subject and result['subject'] not in args.subject:
            continue
        assert result['complete']
        elf = ROOT / result['elf']
        assert digest(elf) == result['elf_sha256']
        candidates = {}
        for case in result['cases']:
            for e in case['edges']['read']:
                edge = (e['source'], e['destination'])
                score = (e['first_site_occurrence'], case['executed_blocks'], case['case'])
                if edge not in candidates or score < candidates[edge][0]:
                    candidates[edge] = (score, case, e)
        planned.append((path, result, candidates))
    assert planned
    meta = dict(runner_sha256=digest(Path(__file__)), rows=[], restored=False,
                evidence_class='native_CPU_conditional_edge_with_model_MMIO_program',
                physical_sensor_validation=False, original_generator=False,
                latency_measurement=False, scope='Read callback, with original init executed before read entry.',
                input_results={str(p.relative_to(ROOT)): digest(p) for p, _, _ in planned},
                planned_outcomes=sum(len(c) for _, _, c in planned))
    def flush(): save(out / 'manifest.json', meta)
    flush()
    with open('/tmp/trustdrive-revision-board.lock', 'a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        backup = backup_flash(out)
        meta['original_flash_sha256'] = digest(backup); flush()
        try:
            for _, result, candidates in planned:
                name = result['subject']; build = (ROOT / result['elf']).parent
                fw = Firmware(build / 'tfm_s.elf')
                address, size = symbol(build / 'zephyr.elf', 'e1_sensor_evidence')
                program_address, program_max = symbol(build / 'zephyr.elf', 'e1_sensor_program')
                assert size == C.sizeof(Evidence) and program_max == 150000
                directory = out / name; directory.mkdir()
                image = IntelHex(str(build / 'tfm_merged.hex'))
                assert all(0 <= lo < hi <= 0x100000 for lo, hi in image.segments())
                commands = ['h', 'loadfile ' + str(build / 'tfm_merged.hex')]
                for i, (lo, hi) in enumerate(image.segments()):
                    segment = directory / ('segment-%d.bin' % i)
                    segment.write_bytes(image.tobinarray(start=lo, size=hi-lo).tobytes())
                    commands.append('verifybin %s %#x' % (segment, lo))
                assert jlink(commands, directory / 'flash.log').count('Verify successful.') == len(image.segments())
                probe = pylink.JLink()
                try:
                    probe.open(serial_no=int(PROBE_SERIAL))
                    probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
                    probe.connect('NRF5340_XXAA_APP', speed=4000)
                    probe.exec_command('SetEnableMemCache = 0')
                    probe.reset(halt=True); probe.breakpoint_clear_all()
                    probe.memory_write8(address, [0] * size); probe.restart()
                    wait_value(probe, address, 0x45315342)
                    for index, (edge, (_, case, witness)) in enumerate(sorted(candidates.items())):
                        source, destination = edge
                        program_path = ROOT / case['program']
                        assert digest(program_path) == case['program_sha256']
                        program = program_path.read_bytes()
                        probe.halt(); probe.breakpoint_clear_all()
                        probe.memory_write8(program_address, list(program))
                        probe.memory_write32(address + Evidence.program_size.offset, [len(program)])
                        probe.memory_write32(address + Evidence.done.offset, [0])
                        probe.memory_write32(address + Evidence.gate.offset, [1])
                        entry = fw.resolve('tfm_sensor_read')
                        hw_breakpoint(probe, entry); probe.restart(); wait_pc(probe, entry)
                        probe.breakpoint_clear_all(); hw_breakpoint(probe, source); probe.restart()
                        observations = []
                        for hit in range(1, witness['first_site_occurrence'] + 1):
                            wait_pc(probe, source)
                            registers = [probe.register_read(i) for i in range(17)]
                            probe.breakpoint_clear_all(); probe.step()
                            successor = probe.register_read(15) & ~1
                            assert (source, successor) in {tuple(e) for e in result['scope']['read']['edges']}
                            observations.append(dict(occurrence=hit, registers_r0_to_xpsr=registers,
                                                     source=source, destination=successor))
                            if hit < witness['first_site_occurrence']:
                                hw_breakpoint(probe, source); probe.restart()
                        assert successor == destination, (name, case['case'], edge, successor)
                        probe.restart()
                        wait_value(probe, address + Evidence.done.offset, 0x434f4d50)
                        raw = bytes(probe.memory_read8(address, size))
                        evidence = Evidence.from_buffer_copy(raw)
                        assert evidence.transport_status == 0 and evidence.reply_size == C.sizeof(Reply)
                        assert evidence.reply.harness_status == case['harness_status']
                        assert evidence.round == index + 1
                        binary = directory / ('%03d_%x_%x.bin' % (index, source, destination))
                        binary.write_bytes(raw)
                        row = dict(subject=name, elf=result['elf'], elf_sha256=result['elf_sha256'],
                            case=case['case'], program=case['program'], program_sha256=case['program_sha256'],
                            source=source, destination=destination, observations=observations,
                            raw_evidence=str(binary.relative_to(out)), raw_evidence_sha256=digest(binary),
                            reply=unpack(evidence.reply), actual_successor_matches=True)
                        meta['rows'].append(row); flush()
                        print(name, hex(source), hex(destination), 'native witness', len(observations), flush=True)
                finally:
                    probe.close()
        except Exception as exc:
            meta['error'] = repr(exc); flush()
        finally:
            log = jlink(['h', 'loadbin %s 0x0' % backup, 'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
            meta['restored'] = 'Verify successful.' in log; flush()
    meta['complete'] = not meta.get('error') and len(meta['rows']) == meta['planned_outcomes'] and meta['restored']
    flush()
    print(json.dumps(dict(complete=meta['complete'], witnesses=len(meta['rows']), error=meta.get('error'))))
    return 0 if meta['complete'] else 1


if __name__ == '__main__':
    raise SystemExit(main())
