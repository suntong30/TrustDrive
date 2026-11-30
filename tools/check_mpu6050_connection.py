#!/usr/bin/env python3
"""Bounded native MPU6050 boot check; no coverage or synthesis claim."""
import argparse
import fcntl
import json
from pathlib import Path
import time

import pylink
import serial

from run_tfm_probe import ROOT, PROBE_SERIAL, backup_flash, digest, jlink

PROJECT = ROOT / 'proj/nrf5340dk/mpu6050_trustdrive'
BIN_HASH = '3220c02bcdcb14165f5eed69f42a31102f95b7e2ea90ead98e87f3a5de3223e5'
ELF_HASH = 'f9e5ec67c958f1a537ba4b36b83b6cfeaae4e1ffb8dc6b48559ea600843985f4'
REGISTERS = {
    'cpuid': 0xe000ed00,
    'twim1_enable': 0x50009500,
    'twim1_scl': 0x50009508,
    'twim1_sda': 0x5000950c,
    'twim1_address': 0x50009588,
    'twim1_error_source': 0x500094c4,
    'twim1_error_event': 0x50009124,
    'twim1_stopped_event': 0x50009104,
    'twim1_tx_amount': 0x5000954c,
    'twim1_rx_amount': 0x5000953c,
    'p1_02_configuration': 0x50842a08,
    'p1_03_configuration': 0x50842a0c,
}


def classify_uart(received):
    # Flash/attach/reset transitions can leave older boot messages in the UART
    # capture. Judge each port's final boot without combining partial samples
    # from different boots or different ports.
    boots = [bytes(data).rsplit(b'*** Booting Zephyr OS', 1)[-1] for data in received]
    if any(b'Device ' in text and b' is not ready' in text for text in boots):
        return 'device_not_ready'
    if any(all(token in text for token in (b' Cel', b'accel ', b'gyro '))
           and b'FINISH polling sample: 0' in text.splitlines() for text in boots):
        return 'sampling_output_observed'
    return 'no_conclusive_uart_evidence'


def capture(directory, seconds, metadata):
    ports, received = [], [bytearray(), bytearray()]
    probe = pylink.JLink()
    try:
        for i in range(2):
            port = serial.Serial('/dev/ttyACM%d' % i, 115200, timeout=0)
            ports.append(port)
            port.reset_input_buffer()
        result = jlink(['h', 'loadbin %s 0x0' % (PROJECT / 'zephyr.bin'),
                        'verifybin %s 0x0' % (PROJECT / 'zephyr.bin')], directory / 'flash.log')
        if 'Verify successful.' not in result:
            raise RuntimeError('Native image verification was not confirmed')
        probe.open(serial_no=int(PROBE_SERIAL))
        probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
        probe.connect('NRF5340_XXAA_APP', speed=4000)
        probe.reset(halt=True)
        probe.breakpoint_clear_all()
        for port in ports:
            port.reset_input_buffer()
        probe.restart()
        start = time.monotonic()
        while time.monotonic() - start < seconds:
            for i, port in enumerate(ports):
                received[i].extend(port.read(16384))
            time.sleep(0.02)
        probe.halt()
        metadata['registers_after_capture'] = {
            name: {'address': hex(address), 'value': probe.memory_read32(address, 1)[0]}
            for name, address in REGISTERS.items()}
        metadata['capture_seconds'] = time.monotonic() - start
        metadata['uart_classification_scope'] = 'Final boot per UART, complete sample with return 0 required'
        metadata['outcome'] = classify_uart(received)
    finally:
        try:
            probe.close()
        finally:
            for i, port in enumerate(ports):
                port.close()
                path = directory / ('ttyACM%d.log' % i)
                path.write_bytes(received[i])
            metadata['uart_sha256'] = {path.name: digest(path)
                                       for path in directory.glob('ttyACM*.log')}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--capture-seconds', type=float, default=12)
    args = parser.parse_args()
    if not 3 <= args.capture_seconds <= 30:
        parser.error('Capture must be between 3 and 30 seconds')
    if digest(PROJECT / 'zephyr.bin') != BIN_HASH or digest(PROJECT / 'zephyr.elf') != ELF_HASH:
        parser.error('Native image changed; revalidate its configuration before hardware access')
    out = ROOT / 'revision_artifacts/mpu6050_connection' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True, exist_ok=False)
    metadata = {'probe_serial': PROBE_SERIAL, 'binary_sha256': BIN_HASH,
                'elf_sha256': ELF_HASH, 'runner_sha256': digest(Path(__file__)),
                'restored': False, 'outcome': 'incomplete',
                'method': 'Native polling firmware boot and UART capture, not TrustDrive replay.'}
    def save():
        (out / 'manifest.json').write_text(json.dumps(metadata, indent=2, sort_keys=True) + '\n')
    save()
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            backup = backup_flash(out)
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        metadata['original_flash_sha256'] = digest(backup)
        save()
        try:
            capture(out, args.capture_seconds, metadata)
        except Exception as error:
            metadata['error'] = str(error)
            raise
        finally:
            try:
                result = jlink(['h', 'loadbin %s 0x0' % backup,
                                'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
                metadata['restored'] = 'Verify successful.' in result
                if not metadata['restored']:
                    raise RuntimeError('Original flash restoration was not verified')
            finally:
                save()
    print('Evidence: ' + str(out), flush=True)
    print(json.dumps(metadata, indent=2, sort_keys=True), flush=True)
    return 0 if metadata['outcome'] == 'sampling_output_observed' else 1


if __name__ == '__main__':
    raise SystemExit(main())
