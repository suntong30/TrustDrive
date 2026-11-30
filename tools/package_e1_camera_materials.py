#!/usr/bin/env python3
"""Verified checkout overlay for OV2640 and consolidated E1 reporting."""
import ast
import hashlib
import json
from pathlib import Path
import tarfile
from e1_camera_emulator import sha

ROOT=Path(__file__).resolve().parents[1]
CAM=ROOT/'revision_artifacts/e1_camera_20261017'
DOC=ROOT/'revision_artifacts/e1_integrated_20261017'

def main():
    camera=json.loads((CAM/'analysis/summary.json').read_text())
    completion=json.loads((DOC/'completion.json').read_text())
    if camera['model_cases']!=206 or completion['whole_e1_complete']:raise ValueError('Incorrect completion status')
    for mapping in [camera['inputs'],completion['provenance'],json.loads((DOC/'gpio_predicate_summary.json').read_text())['inputs']]:
        for path,expected in mapping.items():
            if sha(ROOT/path)!=expected:raise ValueError('Changed input '+path)
    frozen=ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json'
    records=json.loads(frozen.read_text())['files']
    for path,expected in records.items():
        if sha(ROOT/path)!=expected:raise ValueError('Changed frozen implementation '+path)
    if 'Ran 8 tests' not in (CAM/'tests.log').read_text() or not (CAM/'tests.log').read_text().rstrip().endswith('OK'):
        raise ValueError('Camera regression tests missing')
    files=set()
    def add(path):
        path=path.resolve()
        if path.is_dir():
            files.update(x for x in path.rglob('*') if x.is_file() and '__pycache__' not in x.parts)
        else:
            if not path.is_file():raise ValueError('Missing '+str(path))
            files.add(path)
    for name in ['formal','analysis','formal.log','analysis.log','tests.log','references','MODEL_AND_REPRODUCE.txt']:add(CAM/name)
    for path in DOC.iterdir():
        if path.name not in ['bundle_manifest.json','bundle_receipt.json']:add(path)
    manifest=json.loads((CAM/'formal/manifest.json').read_text())
    for record in manifest['subjects'].values():
        directory=(ROOT/record['path']).parent
        for name in ['zephyr.elf','build.json','sources']:add(directory/name)
    add(frozen)
    for relative in completion['provenance']:add(ROOT/relative)
    gpio=json.loads((DOC/'gpio_predicate_summary.json').read_text())
    for relative in gpio['inputs']:add(ROOT/relative)
    for name in ['README.md','revision_experiment_report_2026-10-17.md','revision_plan_experiments_2026-10-17.json',
                 'revision_plan_experiments_2026-10-17.csv']:
        add(ROOT/'revision_artifacts'/name)
    # Prior archives remain immutable nested artifacts with their own manifests.
    for name in ['e1_sensor_simulation_20261017.tar.gz','e1_current_materials_20261017.tar.gz']:
        add(ROOT/'revision_artifacts'/name)
    for receipt_name in ['e1_simulation_20261017/bundle_receipt.json','e1_current_materials_20261017.tar.audit.json']:
        receipt_path=ROOT/'revision_artifacts'/receipt_name;receipt=json.loads(receipt_path.read_text())
        path=ROOT/receipt['archive']
        if sha(path)!=receipt['sha256'] or not tarfile.is_tarfile(str(path)):
            raise ValueError('Prior archive changed')
        add(receipt_path)
    for name in ['binary_scopes','material_audit','build_index.json']:add(ROOT/'revision_artifacts/e1_current_20261017'/name)
    pending=[ROOT/'tools'/x for x in ['e1_camera_emulator.py','run_e1_camera_simulation.py','analyze_e1_camera_simulation.py',
        'tests/test_e1_camera_simulation.py','audit_e1_gpio_predicates.py','build_e1_integrated_materials.py',
        'package_e1_camera_materials.py','freeze_revision_subjects.py']]
    visited=set()
    while pending:
        path=pending.pop().resolve()
        if path in visited:continue
        visited.add(path);add(path)
        for node in ast.walk(ast.parse(path.read_text())):
            modules=([node.module] if isinstance(node,ast.ImportFrom) else
                     [x.name for x in node.names] if isinstance(node,ast.Import) else [])
            for module in modules:
                if module:
                    helper=ROOT/'tools'/(module.split('.')[0]+'.py')
                    if helper.is_file():pending.append(helper)
    payload={str(p.relative_to(ROOT)):sha(p) for p in sorted(files)}
    bundle=dict(kind='existing_checkout_overlay',files=payload,camera_model_cases=206,camera_strict_api_playbacks=206,
        combined_model_cases=274,frames_captured=0,physical_validations_added=0,whole_e1_complete=False,
        frozen_files_verified=len(records),source_tools_included=True,
        prerequisites='Existing checkout and Python dependencies. Older physical recorder raw traces are referenced in repository summaries, not duplicated. Nested prior archives preserve their own historical hashes.',
        packager_sha256=sha(__file__))
    path=DOC/'bundle_manifest.json';path.write_text(json.dumps(bundle,indent=2,sort_keys=True)+'\n');files.add(path)
    archive=ROOT/'revision_artifacts/e1_camera_and_integrated_20261017.tar.gz'
    with tarfile.open(str(archive),'w:gz') as tar:
        for path in sorted(files):tar.add(str(path),arcname=str(path.relative_to(ROOT)),recursive=False)
    with tarfile.open(str(archive),'r:gz') as tar:
        for name,expected in payload.items():
            if hashlib.sha256(tar.extractfile(name).read()).hexdigest()!=expected:raise ValueError('Archive content mismatch '+name)
    receipt=dict(path=str(archive.relative_to(ROOT)),sha256=sha(archive),bytes=archive.stat().st_size,
        files_verified=len(payload),frozen_files_verified=len(records),manifest_sha256=sha(DOC/'bundle_manifest.json'))
    (DOC/'bundle_receipt.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt,indent=2))

if __name__=='__main__':main()
