#!/usr/bin/env python3
"""Build a source snapshot in a local, explicitly configured Zephyr workspace."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source-root', type=Path, required=True)
    parser.add_argument('--application', required=True, help='Directory relative to source-root')
    parser.add_argument('--generated', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--zephyr', default=os.environ.get('ZEPHYR_BASE'))
    parser.add_argument('--sdk', default=os.environ.get('ZEPHYR_SDK_INSTALL_DIR'))
    parser.add_argument('--board', default='nrf5340dk/nrf5340/cpuapp/ns')
    parser.add_argument('--jobs', type=int, default=4)
    parser.add_argument('--cmake', action='append', default=[],
                        help='CMake argument; {source} expands to the immutable source snapshot')
    args = parser.parse_args()
    source, output = args.source_root.resolve(), args.output.resolve()
    app = (source / args.application).resolve()
    if app != source and source not in app.parents:
        parser.error('application must be inside source-root')
    if not (app / 'CMakeLists.txt').is_file():
        parser.error('application has no CMakeLists.txt')
    if output == source or source in output.parents:
        parser.error('output must be outside source-root')
    if output.exists():
        parser.error('output directory must be fresh')
    if not args.zephyr or not args.sdk:
        parser.error('Set ZEPHYR_BASE and ZEPHYR_SDK_INSTALL_DIR, or pass --zephyr and --sdk')
    zephyr, sdk = Path(args.zephyr).resolve(), Path(args.sdk).resolve()
    compiler = sdk / 'arm-zephyr-eabi/bin/arm-zephyr-eabi-gcc'
    if not (zephyr / 'CMakeLists.txt').is_file() or not compiler.is_file():
        parser.error('Zephyr source or the SDK ARM compiler is missing')
    if args.jobs < 1 or not shutil.which('cmake') or not shutil.which('ninja'):
        parser.error('CMake, Ninja, and a positive --jobs value are required')
    if args.generated and not (args.generated / 'generation.json').is_file():
        parser.error('generated directory must contain generation.json')
    output.mkdir(parents=True)
    snapshot = output / 'sources'
    shutil.copytree(str(source), str(snapshot),
                    ignore=shutil.ignore_patterns('__pycache__', '*.pyc', '.git'))
    if args.generated:
        shutil.copytree(str(args.generated.resolve()), str(snapshot / 'generated'))
    record = dict(schema=1, evidence_class='build_only_not_hardware_validation',
                  build_status='incomplete', application=args.application, board=args.board,
                  source_root=str(source), zephyr=str(zephyr), sdk=str(sdk),
                  builder_sha256=digest(__file__), steps=[], binaries={},
                  sources={str(p.relative_to(snapshot)): digest(p)
                           for p in snapshot.rglob('*') if p.is_file()})
    env = dict(os.environ, ZEPHYR_BASE=str(zephyr), ZEPHYR_SDK_INSTALL_DIR=str(sdk),
               ZEPHYR_TOOLCHAIN_VARIANT='zephyr')

    def save():
        (output / 'build.json').write_text(json.dumps(record, indent=2, sort_keys=True) + '\n')

    def run(name, command):
        start = time.monotonic()
        with (output / (name + '.log')).open('wb') as log:
            result = subprocess.run(command, env=env, cwd=str(output), stdout=log,
                                    stderr=subprocess.STDOUT, timeout=3600)
        record['steps'].append(dict(name=name, command=command, exit_code=result.returncode,
                                     elapsed_s=time.monotonic() - start))
        save()
        if result.returncode:
            raise RuntimeError('Build step failed: ' + str(output / (name + '.log')))

    save()
    try:
        for name, folder in [('zephyr', zephyr),
                ('tfm', zephyr.parent / 'modules/tee/tf-m/trusted-firmware-m'),
                ('nordic', zephyr.parent / 'modules/hal/nordic')]:
            run(name + '-version', ['git', '-C', str(folder), 'rev-parse', 'HEAD'])
            run(name + '-dirty', ['git', '-C', str(folder), 'status', '--porcelain'])
            run(name + '-patch', ['git', '-C', str(folder), 'diff', '--binary'])
        run('compiler', [str(compiler), '--version'])
        build = output / 'build'
        extra = [word.replace('{source}', str(snapshot)) for word in args.cmake]
        run('configure', ['cmake', '-S', str(snapshot / args.application), '-B', str(build),
            '-GNinja', '-DBOARD=' + args.board, '-DPython3_EXECUTABLE=' + sys.executable] + extra)
        run('compile', ['cmake', '--build', str(build), '--parallel', str(args.jobs)])
        for name, relative in [('zephyr.elf', 'zephyr/zephyr.elf'),
                ('zephyr.bin', 'zephyr/zephyr.bin'), ('zephyr.hex', 'zephyr/zephyr.hex'),
                ('zephyr.map', 'zephyr/zephyr.map'), ('zephyr.dts', 'zephyr/zephyr.dts'),
                ('zephyr.config', 'zephyr/.config'), ('tfm_s.elf', 'tfm/bin/tfm_s.elf'),
                ('tfm_merged.hex', 'zephyr/tfm_merged.hex')]:
            path = build / relative
            if path.is_file():
                shutil.copy2(str(path), str(output / name))
                record['binaries'][name] = dict(sha256=digest(path), bytes=path.stat().st_size)
        if 'zephyr.elf' not in record['binaries']:
            raise RuntimeError('Build did not produce zephyr.elf')
        record['build_status'] = 'passed'
    except Exception as error:
        record['build_status'] = 'failed'
        record['error'] = str(error)
        raise
    finally:
        save()
        print('Build manifest: ' + str(output / 'build.json'))


if __name__ == '__main__':
    main()
