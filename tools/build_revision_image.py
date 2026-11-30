#!/usr/bin/env python3
"""Build isolated revision images on the existing Zephyr VM, saving provenance."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
HOST = 'user@192.168.235.134'
ZEPHYR = '/home/user/zephyrproject/zephyr'
SDK = '/home/user/zephyrproject/zephyr-sdk-0.17.0'
PYTHON = '/home/user/zephyrproject/.venv/bin/python3'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--name', required=True)
    parser.add_argument('--source-root', type=Path, required=True)
    parser.add_argument('--application', required=True, help='Path relative to source root')
    parser.add_argument('--generated', type=Path, help='Copy this validated artifact into snapshot/generated')
    parser.add_argument('--board', default='nrf5340dk/nrf5340/cpuapp')
    parser.add_argument('--cmake', action='append', default=[], help='Extra argument; {source} expands to remote source directory')
    args = parser.parse_args()
    if not re.fullmatch('[a-z0-9_]+', args.name):
        parser.error('name must contain only lowercase letters, numbers and underscores')
    source = args.source_root.resolve()
    application = (source / args.application).resolve()
    if source not in application.parents and source != application:
        parser.error('application must be inside the source root')
    if not (application / 'CMakeLists.txt').is_file():
        parser.error('missing application CMakeLists.txt')
    stamp = time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out = ROOT / 'revision_artifacts/extensions' / (stamp + '_' + args.name)
    out.mkdir(parents=True, exist_ok=False)
    remote = '/home/user/trustdrive_ext_' + stamp + '_' + args.name
    snapshot = out / 'sources'
    shutil.copytree(str(source), str(snapshot), ignore=shutil.ignore_patterns('__pycache__', '*.pyc'))
    if args.generated:
        shutil.copytree(str(args.generated.resolve()), str(snapshot / 'generated'))
    record = dict(evidence_class='build_only_not_hardware_validation', build_status='incomplete',
                  remote_source=remote + '/source', remote_build=remote + '/build',
                  application=args.application, board=args.board, steps=[],
                  sources={str(p.relative_to(snapshot)): digest(p) for p in snapshot.rglob('*') if p.is_file()},
                  builder_sha256=digest(Path(__file__)))

    def save():
        (out / 'build.json').write_text(json.dumps(record, indent=2, sort_keys=True) + '\n')

    def run(name, command, timeout=600, required=True):
        begin = time.monotonic()
        result = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                timeout=timeout)
        # Preserve exact provenance even when an existing source diff contains
        # non-UTF8 comments. Compiler output is still available as a raw log.
        (out / (name + '.log')).write_bytes(result.stdout)
        record['steps'].append(dict(name=name, command=command, exit_code=result.returncode,
                                    elapsed_s=time.monotonic() - begin))
        save()
        print('%s: exit %d' % (name, result.returncode), flush=True)
        if required and result.returncode:
            raise RuntimeError('Step failed: ' + str(out / (name + '.log')))
        return result

    def ssh(name, words, **kwargs):
        return run(name, ['ssh', '-o', 'BatchMode=yes', '-o', 'ConnectTimeout=8', HOST,
                         ' '.join(shlex.quote(str(word)) for word in words)], **kwargs)

    save()
    try:
        ssh('mkdir', ['mkdir', remote])
        run('copy', ['rsync', '-a', str(snapshot) + '/', HOST + ':' + remote + '/source/'])
        ssh('zephyr-version', ['git', '-C', ZEPHYR, 'rev-parse', 'HEAD'])
        ssh('zephyr-dirty', ['git', '-C', ZEPHYR, 'status', '--porcelain'])
        ssh('zephyr-patch', ['git', '-C', ZEPHYR, 'diff', '--binary'])
        for name, location in (
            ('tfm', '/home/user/zephyrproject/modules/tee/tf-m/trusted-firmware-m'),
            ('nordic', '/home/user/zephyrproject/modules/hal/nordic')):
            ssh(name + '-version', ['git', '-C', location, 'rev-parse', 'HEAD'])
            ssh(name + '-dirty', ['git', '-C', location, 'status', '--porcelain'])
            ssh(name + '-patch', ['git', '-C', location, 'diff', '--binary'])
        ssh('compiler', [SDK + '/arm-zephyr-eabi/bin/arm-zephyr-eabi-gcc', '--version'])
        extra = [arg.replace('{source}', remote + '/source') for arg in args.cmake]
        ssh('configure', ['env', 'ZEPHYR_BASE=' + ZEPHYR, 'ZEPHYR_SDK_INSTALL_DIR=' + SDK,
             'cmake', '-S', remote + '/source/' + args.application, '-B', remote + '/build',
             '-GNinja', '-DBOARD=' + args.board, '-DPython3_EXECUTABLE=' + PYTHON] + extra)
        ssh('compile', ['cmake', '--build', remote + '/build', '-j4'])
        files = [('zephyr.elf', 'zephyr/zephyr.elf'), ('zephyr.hex', 'zephyr/zephyr.hex'),
                 ('zephyr.bin', 'zephyr/zephyr.bin'), ('zephyr.map', 'zephyr/zephyr.map'),
                 ('zephyr.dts', 'zephyr/zephyr.dts'), ('zephyr.config', 'zephyr/.config'),
                 ('tfm_s.elf', 'tfm/bin/tfm_s.elf'), ('tfm_merged.hex', 'zephyr/tfm_merged.hex')]
        record['binaries'] = {}
        for name, location in files:
            path = remote + '/build/' + location
            if ssh('exists-' + name, ['test', '-f', path], required=False).returncode:
                continue
            run('fetch-' + name, ['rsync', '-a', HOST + ':' + path, str(out / name)])
            record['binaries'][name] = dict(sha256=digest(out / name), bytes=(out / name).stat().st_size)
        record['build_status'] = 'passed'
    except Exception as error:
        record['build_status'] = 'failed'
        record['error'] = str(error)
        raise
    finally:
        record['finished_utc'] = time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())
        save()
        print('Artifacts: ' + str(out), flush=True)


if __name__ == '__main__':
    main()
