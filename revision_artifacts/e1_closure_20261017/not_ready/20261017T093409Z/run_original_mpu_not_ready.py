#!/usr/bin/env python3
"""Observe physical not-ready behavior in the byte-unchanged archived service.

The privileged fixture uses real TWIM transfers to set/clear MPU SLEEP. It never
replaces a status read, changes an instruction or patches a CPU branch condition.
The original function continues in the same call after the sensor is awakened.
"""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import time

import pylink
from run_original_mpu_nack import hw_breakpoint, symbol
from run_original_mpu_subject import SIZE, decode
from run_tfm_probe import ROOT, PROBE_SERIAL, IntelHex, backup_flash, digest, jlink
from summarize_revision import write_json

CASES = {'awake_control': 0, 'delayed_ready_250ms': .25, 'not_ready_8s': 8.0}
TWIM = 0x5000b000
FETCH = 0x2d58
READY_BRANCH = 0x2d7c
SAMPLE_RETURN = 0x2d8a
BUILD = ROOT / 'revision_artifacts/extensions/20261016T140940Z_unchanged_mpu_subject_its'
REGISTER_MAP = 'https://invensense.tdk.com/wp-content/uploads/2015/02/MPU-6000-Register-Map.pdf'


class PhysicalI2CFixture:
    """Use the idle secure TWIM controller while its CPU is halted.

Save and restore only configuration and scratch buffers. Event registers are
cleared as part of real I2C transactions; no ready/completion value is fabricated.
"""
    CONFIG = (0x200, 0x300, 0x500, 0x508, 0x50c, 0x524, 0x534, 0x538,
              0x540, 0x544, 0x548, 0x550, 0x588)

    def __init__(self, probe, tx, rx, log):
        self.p, self.tx, self.rx, self.log = probe, tx, rx, log

    def read(self, offset):
        return self.p.memory_read32(TWIM + offset, 1)[0]

    def write(self, offset, value):
        self.p.memory_write32(TWIM + offset, [value])

    def wait(self, offset):
        deadline = time.monotonic() + 1
        while not self.read(offset):
            if self.read(0x124):
                raise RuntimeError('Physical I2C error: %#x' % self.read(0x4c4))
            if time.monotonic() > deadline:
                raise RuntimeError('Physical I2C fixture did not complete')
            time.sleep(.001)

    def transfer(self, reg, value=None):
        if not self.p.halted():
            raise ValueError('Fixture requires a halted CPU at an idle bus boundary')
        before = {hex(off): self.read(off) for off in self.CONFIG}
        if before['0x500'] != 6 or before['0x508'] != 0x23 or before['0x50c'] != 0x22:
            raise ValueError('Unexpected original secure controller/pin configuration')
        tx_before = bytes(self.p.memory_read8(self.tx, 100))
        rx_before = bytes(self.p.memory_read8(self.rx, 100))
        row = dict(register=reg, operation='read' if value is None else 'write',
                   value_written=value, config_before=before, completed=False)
        try:
            self.write(0x308, 0xffffffff)
            self.write(0x200, 0)
            for off in (0x104, 0x124, 0x148, 0x15c, 0x160):
                self.write(off, 0)
            self.write(0x4c4, 7)
            self.write(0x588, 0x68)
            payload = [reg] if value is None else [reg, value]
            self.p.memory_write8(self.tx, payload)
            self.write(0x544, self.tx); self.write(0x548, len(payload))
            self.write(0x550, 0); self.write(0x540, 0)
            self.write(0x200, 0x100 if value is None else 0x200)
            self.write(0x20, 1); self.write(0x8, 1)
            self.wait(0x148 if value is None else 0x104)
            row['tx_amount'] = self.read(0x54c)
            if row['tx_amount'] != len(payload):
                raise ValueError('Physical I2C TX length mismatch')
            if value is None:
                self.write(0x148, 0)
                self.write(0x534, self.rx); self.write(0x538, 1)
                self.p.memory_write8(self.rx, [0xa5])
                self.write(0x200, 0x1000)
                self.write(0x20, 1); self.write(0, 1)
                self.wait(0x104)
                row['rx_amount'] = self.read(0x53c)
                row['value_read'] = self.p.memory_read8(self.rx, 1)[0]
                if row['rx_amount'] != 1:
                    raise ValueError('Physical I2C RX length mismatch')
            row['error_event'] = self.read(0x124)
            row['error_source'] = self.read(0x4c4)
            row['stopped_event'] = self.read(0x104)
            if row['error_event'] or row['error_source'] or not row['stopped_event']:
                raise ValueError('Physical I2C completion oracle failed')
            row['completed'] = True
            return row.get('value_read')
        except Exception as error:
            row['error'] = str(error)
            raise
        finally:
            self.write(0x200, 0)
            if not row['completed']:
                self.write(0x14, 1)
                try: self.wait(0x104)
                except Exception: pass
            for off in (0x104, 0x124, 0x148, 0x15c, 0x160):
                self.write(off, 0)
            for off in self.CONFIG:
                if off != 0x300:
                    self.write(off, before[hex(off)])
            self.write(0x308, 0xffffffff); self.write(0x304, before['0x300'])
            self.p.memory_write8(self.tx, list(tx_before))
            self.p.memory_write8(self.rx, list(rx_before))
            row['config_restored'] = all(self.read(off) == before[hex(off)] for off in self.CONFIG)
            row['scratch_restored'] = (bytes(self.p.memory_read8(self.tx, 100)) == tx_before
                                      and bytes(self.p.memory_read8(self.rx, 100)) == rx_before)
            self.log.append(row)
            if not row['config_restored'] or not row['scratch_restored']:
                raise ValueError('Fixture configuration/scratch restoration failed')


