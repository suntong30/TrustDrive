#!/usr/bin/env python3
"""Build the auditable, transaction-scoped E1 coverage reporting package."""
import csv
import gzip
import hashlib
import json
from collections import Counter
from pathlib import Path
import struct

from trustdrive_edge_coverage import Firmware, make_scope
from analyze_e1_current_scopes import SourceLines
from e1_coverage_predicates import sensor, capture

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'revision_artifacts'
OUT = BASE / 'e1_coverage_complete_20261017'
INPUTS, ROWS, SCOPES, TABLE = {}, [], [], []


def pin(path, expected=None):
    path = Path(path)
    if not path.is_absolute():
        path = ROOT / path
    value = hashlib.sha256(path.read_bytes()).hexdigest()
    if expected is not None:
        assert value == expected, ('Changed input', str(path), value, expected)
    try:
        name = str(path.relative_to(ROOT))
    except ValueError:
        name = str(path)
    INPUTS[name] = value
    return path


def read(path):
    return json.loads(pin(path).read_text())


def evidence(path):
    value = read(path)
    for key in ['input_sha256', 'inputs_sha256', 'inputs', 'input_results']:
        mapping = value.get(key, {})
        if isinstance(mapping, dict):
            for name, expected in mapping.items():
                if isinstance(expected, str) and len(expected) == 64:
                    pin(name, expected)
    return value


def csvread(path):
    with pin(path).open() as stream:
        return list(csv.DictReader(stream))


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def write_csv(path, rows):
    assert rows
    with path.open('w', newline='') as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader(); writer.writerows(rows)


def pair(row):
    return (int(row['source'], 0), int(row['destination'], 0))


def add_scope(identity, subject, transaction, elf, spec, group, explanation, expected=None):
    path = pin(elf)
    fw = Firmware(path)
    selected, edges, unresolved = make_scope(fw, spec)
    if spec.get('algorithm_range'):
        lo, hi = spec['algorithm_range']
        selected = {pc for pc in selected if lo <= pc < hi}
        edges = {e for e in edges if lo <= e[0] < hi}
        unresolved = {pc for pc in unresolved if lo <= pc < hi}
    if expected is not None:
        assert edges == expected, (identity, 'raw scope mismatch')
    owners = sorted({fw.owner(pc) for pc in selected if fw.owner(pc) is not None})
    scope = dict(id=identity, subject=subject, transaction=transaction, group=group,
        elf=str(path.relative_to(ROOT)), elf_sha256=INPUTS[str(path.relative_to(ROOT))],
        entry_and_exit='Enter each named root; exit at its return or measured non-return/abort boundary.',
        spec=spec, included_functions=[fw.functions[o] for o in owners],
        raw_sites=len({e[0] for e in edges}), raw_outcomes=len(edges),
        edges=[list(e) for e in sorted(edges)],
        it_predicated_instructions=[hex(pc) for pc in sorted(fw.predicated & selected)],
        unresolved_transfers=[dict(pc=hex(pc), instruction=fw.instructions[pc].mnemonic + ' ' + fw.instructions[pc].op_str)
                              for pc in sorted(unresolved)],
        boundary=explanation)
    SCOPES.append(scope)
    return scope, fw, SourceLines(path)


