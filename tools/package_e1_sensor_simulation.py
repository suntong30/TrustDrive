#!/usr/bin/env python3
"""Package the final E1 peripheral simulation as an auditable checkout overlay."""
import json
from pathlib import Path
import tarfile
from analyze_e1_current_scopes import BASE as CURRENT, write_json, verify_build
from run_tfm_probe import ROOT, digest

BASE=ROOT/'revision_artifacts/e1_simulation_20261017'


def main():
    summary=json.loads((BASE/'analysis_v2/summary.json').read_text())
    if not summary['evidence_consistent'] or summary['cases']!=68 or summary['whole_e1_complete']:
        raise ValueError('Unexpected campaign status')
    if summary['analyzer_sha256']!=digest(ROOT/'tools/analyze_e1_sensor_simulation.py'):
        raise ValueError('Re-run the analyzer')
    for name,value in summary['inputs_sha256'].items():
        if digest(ROOT/name)!=value:raise ValueError('Changed analysis input: '+name)
    tests=(BASE/'evidence_tests.log').read_text()
    if 'Ran 11 tests' not in tests or not tests.rstrip().endswith('OK'):raise ValueError('Evidence tests have not passed')
    files=set()
    def add(path):
        if path.is_dir():
            files.update(x for x in path.rglob('*') if x.is_file() and '__pycache__' not in x.parts)
        else:files.add(path)
    for name in ['formal_v2','analysis_v2','formal_v2.log','evidence_tests.log','MODEL_AND_REPRODUCE.txt',
                 'e1_simulation_insert.tex','protocol_references.json','references/index.json','references/dht11.pdf']:
        add(BASE/name)
    for name in ['e1_sensor_emulator.py','run_e1_sensor_simulation.py','analyze_e1_sensor_simulation.py',
                 'package_e1_sensor_simulation.py','tests/test_e1_sensor_simulation.py',
                 'trustdrive_edge_coverage.py','analyze_e1_current_scopes.py','run_tfm_probe.py',
                 'pointer_probe_evidence.py','freeze_revision_subjects.py']:
        add(ROOT/'tools'/name)
    for name in ['build_index.json','binary_scopes','material_audit/read_branch_annotations.json']:
        add(CURRENT/name)
    for row in json.loads((CURRENT/'build_index.json').read_text()):
        directory=ROOT/row['build_directory'];verify_build(directory)
        for name in ['tfm_s.elf','build.json','sources']:add(directory/name)
        identity=json.loads((directory/'sources/subject_identity.json').read_text())
        for source in identity['implementation_files_copied_unchanged']:add(ROOT/source['original'])
    add(ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json')
    for path in files:
        if not path.is_file():raise ValueError('Missing artifact: '+str(path))
    manifest=dict(kind='checkout_overlay',authoritative_campaign='formal_v2',
        files={str(p.relative_to(ROOT)):digest(p) for p in sorted(files)},
        model_cases=68,transcript_playbacks=68,physical_validations_added=0,
        original_technique_changed=False,whole_e1_complete=False,
        omitted='Earlier pilot/formal runs are superseded and not counted. Full frozen checkout, Python environment and toolchains are prerequisites, not bundled.',
        packager_sha256=digest(Path(__file__)))
    write_json(BASE/'bundle_manifest.json',manifest);add(BASE/'bundle_manifest.json')
    archive=ROOT/'revision_artifacts/e1_sensor_simulation_20261017.tar.gz'
    with tarfile.open(str(archive),'w:gz') as tar:
        for path in sorted(files):tar.add(str(path),arcname=str(path.relative_to(ROOT)),recursive=False)
    checked=0
    import hashlib
    with tarfile.open(str(archive),'r:gz') as tar:
        for name,expected in manifest['files'].items():
            if hashlib.sha256(tar.extractfile(name).read()).hexdigest()!=expected:raise ValueError('Archive verification failed')
            checked+=1
    receipt=dict(archive=str(archive.relative_to(ROOT)),bytes=archive.stat().st_size,sha256=digest(archive),
        verified_payload_files=checked,bundle_manifest_sha256=digest(BASE/'bundle_manifest.json'))
    write_json(BASE/'bundle_receipt.json',receipt);print(json.dumps(receipt,indent=2))


if __name__=='__main__':main()
