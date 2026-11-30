#!/usr/bin/env python3
"""Fixed-denominator GPIO input campaign with paired target single-step traces.

This extends recorder testing, not generated TF-M deployment. Raw observations
and failed cases are retained. New inputs are not credited to symbolic execution.
"""
import argparse
import csv
import fcntl
import json
import os
from pathlib import Path
import shutil
import signal
import subprocess
import sys
import time

import pylink
from trustdrive_edge_coverage import (Firmware, execution_stream, make_scope,
                                     number, report, sha256)

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT / 'proj/nrf5340dk/gpio_led_blinky_trustdrive'
SCOPE = ROOT / 'revision_artifacts/gpio_led_scope.json'
SERIAL = int(os.environ.get('TRUSTDRIVE_JLINK_SERIAL', os.environ.get('LAELAPS_JLINK_SERIAL', '1050037842')))
ELF_HASH = '069cff06c11895c4141b0821f9a9a51c0152696144ec6cec7b19810fb37febed'
BIN_HASH = 'b1fc17f292963e32a2294bb0b834bcebfb042c00361638b89c447a48a02e3e71'


def cases():
    # Exhaust the four backend drive-mode flag bits, not a result-selected subset.
    result = [{'name': 'drive_%03x' % mode, 'flags': 0x60000 | mode,
               'group': 'backend_drive_encoding'}
              for mode in sorted((a << 1) | (b << 2) | (c << 8) | (d << 9)
                                 for a in range(2) for b in range(2)
                                 for c in range(2) for d in range(2))]
    result.extend({'name': name, 'flags': flags, 'group': 'direction_pull_initial_level'}
                  for name, flags in [('input', 0x10000), ('input_pull_up', 0x10010),
                                      ('input_pull_down', 0x10020), ('input_output', 0x30000),
                                      ('output_high', 0xa0000), ('output_keep', 0x20000),
                                      ('disconnected', 0), ('output_pull_up', 0x60010),
                                      ('output_pull_down', 0x60020)])
    return result


def save_json(path, data):
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(json.dumps(data, indent=2, sort_keys=True) + '\n')
    temporary.replace(path)


def write_csv(path, rows):
    if rows:
        with path.open('w', newline='') as handle:
            writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
            writer.writeheader()
            writer.writerows(rows)


def signed(value):
    return value - 2**32 if value >= 2**31 else value


def debugger(commands, log):
    result = subprocess.run(
        ['JLinkExe', '-USB', str(SERIAL), '-device', 'NRF5340_XXAA_APP', '-if', 'SWD',
         '-speed', '4000', '-autoconnect', '1', '-nogui', '1'],
        input='\n'.join(commands + ['q']) + '\n', stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT, universal_newlines=True, timeout=120)
    log.write_text(result.stdout)
    if result.returncode or any(word in result.stdout for word in
                                ['Cannot connect', 'Failed', 'ERROR', 'Error while', 'does not match']):
        raise RuntimeError('Debugger command failed; see ' + str(log))
    return result.stdout


def wait_halted(probe, seconds):
    deadline = time.monotonic() + seconds
    while not probe.halted():
        if time.monotonic() >= deadline:
            raise TimeoutError('Target did not halt within %.1f seconds' % seconds)
        time.sleep(0.005)


def pin_state(probe):
    return {'pin': 28, 'pin_cnf': probe.memory_read32(0x50842770, 1)[0],
            'out_bit': int(bool(probe.memory_read32(0x50842504, 1)[0] & (1 << 28))),
            'dir_bit': int(bool(probe.memory_read32(0x50842514, 1)[0] & (1 << 28)))}