def row(scope, fw, lines, edge, hardware, rationale, **values):
    source, destination = edge; instruction = fw.instructions[source]
    file, line = lines.at(source)
    result = dict(scope=scope['id'], subject=scope['subject'], group=scope['group'],
        transaction=scope['transaction'], elf_sha256=scope['elf_sha256'],
        source=hex(source), destination=hex(destination),
        function='/'.join(fw.functions[fw.owner(source)]['names']),
        instruction=instruction.mnemonic + ' ' + instruction.op_str,
        instruction_bytes=bytes(instruction.bytes).hex(), source_file=file, source_line=line,
        hardware_dependent=hardware, rationale=rationale, contract_excluded=False,
        exclusion_reason='', recorded_hardware_grounded=False, native_physical=False,
        symbolic_selected=False, symbolic_physically_validated=False,
        model_observed=False, native_model_input=False, model_execution_count=0,
        first_model_case='', physical_witness='', model_witness='',
        symbolic_evidence='', hardware_unvalidated=None, unvalidated_reason='')
    result.update(values)
    physical = result['recorded_hardware_grounded'] or result['native_physical'] or result['symbolic_physically_validated']
    result['hardware_unvalidated'] = bool(hardware and not physical)
    if result['hardware_unvalidated']:
        if result['contract_excluded']:
            result['unvalidated_reason'] = 'Unvalidated raw outcome; separate fixed-contract exclusion: ' + result['exclusion_reason']
        elif result['native_model_input']:
            result['unvalidated_reason'] = 'Native CPU edge observed with model input; no matching physical peripheral observation'
        elif result['model_observed']:
            result['unvalidated_reason'] = 'Model edge observed; no matching physical peripheral observation'
        else:
            result['unvalidated_reason'] = 'No credited physical witness; outcome remains in denominator'
    ROWS.append(result)


def finish(scope, note, symbolic_attempted=False):
    rows = [r for r in ROWS if r['scope'] == scope['id']]
    assert len(rows) == scope['raw_outcomes']
    assert len({(r['source'], r['destination']) for r in rows}) == len(rows)
    hardware = [r for r in rows if r['hardware_dependent']]
    retained = [r for r in hardware if not r['contract_excluded']]
    def observed(r):
        return r['recorded_hardware_grounded'] or r['native_physical'] or r['symbolic_physically_validated']
    entry = dict(scope=scope['id'], subject=scope['subject'], transaction=scope['transaction'], group=scope['group'],
        elf_sha256=scope['elf_sha256'], raw_sites=scope['raw_sites'], raw_outcomes=len(rows),
        hardware_sites=len({r['source'] for r in hardware}), hardware_outcomes=len(hardware),
        hardware_contract_excluded=len(hardware)-len(retained), hardware_retained=len(retained),
        recorded_raw=sum(r['recorded_hardware_grounded'] for r in rows),
        recorded_hardware=sum(r['recorded_hardware_grounded'] for r in hardware),
        native_physical_raw=sum(r['native_physical'] for r in rows),
        native_physical_hardware=sum(r['native_physical'] for r in hardware),
        physical_grounded_hardware_union=sum(observed(r) for r in hardware),
        symbolic_attempted=symbolic_attempted,
        symbolic_selected_raw=sum(r['symbolic_selected'] for r in rows),
        symbolic_selected_hardware=sum(r['symbolic_selected'] for r in hardware),
        symbolic_validated_raw=sum(r['symbolic_physically_validated'] for r in rows),
        symbolic_validated_hardware=sum(r['symbolic_physically_validated'] for r in hardware),
        model_raw=sum(r['model_observed'] for r in rows),
        model_hardware=sum(r['model_observed'] for r in hardware),
        native_model_raw=sum(r['native_model_input'] for r in rows),
        native_model_hardware=sum(r['native_model_input'] for r in hardware),
        hardware_unvalidated_raw=sum(r['hardware_unvalidated'] for r in hardware),
        hardware_unvalidated_retained=sum(r['hardware_unvalidated'] for r in retained),
        physical_hardware_percent=100.0 * sum(observed(r) for r in hardware)/len(hardware) if hardware else None,
        model_hardware_percent=100.0 * sum(r['model_observed'] for r in hardware)/len(hardware) if hardware else None,
        it_predicated_instructions=len(scope['it_predicated_instructions']),
        unresolved_transfers=len(scope['unresolved_transfers']), note=note)
    assert entry['physical_grounded_hardware_union'] + entry['hardware_unvalidated_raw'] == len(hardware)
    TABLE.append(entry)


