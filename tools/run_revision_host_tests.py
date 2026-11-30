#!/usr/bin/env python3
"""Save host-only regression results separately from hardware evidence."""
import json
from pathlib import Path
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parents[1]


def main():
    output = ROOT / 'revision_artifacts/host_tests' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    output.mkdir(parents=True, exist_ok=False)
    results = []
    with tempfile.TemporaryDirectory(prefix='trustdrive-host-tests-') as temporary:
        executable = str(Path(temporary) / 'bounded_i2c_test')
        generated = Path(temporary) / 'generated'
        generated_test = str(Path(temporary) / 'generated_mpu_test')
        extension_test = str(Path(temporary) / 'extension_io_test')
        commands = [
            ['python3', '-m', 'unittest', 'discover', '-s', 'tools/tests', '-v'],
            ['gcc', '-std=c11', '-Wall', '-Wextra', '-Werror', '-g',
             '-fsanitize=address,undefined', '-DTD_I2C_MAX_POLLS=8', '-Irevision_runtime',
             'revision_runtime/bounded_i2c.c', 'revision_runtime/tests/test_bounded_i2c.c',
             '-o', executable],
            [executable],
            ['python3', 'tools/generate_guarded_mpu.py', '--case-dir',
             'revision_artifacts/mpu6050_campaign/20260915T082135Z/normal-r01',
             '--output-dir', str(generated)],
            ['gcc', '-std=c11', '-Wall', '-Wextra', '-Werror', '-g',
             '-fsanitize=address,undefined', '-fno-pie', '-no-pie',
             '-DTD_I2C_MAX_POLLS=8', '-Irevision_runtime', '-I' + str(generated),
             'revision_runtime/bounded_i2c.c', str(generated / 'generated_mpu.c'),
             'revision_runtime/tests/test_generated_mpu.c', '-o', generated_test],
            [generated_test],
            ['gcc', '-std=c11', '-Wall', '-Wextra', '-Werror', '-g',
             '-fsanitize=address,undefined', '-fno-pie', '-no-pie',
             '-DTD_EXTENSION_MAX_POLLS=8', '-Irevision_runtime',
             'revision_runtime/extension_io.c', 'revision_runtime/tests/test_extension_io.c',
             '-o', extension_test],
            [extension_test]]
        for index, command in enumerate(commands):
            result = subprocess.run(command, cwd=str(ROOT), stdout=subprocess.PIPE,
                                    stderr=subprocess.STDOUT, universal_newlines=True, timeout=60)
            (output / ('step-%d.log' % index)).write_text(result.stdout)
            results.append({'command': command, 'exit_code': result.returncode})
            if result.returncode:
                break
    (output / 'results.json').write_text(json.dumps({
        'evidence_class': 'host_only_not_hardware_validation', 'results': results}, indent=2) + '\n')
    print(str(output))
    return int(any(row['exit_code'] for row in results))


if __name__ == '__main__':
    raise SystemExit(main())
