#!/usr/bin/env python3
"""Map approved experimental commitments to evidence and external prerequisites.

This is a documentation/provenance audit, not a new experiment or a claim that
every missing item can be inferred from USB enumeration.
"""
import csv
import datetime
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'revision_artifacts'
OUT = BASE / 'completion_audit_20261016'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    plan_path = BASE / 'revision_plan_experiments_2026-10-16.json'
    plan = json.loads(plan_path.read_text())
    if digest(Path(plan['source_pdf'])) != plan['source_sha256']:
        raise ValueError('Approved revision-plan PDF changed')
    inputs = [plan_path, OUT/'environment.json', OUT/'source_refs.json',
              BASE/'revision_completion_check_20261016T144646Z.json',
              BASE/'revision_completion_check_20261016T151032Z.json']
    for name in ['environment.json', 'source_refs.json']:
        checks = json.loads((OUT/name).read_text())['checks']
        for check in checks:
            path = ROOT/check['log']
            if digest(path) != check['sha256']:
                raise ValueError('Prerequisite log changed: '+str(path))
            inputs.append(path)
    dependencies = {
        'D1': 'Accessible real DAC, model/wiring, and independent analog-output measurement.',
        'D2': 'Accessible remaining original peripherals and LPC55S69, wiring and matched experiment configurations.',
        'D3': 'Identified submitted-paper generator/replayer/helper implementation and its usable version/build provenance.',
        'D4': 'Original per-run Figure 8/9 and Table 3 data with methods, or matched source/configuration and hardware for reruns.'}
    gates = {'E1':['D2','D3'], 'E2':['D3'], 'E3':['D3'], 'E4':['D1','D3'],
             'E5':['D3'], 'E6':['D3'], 'E7':['D2','D3','D4']}
    rows = []
    for package in plan['work_packages']:
        for relative in package['evidence_paths']:
            if not (BASE/relative).exists():
                raise ValueError('Missing evidence: '+relative)
        rows.append(dict(id=package['id'], comment=package['comment'],
            pdf_pages=package['pdf_pages'], title=package['title'],
            status=package['status'], required_measurements=package['required_measurements'],
            measured_scope=package['existing_evidence'], remaining=package['remaining'],
            external_dependencies='; '.join(gates[package['id']]),
            evidence_paths='; '.join(package['evidence_paths'])))
    with (OUT/'requirements.csv').open('w', newline='') as handle:
        writer=csv.DictWriter(handle,fieldnames=list(rows[0]))
        writer.writeheader();writer.writerows(rows)
    result=dict(checked_utc=datetime.datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
        source_pdf=plan['source_pdf'], source_pdf_sha256=plan['source_sha256'],
        plan_complete=False, additional_experimental_samples=0,
        action='Keep measured negative results and declared implementation scopes; do not fabricate missing experiments.',
        dependencies=dependencies, work_packages=rows,
        hardware_enumeration_limit='USB enumerates debug probes, not all connected peripherals. Missing setups are unconfirmed/unavailable, not proven absent.',
        archive_identity_limit='A zero-byte HEAD object prevents resolving that archived Git commit. The separately hashed source snapshot is usable for scoped tests, but equivalence to the submission is unverified.',
        completion_limit='E2/E3/E5 have measured results for the declared restricted backend. The version gate does not invalidate those measurements; it prevents silently promoting them to full historical-generator results.',
        source_sha256={str(path.relative_to(ROOT)):digest(path) for path in inputs},
        audit_script_sha256=digest(Path(__file__)),
        requirements_csv_sha256=digest(OUT/'requirements.csv'))
    (OUT/'summary.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
    print(json.dumps(dict(work_packages=len(rows),plan_complete=False,additional_experimental_samples=0)))


if __name__ == '__main__':
    main()