def original():
    baseline = BASE / 'mpu6050_hardware_coverage_20261016'
    old = evidence(baseline / 'summary.json')
    variant = evidence(BASE / 'e1_closure_20261017/sda_policy_analysis/summary.json')
    symbolic = read(BASE / 'mpu6050_symbolic_analysis_20261016/summary.json')
    pin(ROOT / symbolic['campaign'] / 'manifest.json', symbolic['manifest_sha256'])
    symbolic_edges = {tuple(int(x, 0) for x in e) for e in symbolic['selected_candidate_edges']}
    validated = {tuple(int(x, 0) for x in e) for e in symbolic['physically_validated_executed_native_witnessed_edges']}
    raw = csvread(baseline / 'contract_audit/edge_audit.csv')
    annotations = {pair(r): r for r in csvread(baseline / 'hardware_branch_outcomes.csv')}
    new = {pair(r) for r in csvread(BASE / 'e1_closure_20261017/sda_policy_analysis/new_paired_edges.csv')}
    campaign = Path(old['campaign'])
    if not campaign.is_absolute(): campaign = ROOT / campaign
    spec = read(campaign / 'scope.json')['transactions'][0]
    native_variant = set()
    manifest = read(ROOT / variant['campaign'] / 'manifest.json')
    for case in manifest['runs']:
        native = read(ROOT / case['directory'] / 'native.json')
        native_variant.update((int(e['pc'], 0), int(e['next_pc'], 0)) for e in native.get('branch_witnesses', []))
    for policy in ['default', 'policy_union']:
        s, fw, lines = add_scope('mpu6050.native.' + policy, 'MPU6050',
            'native sample read / ' + policy, ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/zephyr.elf', spec,
            'original', 'Driver + named TWIM ISR/callback and direct helper closure. Hardware slice excludes RTOS internals and separately labelled lifecycle predicates.',
            {pair(r) for r in raw})
        for item in raw:
            e = pair(item); a = annotations.get(e, {})
            hw = bool(a and a['category'] != 'lifecycle_derived')
            recorded = item['raw_observed'] == 'True' or (policy == 'policy_union' and e in new)
            native = bool(a.get('native_witness_cases')) or (policy == 'policy_union' and e in native_variant)
            row(s, fw, lines, e, hw, a.get('origin', 'Outside explicitly reviewed driver/peripheral-control slice'),
                recorded_hardware_grounded=recorded, native_physical=native,
                symbolic_selected=e in symbolic_edges, symbolic_physically_validated=e in validated,
                contract_excluded=bool(item['rule_id']), exclusion_reason=item['reason'],
                physical_witness=a.get('observed_cases', '') + ('; policy campaign' if policy == 'policy_union' and e in new else ''),
                symbolic_evidence=str((BASE / 'mpu6050_symbolic_analysis_20261016/windows.csv').relative_to(ROOT)) if e in symbolic_edges else '')
        finish(s, 'Distinct edges only. Default 29/54, policy union 30/54; 20 explicit hardware-slice exclusions yield 29/34 and 30/34. Union rows overlap and must not be added.', True)
    archived = evidence(BASE / 'e1_closure_20261017/not_ready_analysis/summary.json')
    specdata = read(BASE / 'e1_closure_20261017/archived_mpu_scope.json')
    rows = csvread(BASE / 'e1_closure_20261017/not_ready_analysis/branch_outcomes.csv')
    s, fw, lines = add_scope('mpu6050.secure.read', 'MPU6050', 'archived secure readiness/sample fetch',
        ROOT / specdata['elf_path'], specdata['transactions'][0], 'original', specdata['limit'], {pair(r) for r in rows})
    for r in rows:
        row(s, fw, lines, pair(r), r['hardware_or_completion_site'] == 'True', r['origin'],
            native_physical=r['selected_native_witness'] == 'True', physical_witness=archived['campaign'])
    finish(s, 'Selected native physical edge witnesses; different ELF from native recorder. No trace-based numerator is transferred.')
    gpio = read(BASE / 'gpio_contract_audit/final_2026-09-13/summary.json')
    rows = csvread(BASE / 'e1_integrated_20261017/gpio_predicate_outcomes.csv')
    spec = read(BASE / 'gpio_led_scope.json')['transactions'][0]
    s, fw, lines = add_scope('gpio.native.configure', 'GPIO / motor interface', 'fixed P0.28 configure',
        ROOT / 'proj/nrf5340dk/gpio_led_blinky_trustdrive/zephyr.elf', spec, 'original',
        'Original fixed pin configure scope; raw CPU/atomic/software state branches retained. No motor motion or peripheral-input-dependent branch is claimed.', {pair(r) for r in rows})
    for r in rows:
        row(s, fw, lines, pair(r), r['peripheral_value_dependent'] == 'True', r['predicate_origin'],
            recorded_hardware_grounded=r['recorder_observed'] == 'True', native_physical=r['target_observed'] == 'True',
            contract_excluded=bool(r['rule_id']), exclusion_reason=r['audit_reason'] if r['rule_id'] else '',
            physical_witness='revision_artifacts/gpio_contract_audit/final_2026-09-13/edge_witnesses.csv')
    finish(s, 'Hardware-dependent denominator zero: percentage N/A. Raw 85/130, or 85/89 after 41 documented exclusions.')


