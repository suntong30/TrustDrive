"""Recorder evidence only; never labels a capture as synthesized or deployed."""
import hashlib
import json
import os
import sys
import time


def file_hash(path):
    digest = hashlib.sha256()
    with open(path, 'rb') as handle:
        for data in iter(lambda: handle.read(1024 * 1024), b''):
            digest.update(data)
    return digest.hexdigest()


def wait_stopped(target, timeout_s):
    from avatar2 import TargetStates
    deadline = time.monotonic() + timeout_s
    while target.state != TargetStates.STOPPED:
        for peripheral in getattr(target.avatar, 'python_peripherals', []):
            failure = getattr(peripheral, 'recording_failure', None)
            if failure:
                raise RuntimeError('capture rejected: ' + failure)
        if target.state == TargetStates.EXITED:
            raise RuntimeError('%s exited before boundary' % target.name)
        if time.monotonic() >= deadline:
            raise TimeoutError('%s did not reach a boundary within %.1fs' % (target.name, timeout_s))
        time.sleep(0.02)


class CaptureEvidence:
    def __init__(self, out_dir, elf, binary, qemu, policy):
        os.makedirs(out_dir, exist_ok=True)
        self.path = os.path.join(out_dir, 'capture_manifest.json')
        self.start = time.monotonic()
        self.data = {
            'schema': 2, 'recording_complete': False,
            'edge_trace': os.environ.get('TRUSTDRIVE_EDGE_TRACE') == '1',
            'elf_sha256': file_hash(elf), 'binary_sha256': file_hash(binary),
            'qemu_sha256': file_hash(qemu), 'policy': policy,
            'environment': {k: v for k, v in os.environ.items()
                            if k.startswith(('TRUSTDRIVE_', 'LAELAPS_'))},
            'utc_start': time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
            'boundaries': [], 'hardware_image_verified': False,
            'synthesis_status': 'not_tested', 'deployment_status': 'not_tested',
        }
        source_directory = os.path.dirname(os.path.abspath(__file__))
        sources = [os.path.abspath(sys.argv[0])] + [os.path.join(source_directory, name)
                   for name in ('capture_evidence.py', 'peripheral.py', 'placement.py')]
        self.data['recorder_sources_sha256'] = {path: file_hash(path) for path in sources
                                                if os.path.isfile(path)}
        self.save()

    def save(self):
        temporary = self.path + '.tmp'
        with open(temporary, 'w') as handle:
            json.dump(self.data, handle, indent=2, sort_keys=True)
            handle.write('\n')
        os.replace(temporary, self.path)

    def verify_flash(self, hardware, binary):
        with open(binary, 'rb') as handle:
            expected = handle.read()
        actual = bytes(hardware.read_memory(0, 1, len(expected), raw=True))
        if actual != expected:
            raise RuntimeError('Physical flash does not match recorder binary')
        self.data['hardware_image_verified'] = True
        self.save()

    def boundary(self, target, name):
        pc = int(target.read_register('pc')) & ~1
        self.data['boundaries'].append({
            'name': name, 'pc': hex(pc), 'r0': int(target.read_register('r0')),
            'elapsed_s': time.monotonic() - self.start})
        self.data['terminal_pc'] = hex(pc)
        self.save()
        return pc

    def finish(self, target):
        if not self.data['hardware_image_verified']:
            raise RuntimeError('Cannot certify a capture without physical flash verification')
        self.boundary(target, 'recorder_end')
        self.data['recording_complete'] = True
        self.data['elapsed_s'] = time.monotonic() - self.start
        self.save()

    def fail(self, error):
        self.data['recording_complete'] = False
        self.data['error'] = str(error)
        self.data['elapsed_s'] = time.monotonic() - self.start
        self.save()
