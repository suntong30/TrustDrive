"""Exercise the opt-in NVIC debug bridge without contacting a board."""
import json
from pathlib import Path
import socket
import subprocess
import tempfile
import time
import unittest

ROOT = Path(__file__).resolve().parents[2]
QEMU = ROOT / 'build/arm-softmmu/qemu-system-arm'


@unittest.skipUnless(QEMU.exists(), 'Build the local QEMU first')
class QemuSCSBridgeTests(unittest.TestCase):
    def test_secure_enable_pending_clear_and_invalid_offset(self):
        with tempfile.TemporaryDirectory(prefix='td-scs-') as temp:
            directory = Path(temp)
            config = directory / 'conf.json'
            config.write_text(json.dumps({'cpu_model': 'cortex-m33', 'memory_mapping': [
                {'name': 'rom', 'address': 0, 'size': 0x100000, 'is_rom': True,
                 'file': str(ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/zephyr.bin')},
                {'name': 'ram', 'address': 0x20000000, 'size': 0x80000}]}))
            path = str(directory / 'qmp.sock')
            process = subprocess.Popen([str(QEMU), '-machine', 'flex-m33', '-kernel', str(config),
                '-S', '-display', 'none', '-serial', 'null', '-monitor', 'none',
                '-qmp', 'unix:%s,server,nowait' % path], stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
            try:
                deadline = time.monotonic() + 5
                while not Path(path).exists():
                    if process.poll() is not None or time.monotonic() > deadline:
                        self.fail('QEMU did not expose QMP')
                    time.sleep(0.01)
                with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as client:
                    client.settimeout(3)
                    client.connect(path)
                    with client.makefile('rwb') as stream:
                        self.assertIn('QMP', json.loads(stream.readline()))
                        def command(name, args=None):
                            stream.write((json.dumps({'execute': name, 'arguments': args or {}}) + '\n').encode())
                            stream.flush()
                            while True:
                                response = json.loads(stream.readline())
                                if 'event' not in response:
                                    return response
                        self.assertIn('return', command('qmp_capabilities'))
                        def scs(offset, value=None):
                            args = {'offset': offset}
                            if value is not None:
                                args['value'] = value
                            result = command('m-profile-scs', args)
                            self.assertIn('return', result)
                            self.assertTrue(result['return']['secure'])
                            return result['return']['value']
                        bit = 1 << 21
                        self.assertEqual(scs(0x100), 0)
                        self.assertEqual(scs(0x100, bit), bit)
                        self.assertEqual(scs(0x200, bit), bit)
                        self.assertEqual(scs(0x280, bit), 0)
                        self.assertEqual(scs(0x180, bit), 0)
                        self.assertIn('error', command('m-profile-scs', {'offset': 0x101}))
                        self.assertIn('error', command('m-profile-scs', {'offset': 0x2000}))
            finally:
                process.terminate()
                process.communicate(timeout=5)


if __name__ == '__main__':
    unittest.main()