def sensor_label(subject, fw, lines, pc, previous):
    file, line = lines.at(pc)
    function = fw.functions[fw.owner(pc)]['names'][0]
    return sensor(subject, function, Path(file).name, line, fw.instructions[pc], previous)


def audit_sensor_trace(result, directory, fw):
    allowed = {p: {tuple(e) for e in result['scope'][p]['edges']} for p in ['init', 'read']}
    endings = {i.address + i.size: i.address for i in fw.instructions.values()}
    roots = {fw.resolve('tfm_sensor_init'): 1, fw.resolve('tfm_sensor_read'): 2}
    unions = {p: Counter() for p in ['init', 'read']}
    witnesses = {p: {} for p in ['init', 'read']}
    for case in result['cases']:
        path = pin(directory / case['trace'], case['trace_sha256'])
        pin(case['program'], case['program_sha256'])
        counts = {p: Counter() for p in allowed}
        visits = {p: Counter() for p in allowed}
        first = {p: {} for p in allowed}
        previous, phase, blocks = None, 0, 0
        with gzip.open(str(path), 'rb') as stream:
            while True:
                data = stream.read(12 * 8192)
                if not data: break
                assert len(data) % 12 == 0
                for pc, size, reported_phase in struct.iter_unpack('<III', data):
                    phase = roots.get(pc, phase)
                    assert phase == reported_phase
                    if previous is not None and previous[1] in (1, 2):
                        label = 'init' if previous[1] == 1 else 'read'
                        edge = (previous[0], pc)
                        if edge in allowed[label]:
                            counts[label][edge] += 1; visits[label][edge[0]] += 1
                            first[label].setdefault(edge, visits[label][edge[0]])
                    previous = (endings.get(pc + size), phase); blocks += 1
        assert blocks == case['executed_blocks']
        for phase in allowed:
            expected = {(e['source'], e['destination']): e['count'] for e in case['edges'][phase]}
            assert dict(counts[phase]) == expected
            for e in case['edges'][phase]:
                assert first[phase][(e['source'], e['destination'])] == e['first_site_occurrence']
            unions[phase].update(counts[phase])
            for e in counts[phase]: witnesses[phase].setdefault(e, case['case'])
    return unions, witnesses