def native_capture(directory, flags, preparation='reset'):
    record = {'complete': False, 'input_flags': flags, 'serial': SERIAL,
              'method': 'JLinkARM_Step target trace, not ETM or native-speed timing',
              'elf_sha256': sha256(PROJECT / 'zephyr.elf')}
    trace = directory / 'native_steps.jsonl'
    probe = pylink.JLink()
    begin = time.monotonic()
    try:
        probe.open(serial_no=SERIAL)
        probe.set_tif(pylink.enums.JLinkInterfaces.SWD)
        probe.connect('NRF5340_XXAA_APP', speed=4000)
        probe.reset(halt=True)
        probe.breakpoint_clear_all()
        expected = (PROJECT / 'zephyr.bin').read_bytes()
        if bytes(probe.memory_read8(0, len(expected))) != expected:
            raise RuntimeError('Native target firmware mismatch')
        record['binary_sha256'] = sha256(PROJECT / 'zephyr.bin')
        probe.hardware_breakpoint_set(0x728, thumb=True)
        probe.restart()
        wait_halted(probe, 40)
        registers = {probe.register_name(index).split(' ')[0]: index
                     for index in probe.register_list()}
        pc_reg, r0_reg, r1_reg, r2_reg = [registers[name] for name in ('R15', 'R0', 'R1', 'R2')]
        xpsr_reg = registers['XPSR']
        pc = probe.register_read(pc_reg) & ~1
        if pc != 0x728:
            raise RuntimeError('Unexpected native entry %#x' % pc)
        probe.breakpoint_clear_all()
        if preparation != 'reset':
            from concolic.gpio_revision import prepare_gpio
            record['preparation'] = prepare_gpio(probe, preparation)
        record['before'] = pin_state(probe)
        record['software_before'] = software_state(probe)
        record['resources_before'] = resource_state(probe)
        deadline = time.monotonic() + 90
        steps = 0
        with trace.open('w') as handle:
            while pc not in (0x742, 0x766):
                if steps >= 5000 or time.monotonic() >= deadline:
                    raise TimeoutError('Native transaction exceeded its capture budget')
                if pc == 0x73c:
                    if probe.register_read(r1_reg) != 28:
                        raise RuntimeError('Refusing a non-P0.28 GPIO target')
                    record['argument_before_mutation'] = probe.register_read(r2_reg)
                    probe.register_write(r2_reg, flags)
                    record['argument_after_mutation'] = probe.register_read(r2_reg)
                status_before = probe.register_read(xpsr_reg)
                probe.step()
                wait_halted(probe, 1)
                dest = probe.register_read(pc_reg) & ~1
                status_after = probe.register_read(xpsr_reg)
                handle.write(json.dumps({'source': pc, 'destination': dest,
                                         'exception_before': status_before & 0x1ff,
                                         'exception_after': status_after & 0x1ff}) + '\n')
                pc = dest
                steps += 1
        record.update({'complete': True, 'terminal_pc': pc, 'steps': steps,
                       'return_value': signed(probe.register_read(r0_reg)),
                       'after': pin_state(probe), 'trace_sha256': sha256(trace),
                       'software_after': software_state(probe), 'resources_after': resource_state(probe)})
    except Exception as error:
        record['error'] = str(error)
    finally:
        try:
            if probe.connected():
                probe.halt()
                probe.breakpoint_clear_all()
        finally:
            probe.close()
            record['instrumented_host_elapsed_s'] = time.monotonic() - begin
            save_json(directory / 'native.json', record)
    return record


def software_state(probe):
    return {'gpiote_control_block': bytes(probe.memory_read8(0x2000001c, 132)).hex(),
            'gpio_p0_data': bytes(probe.memory_read8(0x20000394, 12)).hex()}


def resource_state(probe):
    return {'gpiote_config': probe.memory_read32(0x5000d510, 8),
            'gpiote_inten': probe.memory_read32(0x5000d300, 1)[0]}


def recorder_capture(directory, flags, preparation='reset'):
    env = dict(os.environ, TRUSTDRIVE_EDGE_TRACE='1', TRUSTDRIVE_OUT_DIR=str(directory),
               TRUSTDRIVE_QEMU_WAIT_S='60', LAELAPS_PLACEMENT_MODE='trustdrive',
               TRUSTDRIVE_POLICY_PY=str(PROJECT / 'placement_policy.py'),
               TRUSTDRIVE_GPIO_CONFIG_ONLY='1', TRUSTDRIVE_GPIO_CONFIG_FLAGS=hex(flags),
               TRUSTDRIVE_GPIO_PREPARE=preparation,
               LAELAPS_JLINK_SERIAL=str(SERIAL))
    begin = time.monotonic()
    # Avatar recreates its output directory; keep the parent capture log outside it.
    with (directory.parent / 'recorder_console.log').open('w') as console:
        child = subprocess.Popen([sys.executable, './driver.py'], cwd=str(PROJECT), env=env,
                                 stdout=console, stderr=subprocess.STDOUT, start_new_session=True)
        try:
            code = child.wait(timeout=160)
        except (subprocess.TimeoutExpired, KeyboardInterrupt):
            os.killpg(child.pid, signal.SIGTERM)
            try:
                child.wait(timeout=5)
            except subprocess.TimeoutExpired:
                os.killpg(child.pid, signal.SIGKILL)
                child.wait()
            raise
    return {'exit_code': code, 'instrumented_host_elapsed_s': time.monotonic() - begin}


