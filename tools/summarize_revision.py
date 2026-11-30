#!/usr/bin/env python3
"""Recompute revision tables from raw captures; never fill missing experiments."""
import argparse
import csv
import json
import math
from pathlib import Path
import re
import statistics
import struct
import sys

try:
    from scipy.stats import t
except ImportError:
    sys.path.insert(0, '/tmp/trustdrive-deps')
    from scipy.stats import t
from trustdrive_edge_coverage import report, sha256

ROOT = Path(__file__).resolve().parents[1]


def describe(values, confidence_interval=True):
    values = list(values)
    if not values:
        return {'n': 0, 'mean': None, 'sample_sd': None, 'mean_ci95': None}
    mean = statistics.mean(values)
    sd = statistics.stdev(values) if len(values) > 1 else None
    half = (float(t.ppf(0.975, len(values) - 1)) * sd / math.sqrt(len(values))
            if sd is not None and confidence_interval else None)
    return {'n': len(values), 'mean': mean, 'sample_sd': sd,
            'sample_variance': sd * sd if sd is not None else None,
            'min': min(values), 'max': max(values), 'median': statistics.median(values),
            'mean_ci95': [mean - half, mean + half] if half is not None else None}


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def write_csv(path, rows):
    if not rows:
        return
    with path.open('w', newline='') as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def gpio_summary(directory, output):
    runs = json.loads((directory / 'results.json').read_text())
    all_rows, sets, timings = [], {}, {}
    for run in runs:
        if run['exit_code'] != 0:
            continue
        run_dir = Path(run['directory'])
        result = report(ROOT / 'proj/nrf5340dk/gpio_led_blinky_trustdrive/zephyr.elf',
                        ROOT / 'revision_artifacts/gpio_led_scope.json', run_dir)
        write_json(run_dir / 'coverage.json', result)
        write_csv(run_dir / 'coverage.csv', result['rows'])
        timings.setdefault(run['case'], []).append(run['host_elapsed_s'])
        for row, detail in zip(result['rows'], result['details']):
            row.update({'case': run['case'], 'repeat': run['repeat']})
            all_rows.append(row)
            current = sets.setdefault(row['transaction'], {
                'observed': set(), 'allowed': set(), 'runs': [], 'cases': {}})
            observed = {tuple(edge) for edge in detail['observed_edges']}
            allowed = observed | {tuple(edge) for edge in detail['unobserved_edges']}
            if current['runs'] and current['allowed'] != allowed:
                raise ValueError('Different static denominators cannot be pooled')
            current['observed'].update(observed)
            current['allowed'] = allowed
            current['runs'].append(row)
            current['cases'].setdefault(run['case'], set()).update(observed)
    combined = []
    for name, group in sorted(sets.items()):
        denominator = len(group['allowed'])
        rows = group['runs']
        combined.append({
            'transaction': name, 'static_conditional_edges': denominator,
            'union_executed_edges': len(group['observed']),
            'union_unobserved_edges': len(group['allowed'] - group['observed']),
            'coverage_pct': 100 * len(group['observed']) / denominator if denominator else None,
            'normal_edges': len(group['cases'].get('normal', set())),
            'invalid_input_edges': len(group['cases'].get('unsupported_flags', set())),
            'completed_executions': sum(row['completed_executions'] for row in rows),
            'not_reached_captures': sum(row['execution_status'] == 'not_reached' for row in rows),
            'incomplete_captures': sum(row['capture_incomplete'] for row in rows),
            'predicate_checks': sum(row['predicate_checks'] for row in rows),
            'predicate_failures': sum(row['predicate_failures'] for row in rows),
            'predicate_io_errors': sum(row['predicate_io_errors'] for row in rows),
            'hardware_fallback_reads': sum(row['fallback_reads_succeeded'] for row in rows),
            'symbolic_edges': None, 'hardware_validated_branch_edges': None,
            'it_blocks_excluded': rows[0]['it_blocks_not_in_edge_metric'],
            'unresolved_indirect_sites': rows[0]['unresolved_indirect_sites'],
            'synthesis': 'not_tested', 'deployment': 'not_tested'})
    write_csv(output / 'gpio_coverage_per_capture.csv', all_rows)
    write_csv(output / 'gpio_coverage_union.csv', combined)
    return {'runs': runs, 'coverage': combined,
            'instrumented_host_recorder_seconds': {case: describe(values) for case, values in timings.items()},
            'warning': 'Host times include debug/snapshot/single-step instrumentation, not deployed latency.',
            'raw_results_sha256': sha256(directory / 'results.json')}


CALL_FIELDS = ['command', 'iteration', 'psa_status', 'result', 'polls', 'error_source',
               'tx_amount', 'rx_amount', 'stop_ack', 'quarantined', 'byte0',
               'accepted_requests', 'mmio_writes', 'elapsed_ticks']