def evaluate_branch(fw, pc, registers):
    from trustdrive_edge_coverage import target
    i = fw.instructions[pc]; m = i.mnemonic.split('.')[0]
    flags = registers[16]
    n, z, c, v = [(flags >> bit) & 1 for bit in [31, 30, 29, 28]]
    tests = dict(beq=z, bne=not z, bhs=c, bcs=c, blo=not c, bcc=not c,
                 bmi=n, bpl=not n, bvs=v, bvc=not v, bhi=c and not z,
                 bls=not c or z, bge=n == v, blt=n != v, bgt=not z and n == v,
                 ble=z or n != v)
    if m in ('cbz', 'cbnz'):
        name = i.reg_name(i.operands[0].reg)
        aliases = dict(sb=9, sl=10, fp=11, ip=12, sp=13, lr=14, pc=15)
        index = int(name[1:]) if name.startswith('r') and name[1:].isdigit() else aliases[name]
        taken = (registers[index] == 0) if m == 'cbz' else (registers[index] != 0)
    else:
        taken = tests[m]
    return target(i) if taken else pc + i.size


def sensors():
    previous = read(BASE / 'e1_current_20261017/material_audit/read_branch_annotations.json')
    oldsummary = evidence(BASE / 'e1_simulation_20261017/analysis_v2/summary.json')
    oldrows = csvread(BASE / 'e1_simulation_20261017/analysis_v2/branch_outcomes.csv')
    current = evidence(BASE / 'e1_current_20261017/evidence_analysis/summary.json')
    native = evidence(OUT / 'sensor_native_v1/manifest.json')
    assert native['complete'] and native['restored'] and len(native['rows']) == 76
    pin(OUT / 'sensor_native_v1/original_flash.bin', native['original_flash_sha256'])
    assert 'Verify successful.' in pin(OUT / 'sensor_native_v1/restore.log').read_text()
    pin(ROOT / 'tools/run_e1_sensor_edge_witnesses.py', native['runner_sha256'])
    pin(ROOT / 'tools/run_e1_sensor_service_coverage.py')
    for name in ['mpu9250', 'mma845x', 'mpl3115a2', 'mag3110', 'dht11']:
        for phase in ['read', 'init']:
            data = read(BASE / ('e1_current_20261017/binary_scopes/%s_%s.json' % (name, phase)))
            chosen = [r for r in oldrows if r['subject'] == name and r['phase'] == phase]
            s, fw, lines = add_scope(name + '.current.' + phase, name.upper(),
                'current secure ' + phase, ROOT / data['elf'], data['spec'],
                'original' if phase == 'read' else 'initialization_appendix',
                'Direct callback/helper closure. printf and psa_write are model boundary shims; their static branches stay raw. Not full secure boot. Initialization and reads are separate.',
                {pair(r) for r in chosen})
            selected = {tuple(int(x, 0) for x in e) for e in current['selected_native_outcomes_by_scope'].get(name + '_' + phase, [])}
            for r in chosen:
                e = pair(r); hardware, rationale = sensor_label(name, fw, lines, e[0], previous)
                if phase == 'read':
                    assert hardware == (r['hardware_dependent'] == 'True')
                row(s, fw, lines, e, hardware, rationale,
                    model_observed=r['simulation_observed'] == 'True', model_execution_count=int(r['executions']),
                    first_model_case=r['first_case'], native_physical=e in selected,
                    model_witness='revision_artifacts/e1_simulation_20261017/analysis_v2/case_edges.csv',
                    physical_witness='revision_artifacts/e1_current_20261017/evidence_analysis/selected_native_outcomes.csv' if e in selected else '')
            finish(s, 'Model stimulus and strict transcript playback; selected physical init NACK witnesses, where present, are not transferred to reads.')
        path = OUT / 'sensor_arm_v1' / name / 'results.json'
        result = read(path)
        assert result['complete'] and result['runner_sha256'] == INPUTS['tools/run_e1_sensor_service_coverage.py']
        fw = Firmware(pin(result['elf'], result['elf_sha256']))
        counts, cases = audit_sensor_trace(result, path.parent, fw)
        witnessed = {}
        for r in native['rows']:
            if r['subject'] != name: continue
            assert r['elf_sha256'] == result['elf_sha256'] and r['actual_successor_matches']
            pin(r['program'], r['program_sha256'])
            pin(OUT / 'sensor_native_v1' / r['raw_evidence'], r['raw_evidence_sha256'])
            for hit in r['observations']:
                assert hit['registers_r0_to_xpsr'][15] & ~1 == hit['source']
                assert evaluate_branch(fw, hit['source'], hit['registers_r0_to_xpsr']) == hit['destination']
                witnessed.setdefault((hit['source'], hit['destination']), r['raw_evidence'])
        assert set(witnessed) == set(counts['read'])
        for phase in ['read', 'init']:
            spec = dict(functions=['tfm_sensor_' + phase], excluded_functions=result['scope'][phase]['exclusions'])
            s, fw, lines = add_scope(name + '.bridge.' + phase, name.upper(),
                'deployed source-service ' + phase, ROOT / result['elf'], spec,
                'new_service' if phase == 'read' else 'initialization_appendix',
                'Original sensor/transport source in separate service ELF. Interpreter, PSA capture, printf and C library excluded explicitly. No ISR, full TF-M scheduler, or physical peripheral coverage credit.',
                {tuple(e) for e in result['scope'][phase]['edges']})
            for e in map(tuple, s['edges']):
                hw, reason = sensor_label(name, fw, lines, e[0], previous)
                row(s, fw, lines, e, hw, reason, model_observed=e in counts[phase],
                    model_execution_count=counts[phase][e], first_model_case=cases[phase].get(e, ''),
                    model_witness=str(path.relative_to(ROOT)), native_model_input=phase == 'read' and e in witnessed,
                    physical_witness='revision_artifacts/e1_coverage_complete_20261017/sensor_native_v1/' + witnessed[e] if phase == 'read' and e in witnessed else '')
            finish(s, 'Exact new ELF: counted independently. Native CPU witnesses use model MMIO input. Harness EOF/mismatch termination does not implement a timeout in the archived driver.')
        print('audited sensor', name, flush=True)


