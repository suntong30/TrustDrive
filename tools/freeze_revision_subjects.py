#!/usr/bin/env python3
"""Record/check experiment subjects without modifying their implementation."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
SUFFIXES = {'.py', '.c', '.h', '.S', '.cmake', '.txt', '.json', '.yaml', '.in',
            '.conf', '.overlay', '.elf', '.bin', '.hex'}
DIRS = ['concolic/concolic', 'avatar2/avatar2', 'proj/nrf5340dk', 'revision_runtime',
        'revision_artifacts/upstream', 'revision_artifacts/original_source_audit_20261016/snapshot']
FILES = ['qemu-3.0.0/hw/arm/flex.c', 'qemu-3.0.0/hw/intc/armv7m_nvic.c',
         'qemu-3.0.0/qapi/misc.json', 'build/arm-softmmu/qemu-system-arm']


def digest(path):
    value = hashlib.sha256()
    with path.open('rb') as handle:
        for block in iter(lambda: handle.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def collect():
    result = {}
    for root in DIRS:
        for path in (ROOT / root).rglob('*'):
            relative = path.relative_to(ROOT)
            if (path.is_file() and path.suffix in SUFFIXES and
                    not any(part in ('__pycache__', 'logfiles', '.git', 'build')
                            or part.startswith('trustdrive_next_out_') for part in relative.parts)):
                result[str(relative)] = digest(path)
    for relative in FILES:
        path = ROOT / relative
        if path.is_file():
            result[relative] = digest(path)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('manifest', type=Path)
    parser.add_argument('--create', action='store_true')
    args = parser.parse_args()
    if args.create:
        if args.manifest.exists():
            parser.error('Never overwrite a frozen subject manifest')
        result = dict(created_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
                      objective='Complete approved revision experiments without changing the current technique.',
                      scope='Source and binary identity, not certification of equivalence to the published implementation.',
                      repository_head=subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=str(ROOT)).decode().strip(),
                      files=collect())
        args.manifest.parent.mkdir(parents=True, exist_ok=True)
        args.manifest.write_text(json.dumps(result, indent=2, sort_keys=True) + '\n')
        print('Frozen %d source/binary hashes at %s' % (len(result['files']), args.manifest))
    else:
        result = json.loads(args.manifest.read_text())
        changed = [name for name, expected in result['files'].items()
                   if not (ROOT / name).is_file() or digest(ROOT / name) != expected]
        print(json.dumps(dict(files_checked=len(result['files']), changed=changed, unchanged=not changed)))
        return int(bool(changed))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