def native_sequence(lines, allowed):
    result = []
    for row in lines:
        edge = (row['source'], row['destination'])
        if not row['exception_before'] and not row['exception_after'] and edge in allowed:
            result.append(edge)
    return result


def qemu_sequence(stream, entry, exits, allowed, terminal):
    active, previous, result = False, None, []
    for cpu, pc in list(stream) + [(0, terminal)]:
        if pc == entry and not active:
            active = True
        if active and previous is not None and pc is not None:
            prior_cpu, prior_pc = previous
            if cpu == prior_cpu and (prior_pc, pc) in allowed:
                result.append((prior_pc, pc))
        if active and pc in exits:
            active = False
        previous = (cpu, pc) if active and pc is not None else None
    return result


def summarize(directory):
    plan = json.loads((directory / 'plan.json').read_text())
    results = json.loads((directory / 'results.json').read_text())
    if plan['elf_sha256'] != sha256(PROJECT / 'zephyr.elf') or plan['scope_sha256'] != sha256(SCOPE):
        raise ValueError('Campaign ELF/scope no longer matches')
    if sha256(PROJECT / 'zephyr.bin') != BIN_HASH:
        raise ValueError('Campaign binary no longer matches the fixed ELF')
    firmware = Firmware(PROJECT / 'zephyr.elf')
    spec = json.loads(SCOPE.read_text())['transactions'][0]
    _, allowed, _ = make_scope(firmware, spec)
    union, physical_union, agreed_union, rows = set(), set(), set(), []
    agreement_fields = ['same_initial_pin_state', 'same_final_pin_state', 'same_return', 'same_branch_sequence']
    if plan.get('schema', 1) >= 2:
        agreement_fields += ['same_initial_driver_state', 'same_final_driver_state',
                             'same_initial_resources', 'same_final_resources']
    for case in results['cases']:
        location = directory / case['name']
        native = json.loads((location / 'native.json').read_text())
        row = {'case': case['name'], 'flags': hex(case['flags']), 'status': 'incomplete',
               'native_return': native.get('return_value'), 'recorder_return': None,
               'recorded_edges': None, 'target_observed_edges': None,
               'same_initial_pin_state': False, 'same_final_pin_state': False,
               'same_return': False, 'same_branch_sequence': False,
               'same_initial_driver_state': None, 'same_final_driver_state': None,
               'same_initial_resources': None, 'same_final_resources': None}
        if native.get('complete') and case.get('recorder', {}).get('exit_code') == 0:
            if (native.get('input_flags') != case['flags']
                    or native.get('elf_sha256') != plan['elf_sha256']
                    or native.get('binary_sha256') != sha256(PROJECT / 'zephyr.bin')
                    or native['trace_sha256'] != sha256(location / 'native_steps.jsonl')):
                raise ValueError('Native trace identity mismatch')
            capture = report(PROJECT / 'zephyr.elf', SCOPE, location / 'recorder')
            save_json(location / 'coverage.json', capture)
            manifest = json.loads((location / 'recorder/capture_manifest.json').read_text())
            if manifest.get('configuration_flags') != case['flags']:
                raise ValueError('Recorder input does not match native input')
            ns = native_sequence([json.loads(line) for line in (location / 'native_steps.jsonl').read_text().splitlines()], allowed)
            with (location / 'recorder/qemu_err.txt').open() as handle:
                qs = qemu_sequence(execution_stream(handle), number(spec['entry']),
                                   {number(v) for v in spec['exits']}, allowed, number(manifest['terminal_pc']))
            n_edges, q_edges = set(ns), set(qs)
            physical_union.update(n_edges)
            union.update(q_edges)
            return_value = signed(manifest['boundaries'][-1]['r0'])
            row.update({'status': 'compared', 'recorder_return': return_value,
                        'recorded_edges': len(q_edges), 'target_observed_edges': len(n_edges),
                        'same_initial_pin_state': native['before'] == manifest['gpio_before'],
                        'same_final_pin_state': native['after'] == manifest['gpio_after'],
                        'same_return': native['return_value'] == return_value,
                        'same_branch_sequence': ns == qs})
            if plan.get('schema', 1) >= 2:
                row.update({
                    'same_initial_driver_state': native['software_before'] == manifest['gpio_software_before'],
                    'same_final_driver_state': native['software_after'] == manifest['gpio_software_after'],
                    'same_initial_resources': native['resources_before'] == manifest['gpio_resources_before'],
                    'same_final_resources': native['resources_after'] == manifest['gpio_resources_after']})
                if sha256(location / 'recorder/entry_ram.bin') != manifest['entry_ram_sha256']:
                    raise ValueError('Entry RAM snapshot identity mismatch')
            if all(row[key] for key in agreement_fields):
                agreed_union.update(q_edges & n_edges)
            save_json(location / 'comparison.json', {
                'row': row, 'target_sequence': ns, 'recorder_sequence': qs,
                'target_only_edges': sorted(n_edges - q_edges),
                'recorder_only_edges': sorted(q_edges - n_edges)})
        rows.append(row)
    edge_rows = []
    for source, dest in sorted(allowed):
        owner = firmware.owner(source)
        insn = firmware.instructions[source]
        edge_rows.append({'source': hex(source), 'destination': hex(dest),
                          'function': '/'.join(firmware.functions[owner]['names']) if owner is not None else '',
                          'instruction': insn.mnemonic + ' ' + insn.op_str,
                          'recorder_observed': (source, dest) in union,
                          'target_observed': (source, dest) in physical_union,
                          'paired_agreement_observed': (source, dest) in agreed_union,
                          'exclusion': 'none'})
    summary = {'planned_cases': len(plan['cases']), 'attempted_cases': len(rows),
               'fully_agreeing_cases': sum(row['status'] == 'compared' and all(row[key] for key in agreement_fields)
                                          for row in rows),
               'agreement_fields': agreement_fields,
               'static_edges': len(allowed), 'recorder_union_edges': len(union),
               'target_union_edges': len(physical_union), 'paired_agreement_union_edges': len(agreed_union),
               'recorder_coverage_pct': 100 * len(union) / len(allowed),
               'unobserved_edges': len(allowed - union), 'denominator_changed': False,
               'symbolic_exploration_gain': None, 'generated_driver_deployment': 'not_tested',
               'original_flash_restored': results['restored'],
               'warning': 'New callback inputs and debug-stepped target confirmation, not symbolic gains or native timing.',
               'rows': rows}
    write_csv(directory / 'comparison.csv', rows)
    write_csv(directory / 'branch_inventory.csv', edge_rows)
    save_json(directory / 'summary.json', summary)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cases', nargs='+', choices=[c['name'] for c in cases()])
    parser.add_argument('--preparation', choices=['reset', 'irq_disabled', 'output_high',
                                                'task_output', 'input_handler', 'input_handler_shared'], default='reset')
    parser.add_argument('--repeat', type=int, default=1)
    parser.add_argument('--summarize', type=Path)
    args = parser.parse_args()
    if args.summarize:
        print(json.dumps(summarize(args.summarize), indent=2))
        return 0
    if sha256(PROJECT / 'zephyr.elf') != ELF_HASH:
        parser.error('GPIO ELF changed; revalidate addresses and input contract first')
    if sha256(PROJECT / 'zephyr.bin') != BIN_HASH:
        parser.error('GPIO binary changed; revalidate its correspondence to the fixed ELF first')
    if args.repeat < 1:
        parser.error('--repeat must be positive')
    selected = [case for case in cases() if not args.cases or case['name'] in args.cases]
    if args.preparation in ('task_output', 'input_handler', 'input_handler_shared') and any(
            case['name'] not in ('drive_004', 'input', 'disconnected') for case in selected):
        parser.error('Extended history oracle currently covers only drive_004, input, disconnected; specify --cases')
    if args.repeat > 1:
        selected = [dict(case, name='%s-r%02d' % (case['name'], repeat + 1), repeat=repeat + 1)
                    for case in selected for repeat in range(args.repeat)]
    directory = ROOT / 'revision_artifacts/gpio_campaign' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    directory.mkdir(parents=True, exist_ok=False)
    plan = {'schema': 2, 'created_utc': time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
            'elf_sha256': ELF_HASH, 'binary_sha256': BIN_HASH, 'scope_sha256': sha256(SCOPE),
            'runner_sha256': sha256(Path(__file__)), 'cases': selected, 'serial': SERIAL,
            'preparation': args.preparation, 'repeat_per_input': args.repeat,
            'input_contract': 'P0.28 callback flags injected at 0x73c, after public API inline checks; each case reset-seeded.',
            'oracle': 'Compare target step trace, return value, PIN_CNF, OUT bit and DIR bit against the recorder.',
            'bounds': {'native_steps': 5000, 'native_step_seconds': 90, 'recorder_seconds': 160},
            'scope_changes': 'none; original 130-edge denominator retained',
            'iteration_selection': 'Fixed input matrix with %d reset-seeded repetitions; not a performance benchmark.' % args.repeat}
    save_json(directory / 'plan.json', plan)
    shutil.copy2(SCOPE, directory / 'scope.json')
    source_dir = directory / 'sources'
    source_dir.mkdir()
    source_files = [Path(__file__), PROJECT / 'driver.py', PROJECT / 'placement_policy.py',
                    ROOT / 'tools/trustdrive_edge_coverage.py',
                    ROOT / 'concolic/concolic/gpio_revision.py',
                    ROOT / 'concolic/concolic/gpio_extended_preparation.py',
                    ROOT / 'concolic/concolic/capture_evidence.py',
                    ROOT / 'concolic/concolic/peripheral.py',
                    ROOT / 'concolic/concolic/placement.py',
                    ROOT / 'qemu-3.0.0/hw/arm/flex.c',
                    ROOT / 'avatar2/avatar2/targets/qemu_target.py']
    for path in source_files:
        shutil.copy2(path, source_dir / path.name)
    plan['source_archive_sha256'] = {path.name: sha256(source_dir / path.name) for path in source_files}
    save_json(directory / 'plan.json', plan)
    state = {'restored': False, 'cases': []}
    backup = directory / 'original_flash.bin'
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        backup_text = debugger(['h', 'savebin %s 0x0 0x100000' % backup], directory / 'backup.log')
        if not backup.is_file() or backup.stat().st_size != 0x100000:
            raise RuntimeError('Fresh full application flash backup failed')
        state['original_flash_sha256'] = sha256(backup)
        save_json(directory / 'results.json', state)
        try:
            debugger(['h', 'loadbin %s 0x0' % (PROJECT / 'zephyr.bin'),
                      'verifybin %s 0x0' % (PROJECT / 'zephyr.bin')], directory / 'flash.log')
            for case in selected:
                location = directory / case['name']
                location.mkdir()
                native = native_capture(location, case['flags'], args.preparation)
                record = dict(case, native_complete=native['complete'])
                state['cases'].append(record)
                save_json(directory / 'results.json', state)
                if native['complete']:
                    (location / 'recorder').mkdir()
                    try:
                        record['recorder'] = recorder_capture(location / 'recorder', case['flags'], args.preparation)
                    except Exception as error:
                        record['recorder'] = {'exit_code': -1, 'error': str(error)}
                save_json(directory / 'results.json', state)
                print(json.dumps(record), flush=True)
        finally:
            restored = debugger(['h', 'loadbin %s 0x0' % backup, 'verifybin %s 0x0' % backup,
                                 'r', 'g'], directory / 'restore.log')
            state['restored'] = 'Verify successful.' in restored
            save_json(directory / 'results.json', state)
            if not state['restored']:
                raise RuntimeError('Original flash restoration not verified')
    summary = summarize(directory)
    print('Evidence: ' + str(directory), flush=True)
    print(json.dumps({key: value for key, value in summary.items() if key != 'rows'}, indent=2), flush=True)
    return 0 if summary['fully_agreeing_cases'] == len(selected) else 1


if __name__ == '__main__':
    sys.exit(main())