def audit_capture(result, directory, fw, allowed):
    endings = {i.address + i.size: i.address for i in fw.instructions.values()}
    total, first = Counter(), {}
    for case in result['cases']:
        trace = pin(directory / case['trace'], case['trace_sha256'])
        previous, edges = None, Counter()
        with gzip.open(str(trace), 'rb') as stream:
            while True:
                data = stream.read(8 * 8192)
                if not data: break
                assert len(data) % 8 == 0
                for pc, size in struct.iter_unpack('<II', data):
                    if (previous, pc) in allowed:
                        edges[(previous, pc)] += 1
                    previous = endings.get(pc + size)
        assert set(edges) == {tuple(e) for e in case['edges']}
        total.update(edges)
        for e in edges: first.setdefault(e, str(directory.relative_to(ROOT)) + '/' + case['name'])
    return total, first


def cameras():
    summary = evidence(BASE / 'e1_camera_20261017/analysis/summary.json')
    rows = csvread(BASE / 'e1_camera_20261017/analysis/branch_outcomes.csv')
    current = read(BASE / 'e1_current_20261017/evidence_analysis/summary.json')
    bridge = evidence(BASE / 'e1_bridge_completion_20261017/summary.json')
    pin(ROOT / 'tools/run_e1_capture_edge_cases.py')
    for platform in ['nrf', 'lpc']:
        prior_scope = read(BASE / ('e1_camera_20261017/analysis/scope_%s.json' % platform))
        old_scope = read(BASE / ('e1_current_20261017/binary_scopes/native_%s_ov2640_configure.json' % platform))
        chosen = [r for r in rows if r['platform'] == platform]
        s, fw, lines = add_scope('ov2640.' + platform + '.apis', 'OV2640 / ' + platform,
            'camera init/format/control/get/stream/enqueue API set', ROOT / old_scope['elf'], prior_scope['spec'],
            'original', prior_scope['projection'] + '. Roots and individual API return boundaries listed in spec; bus and sleep shims are explicit. Stream stubs and unsupported enqueue remain in scope.',
            {pair(r) for r in chosen})
        native = set()
        for suffix in ['configure', 'enqueue_api']:
            native |= {tuple(int(x, 0) for x in e) for e in current['selected_native_outcomes_by_scope'].get('native_' + platform + '_ov2640_' + suffix, [])}
        for r in chosen:
            e = pair(r)
            row(s, fw, lines, e, r['hardware_predicate'] == 'True', r['hardware_reason'] or 'API arguments, cache, iteration or software dispatch',
                model_observed=int(r['simulated_count']) > 0, model_execution_count=int(r['simulated_count']),
                native_physical=e in native,
                model_witness='revision_artifacts/e1_camera_20261017/analysis/branch_outcomes.csv',
                physical_witness='revision_artifacts/e1_current_20261017/evidence_analysis/selected_native_outcomes.csv' if e in native else '')
        finish(s, 'Hardware predicates are modeled bus result/register values. No physical SCCB/camera validation. Native nRF API-dispatch witnesses do not validate image capture.')
        olddir = BASE / 'e1_capture_bridge_20261017' / ('nrf_arm_v1' if platform == 'nrf' else 'lpc_arm_v2')
        newdir = OUT / 'capture_extra_v2' / platform
        old, new = read(olddir / 'results.json'), read(newdir / 'results.json')
        assert new['runner_sha256'] == INPUTS['tools/run_e1_capture_edge_cases.py']
        elf = pin(new['elf'], new['elf_sha256'])
        assert old['elf_sha256'] == new['elf_sha256']
        lo, hi = new['scope']['range']
        s, fw, lines = add_scope('capture.' + platform + '.algorithm', 'OV2640 DVP adapter / ' + platform,
            'new 160x120 RGB565 capture to 48x48/64x64 ROI', elf,
            dict(ranges=[[lo, hi]], algorithm_range=[lo, hi]), 'new_capture',
            'Pure e1_capture entry/return. Callback implementations, C library, RTOS, DMA and physical DVP timing outside algorithm projection. Original driver has no working capture backend.',
            {tuple(e) for e in new['scope']['edges']})
        counts, cases = Counter(), {}
        for result, directory in [(old, olddir), (new, newdir)]:
            observed, first = audit_capture(result, directory, fw, {tuple(e) for e in s['edges']})
            counts.update(observed)
            for e, value in first.items(): cases.setdefault(e, value)
        for e in map(tuple, s['edges']):
            hardware, reason = capture(lines.at(e[0])[1])
            row(s, fw, lines, e, hardware, reason,
                model_observed=e in counts, model_execution_count=counts[e], first_model_case=cases.get(e, ''),
                model_witness=str((newdir / 'results.json').relative_to(ROOT)))
        finish(s, 'Model union is 78/80 raw. Two unobserved state-dispatch outcomes remain in raw and hardware denominators; no new feasibility exclusion. Existing 246 native TF-M calls have output oracles, not per-edge traces.')
        assert len(counts) == 78
        print('audited camera', platform, flush=True)