def parse_probe(text):
    lines = text.replace('\r', '').splitlines()
    begins = [line for line in lines if line.startswith('TD_BEGIN,')]
    if len(begins) != 1:
        raise ValueError('Exactly one test boot is required in each UART capture')
    frequency = int(re.search(r'clock_hz=(\d+)', begins[0]).group(1))
    calls, malformed = [], []
    for line in lines:
        if line.startswith('TD_CALL,'):
            values = list(map(int, next(csv.reader([line]))[1:]))
            if len(values) != len(CALL_FIELDS):
                raise ValueError('Truncated TD_CALL record')
            row = dict(zip(CALL_FIELDS, values))
            row['elapsed_us'] = 1e6 * row['elapsed_ticks'] / frequency
            calls.append(row)
        elif line.startswith('TD_BAD,'):
            values = list(map(int, next(csv.reader([line]))[1:]))
            if len(values) != 4:
                raise ValueError('Truncated TD_BAD record')
            malformed.append(dict(zip(['kind', 'psa_status', 'output_unchanged', 'passed'],
                                       values)))
    return {'clock_hz': frequency, 'timer_quantum_us': 1e6 / frequency,
            'calls': calls, 'malformed': malformed,
            'end': [line for line in lines if line.startswith('TD_END,')],
            'ns_mmio_probe_started': any(line.startswith('TD_NS_MMIO_PROBE_BEGIN,') for line in lines),
            'ns_mmio_unexpected_read': any(line.startswith('TD_NS_MMIO_PROBE_UNEXPECTED_READ,') for line in lines)}


def fault_evidence(text, address):
    memory = {}
    for line in text.splitlines():
        match = re.match(r'^([0-9A-Fa-f]{8}) = ((?:[0-9A-Fa-f]{8} ?)+)\s*$', line)
        if match:
            start = int(match.group(1), 16)
            for index, value in enumerate(match.group(2).split()):
                memory[start + 4 * index] = int(value, 16)
    words = [memory.get(address + 4 * i) for i in range(31)]
    if any(word is None for word in words):
        return {'verified_ns_mmio_denial': False, 'reason': 'missing exception frame'}
    result = {'exception_number': words[0], 'exception_return': words[1],
              'fault_pc': words[11], 'cfsr': words[22], 'bfar': words[24],
              'bfar_valid': words[25], 'spu_peripheral_access_error': memory.get(0x50003108),
              'serial1_permission': memory.get(0x50003824),
              'gpio1_secure_pin_mask': memory.get(0x500034c8)}
    result['verified_ns_mmio_denial'] = bool(
        words[0] == 5 and not words[1] & 0x40 and 0x50000 <= words[11] < 0x80000
        and words[22] & 0x8200 == 0x8200 and words[24] == 0x40009500
        and words[25] and memory.get(0x50003108) == 1)
    return result


def confirmed_mmio_denial(run):
    # UART markers are supplementary: the precise fault frame is the oracle.
    return bool(run.get('fault', {}).get('verified_ns_mmio_denial', False)
                and not run.get('ns_mmio_unexpected_read', False))


def parse_memory(data):
    if len(data) != 6260:
        raise ValueError('Truncated RAM evidence buffer')
    words = struct.unpack('<1565I', data)
    magic, version, frequency, count, bad_count, failures, complete = words[:7]
    if (magic, version, frequency, count, bad_count, complete) != (0x54445256, 1, 1000000, 109, 8, 0x434f4d50):
        raise ValueError('Incomplete or incompatible RAM evidence header')
    def signed(value):
        return value - 2**32 if value >= 2**31 else value
    calls, malformed = [], []
    for i in range(count):
        row = dict(zip(CALL_FIELDS, words[7 + i * 14:7 + (i + 1) * 14]))
        row['psa_status'], row['result'] = signed(row['psa_status']), signed(row['result'])
        row['elapsed_us'] = 1e6 * row['elapsed_ticks'] / frequency
        calls.append(row)
    offset = 7 + 109 * 14
    for i in range(bad_count):
        kind, status, unchanged, passed = words[offset + i * 4:offset + (i + 1) * 4]
        malformed.append({'kind': kind, 'psa_status': signed(status), 'output_unchanged': unchanged, 'passed': passed})
    return {'clock_hz': frequency, 'timer_quantum_us': 1e6 / frequency, 'calls': calls,
            'malformed': malformed, 'end': ['TD_END,malformed_failures=%d' % failures],
            'measurement_transport': 'fixed-size J-Link RAM snapshot'}


