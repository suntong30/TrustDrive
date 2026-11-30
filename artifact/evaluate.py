#!/usr/bin/env python3
"""Reproduce the portable TrustDrive artifact without a board or Python packages."""
import argparse
import csv
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
MPU = 'revision_artifacts/mpu6050_campaign/20260915T082135Z/normal-r01'
IRQ = 'revision_artifacts/mpu6050_campaign/20261016T063229Z/normal-r01'
EXTENSIONS = ('revision_artifacts/extensions/20261016T060245Z_native_extensions/'
              'recording_20261016T061617Z')


def digest(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def verify_inputs():
    manifest = json.loads((ROOT / 'artifact/inputs.json').read_text())
    for name, expected in manifest['files'].items():
        path = ROOT / name
        if not path.is_file() or digest(path) != expected:
            raise ValueError('Missing or modified evaluation input: ' + name)
    return len(manifest['files'])


def python_command(script, *args):
    # -I -S disables user site packages, editable installs and PYTHONPATH.
    code = ('import runpy,sys; sys.path[:0]=[%r,%r,%r]; '
            'sys.argv=%r; runpy.run_path(%r,run_name="__main__")') % (
                str(ROOT), str(ROOT / 'tools'), str(ROOT / 'concolic'),
                [str(ROOT / script)] + [str(a) for a in args], str(ROOT / script))
    return [sys.executable, '-I', '-S', '-c', code]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT / 'artifact-results',
                        help='Fresh directory for logs, generated C and summary.json')
    parser.add_argument('--cc', default=os.environ.get('CC', 'gcc'))
    parser.add_argument('--dac', action='store_true',
                        help='Also run the exhaustive 65,536-value digital DAC model')
    parser.add_argument('--no-sanitizers', action='store_true',
                        help='Explicitly disable ASan/UBSan (recorded in the summary)')
    args = parser.parse_args()
    output = args.output.resolve()
    if output.exists():
        parser.error('Use a fresh output directory; existing results are never overwritten: ' + str(output))
    compiler = shutil.which(args.cc)
    if compiler is None:
        parser.error('C compiler not found: ' + args.cc)
    if platform.system() != 'Linux':
        parser.error('This profile targets Linux (the C DMA models require non-PIE executables).')
    output.mkdir(parents=True)
    (output / 'logs').mkdir()
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1')
    env['ASAN_OPTIONS'] = 'detect_leaks=1:halt_on_error=1'
    env['UBSAN_OPTIONS'] = 'halt_on_error=1:print_stacktrace=1'
    report = {'schema': 1, 'profile': 'portable_host', 'passed': False,
              'evidence_class': 'host_tests_and_archived_capture_reprocessing',
              'fresh_hardware_validation': False,
              'python': sys.version, 'platform': platform.platform(),
              'sanitizers': not args.no_sanitizers, 'steps': [],
              'source_sha256': {name: digest(ROOT / name) for name in (
                  'concolic/concolic/peripheral.py', 'concolic/concolic/placement.py',
                  'trustdrive_next/solver.py', 'tools/generate_guarded_mpu.py',
                  'tools/generate_extension_wrappers.py', 'tools/generate_mpu_irq_tokens.py',
                  'revision_runtime/bounded_i2c.c', 'revision_runtime/extension_io.c')}}
    start = time.monotonic()

    def save():
        report['elapsed_s'] = time.monotonic() - start
        (output / 'summary.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')
        with (output / 'results.csv').open('w', newline='') as stream:
            writer = csv.DictWriter(stream, fieldnames=['name', 'exit_code', 'elapsed_s', 'log'])
            writer.writeheader()
            for row in report['steps']:
                writer.writerow({key: row[key] for key in writer.fieldnames})

    def run(name, command, timeout=120):
        begin = time.monotonic()
        log = output / 'logs' / (name + '.log')
        print('[RUN] ' + name, flush=True)
        with log.open('wb') as stream:
            try:
                completed = subprocess.run(command, cwd=str(ROOT), env=env, stdout=stream,
                                           stderr=subprocess.STDOUT, timeout=timeout)
                code = completed.returncode
            except subprocess.TimeoutExpired:
                stream.write(b'\nEvaluation step timed out.\n')
                code = 124
        report['steps'].append({'name': name, 'command': command, 'exit_code': code,
                                'elapsed_s': time.monotonic() - begin,
                                'log': str(log.relative_to(output))})
        save()
        if code:
            raise RuntimeError('%s failed (exit %d); see %s' % (name, code, log))

    try:
        report['input_manifest_sha256'] = digest(ROOT / 'artifact/inputs.json')
        report['verified_input_files'] = verify_inputs()
        run('compiler', [compiler, '--version'])
        run('portable-python-tests', python_command('artifact/run_portable_tests.py'))
        run('placement', python_command('artifact/run_placement.py',
            '--trace', ROOT / 'trustdrive_next/examples/i2c_transaction.jsonl',
            '--out-dir', output / 'placement'))
        run('generate-mpu', python_command('tools/generate_guarded_mpu.py',
            '--case-dir', ROOT / MPU, '--output-dir', output / 'generated-mpu'))
        run('generate-extensions', python_command('tools/generate_extension_wrappers.py',
            ROOT / EXTENSIONS, '--output', output / 'generated-extensions'))
        run('generate-irq', python_command('tools/generate_mpu_irq_tokens.py',
            ROOT / IRQ, '--output', output / 'generated-irq'))
        flags = ['-std=c11', '-Wall', '-Wextra', '-Werror', '-g', '-fno-pie', '-no-pie',
                 '-DTD_I2C_MAX_POLLS=8', '-DTD_EXTENSION_MAX_POLLS=8',
                 '-I' + str(ROOT / 'revision_runtime')]
        if not args.no_sanitizers:
            flags.append('-fsanitize=address,undefined')
        for name, sources, includes in (
            ('bounded-i2c', [ROOT / 'revision_runtime/bounded_i2c.c',
                             ROOT / 'revision_runtime/tests/test_bounded_i2c.c'], []),
            ('generated-mpu', [ROOT / 'revision_runtime/bounded_i2c.c',
                               output / 'generated-mpu/generated_mpu.c',
                               ROOT / 'revision_runtime/tests/test_generated_mpu.c'],
                              [output / 'generated-mpu']),
            ('extension-io', [ROOT / 'revision_runtime/extension_io.c',
                              ROOT / 'revision_runtime/tests/test_extension_io.c'], [])):
            binary = output / (name + '-test')
            run('compile-' + name, [compiler] + flags + ['-I' + str(p) for p in includes] +
                [str(p) for p in sources] + ['-o', str(binary)])
            run('test-' + name, [str(binary)])
        for name in ('extensions', 'irq'):
            filename = 'generated_extensions.c' if name == 'extensions' else 'generated_mpu_irq.c'
            folder = output / ('generated-' + name)
            run('compile-emitted-' + name, [compiler] + flags + ['-I' + str(folder), '-c',
                str(folder / filename), '-o', str(folder / (filename + '.o'))])
        if args.dac:
            run('dac-exhaustive', python_command('tools/run_revision_dac_model.py',
                '--output', output / 'dac'), timeout=300)
            dac = json.loads((output / 'dac/summary.json').read_text())
            report['dac'] = {'counts': dac['counts'], 'scope': 'host_digital_model'}
            run('audit-dac', python_command('tools/audit_revision_dac_model.py', output / 'dac'))
        report['passed'] = True
    except Exception as error:
        report['error'] = str(error)
        print('FAIL: ' + str(error), file=sys.stderr)
    finally:
        save()
    print('%s: %s' % ('PASS' if report['passed'] else 'FAIL', output / 'summary.json'))
    return 0 if report['passed'] else 1


if __name__ == '__main__':
    sys.exit(main())
