#!/usr/bin/env python3
"""Package all pinned E1 coverage inputs and review material, then verify bytes."""
import hashlib
import json
from pathlib import Path
import tarfile

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'revision_artifacts'
OUT = BASE / 'e1_coverage_complete_20261017'


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b''): h.update(chunk)
    return h.hexdigest()


def main():
    summary = json.loads((OUT / 'summary.json').read_text())
    receipt = json.loads((OUT / 'completion_audit.json').read_text())
    assert receipt['coverage_reporting_complete'] and receipt['tests_passed']
    paths = set()
    for name, expected in summary['input_sha256'].items():
        path = Path(name) if Path(name).is_absolute() else ROOT / name
        assert digest(path) == expected, name
        paths.add(path)
    paths.update(p for p in OUT.rglob('*') if p.is_file() and
                 p.name not in ('bundle_receipt.json', 'bundle_manifest.json', 'packaging.log') and '__pycache__' not in p.parts)
    paths.update((ROOT / 'tools').rglob('*.py'))
    for pattern in ['e1_capture_bridge', 'e1_sensor_service_bridge', 'e1_current_corpus']:
        paths.update(p for p in (ROOT / 'revision_experiments' / pattern).rglob('*') if p.is_file() and '__pycache__' not in p.parts)
    for name in ['README.md', 'revision_experiment_report_2026-10-17.md',
                 'revision_plan_experiments_2026-10-17.json', 'revision_plan_experiments_2026-10-17.csv',
                 'followup_audit_20261017/summary.json']:
        paths.add(BASE / name)
    members = {str(p.relative_to(ROOT.parent)): p for p in paths}
    assert len(members) == len(paths)
    manifest = dict(layout='Extract into an isolated parent directory: Laelaps/ and revision-plan PDF alongside it.',
        purpose='Current E1 coverage evidence and all directly pinned inputs; not a full SDK installation.',
        input_files=len(summary['input_sha256']),
        files={name: dict(bytes=p.stat().st_size, sha256=digest(p)) for name, p in sorted(members.items())})
    mp = OUT / 'bundle_manifest.json'
    mp.write_text(json.dumps(manifest, indent=2, sort_keys=True) + '\n')
    members[str(mp.relative_to(ROOT.parent))] = mp
    expected = {name: digest(p) for name, p in members.items()}
    archive = BASE / 'e1_coverage_complete_20261017.tar.gz'
    assert not archive.exists(), 'Do not replace an existing evidence archive'
    temporary = archive.with_suffix('.gz.tmp')
    print('packing', len(members), 'files', flush=True)
    with tarfile.open(str(temporary), 'w:gz', compresslevel=6) as bundle:
        for name, p in sorted(members.items()): bundle.add(str(p), arcname=name, recursive=False)
    verified = set()
    with tarfile.open(str(temporary), 'r:gz') as bundle:
        for member in bundle:
            assert member.isfile() and member.name not in verified
            stream = bundle.extractfile(member); h = hashlib.sha256()
            for chunk in iter(lambda: stream.read(1024 * 1024), b''): h.update(chunk)
            assert h.hexdigest() == expected[member.name], member.name
            verified.add(member.name)
    assert verified == set(expected)
    assert digest(BASE / 'e1_capture_and_service_deployment_20261017.tar.gz') == '02854ce9fd259a6d42519e2d589d62a7aac44480ca1989c5f001fb61ccddbda4'
    temporary.rename(archive)
    result = dict(path=str(archive.relative_to(ROOT)), bytes=archive.stat().st_size,
                  sha256=digest(archive), files=len(members), all_members_verified=True,
                  manifest_sha256=digest(mp), previous_archives_unchanged=True)
    (OUT / 'bundle_receipt.json').write_text(json.dumps(result, indent=2, sort_keys=True) + '\n')
    print(json.dumps(result), flush=True)


if __name__ == '__main__':
    main()