def inventories():
    # Preserve larger MCU/RTOS and diagnostic scopes as context. Their raw
    # denominators are not silently replaced by the driver/API projections.
    contexts = []
    camera = read(BASE / 'e1_camera_20261017/analysis/summary.json')
    for path in sorted((BASE / 'e1_current_20261017/binary_scopes').glob('native_*.json')):
        data = read(path); pin(data['elf'], data['elf_sha256'])
        contexts.append(dict(scope=path.stem, source=str(path.relative_to(ROOT)),
            elf=data['elf'], elf_sha256=data['elf_sha256'], raw_outcomes=data['outcomes'],
            hardware_outcomes=None, classification='context-only full MCU/RTOS or diagnostic closure; not an evaluated hardware-coverage slice',
            spec=data['spec'], included_functions=data['included_functions'],
            unresolved=data['unresolved_transfers'], it_blocks=data['it_blocks'], edges=data['edges']))
    write_json(OUT / 'auxiliary_scope_inventory.json', contexts)
    unsupported = dict(subject='Original OV2640 capture', raw_outcomes=None, hardware_outcomes=None,
        status='unsupported_in_current_driver', reason='No capture/enqueue/dequeue backend. No executed capture transaction exists from which to infer a denominator. New adapter is a separately named extension.',
        evidence='revision_artifacts/e1_current_20261017/material_audit/camera_capabilities.json')
    pin(unsupported['evidence'])
    write_json(OUT / 'unsupported_transaction.json', unsupported)


