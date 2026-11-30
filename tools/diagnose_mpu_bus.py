#!/usr/bin/env python3
"""Bounded WHO_AM_I diagnostic on the existing P1.02/P1.03 pair.

No flash writes. The core is halted while host commands drive TWIM1, and a core
reset restores firmware initialization afterward. Only the register pointer is
written to the sensor, followed by one identity byte. This is connection evidence,
not native execution, a coverage experiment, or a synthesized-service result.
"""
import argparse
import fcntl
import hashlib
import json
from pathlib import Path
import time

import pylink

ROOT = Path(__file__).resolve().parents[1]
BASE, RAM = 0x50009000, 0x2003ff00


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--address', type=lambda s: int(s, 0), choices=(0x68, 0x69), required=True)
    parser.add_argument('--swap-pins', action='store_true')
    args = parser.parse_args()
    out = ROOT / 'revision_artifacts/mpu6050_bus_diagnostics' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True, exist_ok=False)
    sda, scl = (35, 34) if args.swap_pins else (34, 35)
    report = dict(method='host-controlled bounded TWIM identity read, CPU halted',
                  address=args.address, sda=sda, scl=scl, firmware_reset_after=False,
                  flash_written=False, sensor_register=0x75, samples=[], result='incomplete')
    probe = pylink.JLink()
    saved_ram = None

    def save():
        (out / 'identity.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')

    def read(offset):
        return probe.memory_read32(BASE + offset, 1)[0]

    def write(offset, value):
        probe.memory_write32(BASE + offset, [value])

    def snapshot(label):
        events = probe.memory_read32(BASE + 0x100, 25)
        pins = probe.memory_read32(0x50842810, 1)[0]
        state = dict(label=label, monotonic_s=time.monotonic(), stopped=events[1], error=events[9],
                     suspended=events[18], rxstarted=events[19], txstarted=events[20],
                     lastrx=events[23], lasttx=events[24], errorsrc=read(0x4c4),
                     tx_amount=read(0x54c), rx_amount=read(0x53c),
                     p1_02=(pins >> 2) & 1, p1_03=(pins >> 3) & 1)
        report['samples'].append(state)
        return state

    def wait_for(offset, label, stop_only=False):
        deadline = time.monotonic() + 0.5
        while time.monotonic() < deadline:
            error, complete = read(0x124), read(offset)
            if complete == 1 or (error and not stop_only):
                return snapshot(label)
            time.sleep(0.002)
        return snapshot(label + '_timeout')

    save()
    with open('/tmp/trustdrive-revision-board.lock', 'a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            probe.open(serial_no=1050037842)
            probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
            probe.connect('NRF5340_XXAA_APP', speed=4000)
            probe.halt()
            report['cpuid'] = probe.memory_read32(0xe000ed00, 1)[0]
            if report['cpuid'] != 0x410fd214:
                raise RuntimeError('Unexpected CPU identity')
            saved_ram = bytes(probe.memory_read8(RAM, 16))
            report['ram_before_sha256'] = hashlib.sha256(saved_ram).hexdigest()
            snapshot('before_setup')
            write(0x500, 0)
            write(0x308, 0xffffffff)
            write(0x200, 0)
            probe.memory_write32(0x50842a08, [0x60c, 0x60c])
            write(0x508, scl)
            write(0x50c, sda)
            write(0x524, 0x01980000)
            write(0x540, 0)
            write(0x550, 0)
            for offset in (0x104, 0x124, 0x148, 0x14c, 0x150, 0x15c, 0x160):
                write(offset, 0)
            write(0x4c4, 7)
            write(0x500, 6)
            probe.memory_write8(RAM, [0x75, 0, 0, 0, 0xee])
            write(0x588, args.address)
            write(0x544, RAM)
            write(0x548, 1)
            write(0x200, 0x100)
            snapshot('configured')
            write(0x020, 1)
            write(0x008, 1)
            tx = wait_for(0x148, 'tx')
            if tx['error']:
                report['result'] = 'tx_error'
            elif tx['suspended'] != 1 or tx['tx_amount'] != 1:
                report['result'] = 'tx_incomplete'
            else:
                write(0x148, 0)
                write(0x534, RAM + 4)
                write(0x538, 1)
                write(0x200, 0x1000)
                write(0x020, 1)
                write(0x000, 1)
                rx = wait_for(0x104, 'rx')
                if rx['error'] or rx['errorsrc']:
                    report['result'] = 'rx_error'
                elif rx['stopped'] != 1 or rx['rx_amount'] != 1:
                    report['result'] = 'rx_incomplete'
                else:
                    report['identity'] = probe.memory_read8(RAM + 4, 1)[0]
                    report['result'] = 'mpu_identity_confirmed' if report['identity'] == 0x68 else 'other_identity'
            write(0x200, 0)
            write(0x020, 1)
            write(0x014, 1)
            report['stop_observed'] = wait_for(0x104, 'cleanup', stop_only=True)['stopped'] == 1
        except Exception as error:
            report['error'] = str(error)
            raise
        finally:
            try:
                if probe.connected():
                    # Reset stops the controller before the scratch RAM is restored,
                    # including when STOP could not be observed in the failing case.
                    probe.reset(halt=True)
                    if saved_ram is not None:
                        probe.memory_write8(RAM, list(saved_ram))
                        restored = bytes(probe.memory_read8(RAM, len(saved_ram)))
                        report['scratch_ram_restored'] = restored == saved_ram
                        if not report['scratch_ram_restored']:
                            raise RuntimeError('Scratch RAM restoration did not verify')
                    probe.restart()
                    report['firmware_reset_after'] = True
            finally:
                probe.close()
                save()
    print(str(out))
    print(json.dumps(report, indent=2, sort_keys=True))
    return int(report['result'] != 'mpu_identity_confirmed')


if __name__ == '__main__':
    raise SystemExit(main())