def tfm_summary(directory, output):
    manifest = json.loads((directory / 'manifest.json').read_text())
    calls, malformed, runs = [], [], []
    for index, run in enumerate(manifest['runs'], 1):
        location = Path(run['directory'])
        texts = [path.read_text(errors='replace') for path in sorted(location.glob('ttyACM*.log'))]
        candidates = [text for text in texts if 'TD_BEGIN,' in text]
        if not run['suite_completed'] or len(candidates) != 1:
            runs.append({'boot': index, 'status': 'incomplete', 'directory': str(location)})
            continue
        memory = location / 'measurements.bin'
        if sha256(memory) != run['ram_sha256']:
            raise ValueError('RAM evidence hash mismatch')
        parsed = parse_memory(memory.read_bytes())
        parsed['ns_mmio_probe_started'] = 'TD_NS_MMIO_PROBE_BEGIN,address=0x40009500' in candidates[0]
        parsed['ns_mmio_unexpected_read'] = 'TD_NS_MMIO_PROBE_UNEXPECTED_READ' in candidates[0]
        if (len(parsed['calls']) != 109 or len(parsed['end']) != 1
                or sorted(row['kind'] for row in parsed['malformed']) != list(range(8))):
            raise ValueError('Incomplete test records in ' + str(location))
        parsed['fault'] = fault_evidence((location / 'jlink.log').read_text(), manifest['fault_info_address'])
        parsed['request_assertions_passed'] = parsed['end'] == ['TD_END,malformed_failures=0']
        parsed['boot'] = index
        nacks = [row for row in parsed['calls'] if row['command'] in (1, 2, 3)
                 and row['iteration'] < 30 and row['result'] == -5 and row['error_source'] == 2]
        timeout = [row for row in parsed['calls'] if row['command'] == 4]
        after = [row for row in parsed['calls'] if row['command'] == 1 and row['iteration'] == 31]
        ping = [row for row in parsed['calls'] if row['command'] == 0 and row['iteration'] == 99]
        parsed['outcomes'] = {
            'address_nacks': len(nacks),
            'nacks_with_stop_and_no_output': sum(row['stop_ack'] == 1 and row['quarantined'] == 0
                                                and row['byte0'] == 0 and row['psa_status'] == 0 for row in nacks),
            'successful_sensor_reads': sum(row['command'] in (1, 2, 3) and row['result'] == 0
                                           and row['psa_status'] == 0 for row in parsed['calls']),
            'forced_timeout_quarantined': len(timeout) == 1 and timeout[0]['result'] == -110
                                          and timeout[0]['quarantined'] == 1 and timeout[0]['stop_ack'] == 0,
            'post_quarantine_rejected_without_mmio': len(after) == len(timeout) == 1
                and after[0]['result'] == -16 and after[0]['quarantined'] == 1 and after[0]['polls'] == 0
                and after[0]['mmio_writes'] == timeout[0]['mmio_writes'],
            'psa_alive_after_timeout': len(ping) == 1 and ping[0]['psa_status'] == ping[0]['result'] == 0}
        for row in parsed['calls']:
            row['boot'] = index
            calls.append(row)
        for row in parsed['malformed']:
            row['boot'] = index
            malformed.append(row)
        runs.append({key: value for key, value in parsed.items() if key not in {'calls', 'malformed'}})
    metrics = {}
    for command in sorted({row['command'] for row in calls}):
        # Group by observed result: an error/timeout is not a successful sensor read.
        for result in sorted({row['result'] for row in calls if row['command'] == command}):
            selected = [row for row in calls if row['command'] == command and row['result'] == result]
            means = [statistics.mean(row['elapsed_us'] for row in selected if row['boot'] == boot)
                     for boot in sorted({row['boot'] for row in selected})]
            metrics['command_%d_result_%d' % (command, result)] = {
                'within_all_calls_us_descriptive': describe((row['elapsed_us'] for row in selected), False),
                'between_boot_means_us': describe(means),
                'polls_descriptive': describe((row['polls'] for row in selected), False),
                'psa_failures': sum(row['psa_status'] != 0 for row in selected)}
    write_csv(output / 'tfm_calls.csv', calls)
    write_csv(output / 'tfm_malformed.csv', malformed)
    return {'manifest': manifest, 'runs': runs, 'latency': metrics,
            'malformed_passed': sum(row['passed'] == 1 for row in malformed),
            'malformed_total': len(malformed),
            'verified_ns_mmio_denials': sum(confirmed_mmio_denial(run) for run in runs),
            'caution': 'New guarded polling test service, not original synthesized driver or IRQ ablation. '
                       'Use between-boot CI; serial calls within one boot are not independent boots. '
                       'NS MMIO denial requires fault-register evidence, not just missing output.'}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--gpio-suite', type=Path, required=True)
    parser.add_argument('--tfm-suite', type=Path)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    result = {'gpio': gpio_summary(args.gpio_suite, args.out)}
    if args.tfm_suite:
        result['tfm'] = tfm_summary(args.tfm_suite, args.out)
    write_json(args.out / 'summary.json', result)
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