def main():
    OUT.mkdir(exist_ok=True)
    pin(ROOT / 'tools/complete_e1_coverage.py')
    pin(ROOT / 'tools/e1_coverage_predicates.py')
    pin('/home/user/avatar2/SenSys27-paper17-Revision-Plan.pdf',
        '08a30a56233caf2e6834b045cdf2c70ced6430d11b6870d63d96b2462a1b824b')
    for name in ['plan-page-03.txt', 'plan-page-04.txt']:
        pin(BASE / 'e1_closure_20261017/references' / name)
    frozen = read(BASE / 'unchanged_technique_20261016/subject_manifest.json')
    for path, expected in frozen['files'].items(): pin(path, expected)
    assert len(frozen['files']) == 978
    original(); print('audited original MPU/GPIO', flush=True)
    sensors(); cameras(); inventories()
    assert len(TABLE) == 28 and len(SCOPES) == 28
    write_csv(OUT / 'branch_outcomes.csv', ROWS)
    write_csv(OUT / 'hardware_unvalidated_outcomes.csv', [r for r in ROWS if r['hardware_unvalidated']])
    write_csv(OUT / 'model_unobserved_outcomes.csv', [r for r in ROWS if r['group'] in ('new_service', 'new_capture') and not r['model_observed']])
    write_csv(OUT / 'coverage.csv', TABLE)
    write_json(OUT / 'coverage.json', TABLE)
    write_json(OUT / 'scopes.json', SCOPES)
    write_json(OUT / 'summary.json', dict(
        coverage_reporting_complete=True, all_declared_primary_scopes_classified=True,
        revision_requires_100_percent=False, whole_original_E1_claim_verified=False,
        submission_version_identity_required=False, original_peripheral_classes=8,
        primary_coverage_rows=18, initialization_rows=10, scope_rows=len(SCOPES),
        outcome_rows=len(ROWS), all_outcomes_have_rationale=all(bool(r['rationale']) for r in ROWS),
        frozen_files_unchanged=978, new_sensor_model_cases=68,
        new_native_model_edge_witnesses=76, new_camera_boundary_cases=26,
        new_camera_raw_union_per_elf=[78, 80], new_sensor_physical_peripheral_validations=0,
        new_camera_physical_peripheral_validations=0, new_original_symbolic_validations=0,
        all_new_board_campaigns_restored=True,
        limitations=['No model input is credited as physical-peripheral validation.',
            'Different ELFs, initialization/read scopes, and overlapping policy rows are not pooled.',
            'Hardware predicate classification is a reviewed driver/transport slice, not whole-program taint completeness.',
            'Unresolved transfers and IT-predicated instructions are listed separately, not denominator zeros.',
            'Original absent capture is unsupported; the new adapter does not retroactively establish it.',
            'Coverage reporting completion does not claim all original synthesis/physical-device claims succeeded.'],
        input_sha256=INPUTS))
    print(json.dumps(dict(scopes=len(SCOPES), outcomes=len(ROWS), pinned_inputs=len(INPUTS), complete=True)))


if __name__ == '__main__':
    main()