def run_case(directory, case, addresses):
    p = pylink.JLink()
    row = dict(case=case, fixture_transfers=[], readiness_witnesses=[], completed=False,
               injected_sensor_sleep=False, sensor_power_restored=False)
    original_power = None
    fixture = None

    def reg(n): return p.register_read(n) & 0xffffffff
    def wait_halt(seconds=5):
        deadline = time.monotonic() + seconds
        while not p.halted():
            if time.monotonic() > deadline:
                raise RuntimeError('Expected original-code breakpoint was not reached')
            time.sleep(.002)
    def advance(seconds=5): p.restart(); wait_halt(seconds)
    def evidence(name):
        data = bytes(p.memory_read8(addresses['evidence'], SIZE))
        (directory / name).write_bytes(data)
        return decode(data)
    def expect_pc(pc):
        if reg(15) & ~1 != pc:
            raise ValueError('Unexpected original CPU stop: %#x' % reg(15))
    def witness():
        expect_pc(READY_BRANCH)
        status = p.memory_read8(reg(13) + 7, 1)[0]
        rx = p.memory_read8(addresses['rx'], 1)[0]
        tx = p.memory_read8(addresses['tx'], 1)[0]
        item = dict(pc=hex(READY_BRANCH), r3=reg(3), xpsr=reg('XPSR'),
                    original_stack_status=status, physical_dma_status=rx, tx_register=tx,
                    rx_amount=p.memory_read32(TWIM + 0x53c, 1)[0])
        if tx != 0x3a or item['rx_amount'] != 1 or reg(3) != (rx & 1) or status != (rx & 1):
            raise ValueError('Original readiness predicate lacks matching physical DMA provenance')
        p.breakpoint_clear_all(); p.step(); wait_halt(1)
        item['next_pc'] = hex(reg(15) & ~1)
        expected = 0x2d60 if status == 0 else 0x2d7e
        if reg(15) & ~1 != expected or bool(item['xpsr'] & (1 << 30)) != (status == 0):
            raise ValueError('Original CPU branch contradicts observed status or flags')
        row['readiness_witnesses'].append(item)
        return status

    try:
        p.open(serial_no=int(PROBE_SERIAL)); p.set_tif(pylink.enums.JLinkInterfaces.SWD)
        p.connect('NRF5340_XXAA_APP', speed=4000)
        p.exec_command('SetEnableMemCache = 0')
        p.reset(halt=True); p.breakpoint_clear_all()
        p.memory_write8(addresses['evidence'], [0] * SIZE)
        if any(p.memory_read32(addresses['evidence'], 10)):
            raise ValueError('Stale client evidence')
        row['evidence_cleared'] = True
        p.restart(); deadline = time.monotonic() + 20
        while time.monotonic() < deadline:
            header = p.memory_read32(addresses['evidence'], 10)
            if header[0] == 0x54444f52 and header[4] == 1:
                break
            time.sleep(.02)
        else:
            raise RuntimeError('Fresh NS client did not reach its entry')
        p.halt(); hw_breakpoint(p, FETCH)
        p.memory_write32(addresses['evidence'] + 8, [0, 1]); advance(20); expect_pc(FETCH)
        p.step(); wait_halt(1); advance(); expect_pc(FETCH)
        before = evidence('before.bin')
        if (not before['initialized'] or before['count'] != 1 or
                before['rows'][0]['psa_status'] != 0 or before['rows'][0]['sensor_status'] != 0):
            raise ValueError('Same-boot normal positive control failed')
        row['normal_prefix_passed'] = True
        row['original_stack_pointer'] = reg(13)
        caller = reg(14) & ~1
        row['original_caller'] = hex(caller)
        row['output_before'] = bytes(p.memory_read8(addresses['data'], 20)).hex()
        fixture = PhysicalI2CFixture(p, addresses['tx'], addresses['rx'], row['fixture_transfers'])
        row['who_am_i'] = fixture.transfer(0x75)
        if row['who_am_i'] != 0x68:
            raise ValueError('Physical sensor identity differs from MPU6050 test subject')
        original_power = fixture.transfer(0x6b)
        row['power_before'] = original_power
        if original_power & 0x60:
            raise ValueError('Original sensor is already asleep or cycling')
        if CASES[case]:
            fixture.transfer(0x6b, original_power | 0x40)
            row['injected_sensor_sleep'] = True
            row['sleep_readback'] = fixture.transfer(0x6b)
            if row['sleep_readback'] != original_power | 0x40:
                raise ValueError('Sensor sleep configuration was not physically verified')
        row['clear_status_read'] = fixture.transfer(0x3a)
        p.breakpoint_clear_all(); hw_breakpoint(p, READY_BRANCH); advance()
        status = witness()
        if CASES[case]:
            if status != 0:
                raise ValueError('Sleep did not produce real not-ready status')
            for _ in range(2):
                hw_breakpoint(p, READY_BRANCH); advance()
                if witness() != 0:
                    raise ValueError('Not-ready condition was not sustained')
            hw_breakpoint(p, caller)
            start = time.monotonic(); p.restart()
            while time.monotonic() - start < CASES[case] and not p.halted():
                time.sleep(.005)
            row['uninterrupted_observation_seconds'] = time.monotonic() - start
            row['returned_during_not_ready_window'] = p.halted()
            p.halt()
            row['pc_after_window'] = hex(reg(15) & ~1)
            held = evidence('not_ready.bin')
            row['client_count_after_window'] = held['count']
            row['output_after_window'] = bytes(p.memory_read8(addresses['data'], 20)).hex()
            if row['returned_during_not_ready_window'] or held['count'] != 1:
                raise ValueError('Original fetch returned during sleep; retain unexpected outcome')
            p.breakpoint_clear_all(); hw_breakpoint(p, READY_BRANCH); advance()
            if witness() != 0:
                raise ValueError('No physical not-ready witness after observation window')
            # witness() leaves the CPU at the next status-call setup, with idle bus.
            fixture.transfer(0x6b, original_power)
            row['power_after_wake'] = fixture.transfer(0x6b)
            row['sensor_power_restored'] = row['power_after_wake'] == original_power
            if not row['sensor_power_restored']:
                raise ValueError('Original sensor power mode was not restored')
            for _ in range(12):
                hw_breakpoint(p, READY_BRANCH); advance()
                if witness(): break
            else: raise ValueError('Original readiness branch never observed awake sensor data')
        else:
            row['sensor_power_restored'] = True
            for _ in range(12):
                if status: break
                hw_breakpoint(p, READY_BRANCH); advance(); status = witness()
            else: raise ValueError('Awake control did not become ready')
        hw_breakpoint(p, SAMPLE_RETURN); advance(); expect_pc(SAMPLE_RETURN)
        row['sample_transport_return'] = reg(0)
        row['sample_rx_amount'] = p.memory_read32(TWIM + 0x53c, 1)[0]
        row['sample_tx_register'] = p.memory_read8(addresses['tx'], 1)[0]
        row['sample_dma_hex'] = bytes(p.memory_read8(addresses['rx'], 14)).hex()
        row['sample_stack_hex'] = bytes(p.memory_read8(reg(13) + 8, 14)).hex()
        p.breakpoint_clear_all(); p.step(); wait_halt(1); expect_pc(0x2d8c)
        row['sample_result_branch'] = dict(pc='0x2d8c', r0=reg(0), xpsr=reg('XPSR'))
        p.step(); wait_halt(1)
        row['sample_result_branch']['next_pc'] = hex(reg(15) & ~1)
        if reg(15) & ~1 != 0x2d8e:
            raise ValueError('Original sample-result branch did not take the success outcome')
        p.breakpoint_clear_all(); hw_breakpoint(p, caller); advance(); expect_pc(caller)
        row['function_return'] = reg(0)
        row['stack_restored'] = reg(13) == row['original_stack_pointer']
        row['output_after'] = bytes(p.memory_read8(addresses['data'], 20)).hex()
        data = bytes.fromhex(row['output_after'])
        row['output_matches_physical_payload'] = (data[:6] + data[8:16]).hex() == row['sample_dma_hex']
        if (row['sample_transport_return'] != 0 or row['function_return'] != 0 or
                row['sample_rx_amount'] != 14 or row['sample_tx_register'] != 0x3b or
                row['sample_dma_hex'] != row['sample_stack_hex'] or
                not row['output_matches_physical_payload'] or not row['stack_restored']):
            raise ValueError('Completed original function lacks physical payload provenance')
        p.breakpoint_clear_all(); hw_breakpoint(p, FETCH); advance(); expect_pc(FETCH)
        after = evidence('after.bin')
        row['client_count_after_return'] = after['count']
        row['psa_return'] = after['rows'][-1]['psa_status']
        row['client_sensor_return'] = after['rows'][-1]['sensor_status']
        if after['count'] != 2 or row['psa_return'] or row['client_sensor_return']:
            raise ValueError('Same-call completion did not reach the nonsecure client')
        row['completed'] = True
    except Exception as error:
        row['error'] = str(error)
    finally:
        if p.opened():
            try:
                p.halt(); p.breakpoint_clear_all()
                if original_power is not None and not row['sensor_power_restored']:
                    fixture.transfer(0x6b, original_power)
                    row['cleanup_power_readback'] = fixture.transfer(0x6b)
                    row['sensor_power_restored'] = row['cleanup_power_readback'] == original_power
            except Exception as error:
                row['cleanup_error'] = str(error)
            p.close()
        row['raw_sha256'] = {p.name: digest(p) for p in directory.glob('*.bin')}
        write_json(directory / 'result.json', row)
    return row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cases', nargs='+', choices=CASES, default=list(CASES))
    parser.add_argument('--repeat', type=int, default=1)
    args = parser.parse_args()
    if not 1 <= args.repeat <= 3: parser.error('Repeat must be 1..3')
    build = json.loads((BUILD / 'build.json').read_text())
    if build['build_status'] != 'passed': raise ValueError('Build not verified')
    for name, info in build['binaries'].items():
        if digest(BUILD / name) != info['sha256']: raise ValueError('Binary changed: ' + name)
    for name, expected in build['sources'].items():
        if digest(BUILD / 'sources' / name) != expected: raise ValueError('Source snapshot changed: ' + name)
    identity = json.loads((BUILD / 'sources/subject_identity.json').read_text())
    for item in identity['files']:
        if digest(ROOT / item['original']) != item['sha256']:
            raise ValueError('Archived subject changed')
    if symbol(BUILD / 'tfm_s.elf', 'mpu6050_sample_fetch')[0] & ~1 != FETCH:
        raise ValueError('Pinned instruction addresses require the original ELF')
    addresses = {key: symbol(BUILD / file, name)[0] for key, file, name in [
        ('evidence', 'zephyr.elf', 'td_original_evidence'), ('data', 'tfm_s.elf', 'driver_data'),
        ('tx', 'tfm_s.elf', 'writeBuffer'), ('rx', 'tfm_s.elf', 'readerBuffer')]}
    image = IntelHex(str(BUILD / 'tfm_merged.hex'))
    if any(lo < 0 or hi > 0x100000 for lo, hi in image.segments()):
        raise ValueError('Image outside application flash')
    out = ROOT / 'revision_artifacts/e1_closure_20261017/not_ready' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True)
    shutil.copy2(str(Path(__file__)), str(out / Path(__file__).name))
    meta = dict(build=str(BUILD.relative_to(ROOT)), build_sha256=digest(BUILD / 'build.json'),
        subject_files_unchanged=len(identity['files']), runner_sha256=digest(Path(__file__)),
        cases=args.cases, repeat=args.repeat, addresses=addresses, runs=[], restored=False,
        physical_register_reference=REGISTER_MAP,
        scope='Privileged physical SLEEP fixture, unchanged archived secure service. Same-call native execution and payload/PSA observations; no recorder, symbolic, or submitted-version-equivalence claim. Debug-stepped data is not performance.',
        paper_technique_changed=False)
    def save(): write_json(out / 'manifest.json', meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock', 'a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        backup = backup_flash(out); meta['original_flash_sha256'] = digest(backup); save()
        try:
            commands = ['h', 'loadfile ' + str(BUILD / 'tfm_merged.hex')]
            for n, (lo, hi) in enumerate(image.segments()):
                part = out / ('image-segment-%02d.bin' % n)
                part.write_bytes(image.tobinarray(start=lo, size=hi-lo).tobytes())
                commands.append('verifybin %s %#x' % (part, lo))
            if jlink(commands, out / 'flash.log').count('Verify successful.') != len(image.segments()):
                raise ValueError('Subject flash not verified')
            for repeat in range(1, args.repeat + 1):
                for case in args.cases:
                    directory = out / ('%s-r%02d' % (case, repeat)); directory.mkdir()
                    row = run_case(directory, case, addresses)
                    meta['runs'].append(dict(case=case, repeat=repeat, directory=str(directory.relative_to(ROOT)),
                        result_sha256=digest(directory / 'result.json'), completed=row['completed'],
                        sensor_power_restored=row['sensor_power_restored'], error=row.get('error'))); save()
                    print('%s r%d: completed=%s not_ready_return=%s output_verified=%s error=%s' %
                          (case, repeat, row['completed'], row.get('returned_during_not_ready_window'),
                           row.get('output_matches_physical_payload'), row.get('error')), flush=True)
                    if row.get('error') or not row['sensor_power_restored']:
                        raise RuntimeError('Unexpected physical pilot outcome; preserve evidence')
        except Exception as error:
            meta['error'] = str(error); save()
        finally:
            restored = jlink(['h', 'loadbin %s 0x0' % backup, 'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
            meta['restored'] = 'Verify successful.' in restored; save()
    print('Evidence: ' + str(out), flush=True)
    return int(bool(meta.get('error')) or not meta['restored'])


if __name__ == '__main__':
    raise SystemExit(main())
