#!/usr/bin/env python3
"""Reviewed source/binary predicates for the E1 reporting supplement.

Classification is manual, post hoc, and bounded to driver/transport control.
It is not an automatic whole-program taint proof. Instruction addresses and
bytes are emitted for every classification; no new outcome is excluded.
"""
from pathlib import Path


def sensor(subject, function, filename, line, instruction, previous):
    # Reuse existing source semantics only after matching function, source line
    # and (where necessary) conditional opcode. Counts/PCs never transfer.
    candidates = [r for r in previous if r['subject'] == subject and
                  r['function'] == function and int(r['source_line']) == line and
                  Path(r['source_file']).name == filename]
    if candidates:
        if len({(r['hardware_dependent'], r['rationale']) for r in candidates}) > 1:
            candidates = [r for r in candidates if r['instruction'].split()[0] == instruction.mnemonic]
        labels = {(r['hardware_dependent'], r['rationale']) for r in candidates}
        assert len(labels) == 1, (subject, function, line, instruction.mnemonic, labels)
        return next(iter(labels))
    if filename in ('crt_memcpy.c', 'crt_memset.c', 'tfm_sp_log_raw.c'):
        return False, 'C-library/diagnostic formatting control outside the declared peripheral-control slice'
    if function == 'tfm_sensor_init':
        return False, 'PSA output-size argument'
    if function == 'replayer_i2c_write':
        rules = {366: (False, 'Requested TX buffer length'),
                 383: (True, 'TWIM EVENTS_STOPPED MMIO completion polling'),
                 388: (True, 'TWIM TXD.AMOUNT compared with requested length')}
        return rules[line]
    if function in ('mpu9x50_set_accel_fsr', 'mpu9x50_set_gyro_fsr', 'mpu9x50_set_sample_rate'):
        return False, 'Requested configuration or cached software configuration; no observed device value'
    if function == 'mma8x5x_init':
        return True, {62: 'WHO_AM_I register value dispatch',
                      84: 'Device reset bit read from CTRL_REG2'}[line]
    if function in ('mag3110_init', 'mpl3115a2_init', 'mag3110_set_user_offset'):
        if (function, line) in [('mag3110_init', 58), ('mpl3115a2_init', 63)]:
            return True, 'WHO_AM_I register payload compared with expected identity'
        return False, 'Adapter return status; compiled i2c_* wrapper always returns zero and discards transport status'
    if function in ('replayer_sleep_rtc', 'replayer_sleepms_rtc', 'replayer_sleepus_rtc'):
        return True, 'RTC compare-event MMIO completion polling'
    if function == 'replayer_ztimer_sleep':
        return False, 'Requested timer unit dispatch'
    if function == 'dht_init':
        if line == 230 and instruction.mnemonic in ('cbz', 'cbnz'):
            return True, 'Actual GPIO input during power-up readiness polling'
        if line == 251 and instruction.mnemonic == 'bne':
            return False, '_send_start_signal returns zero; response-error returns are commented out in this source'
        return False, 'Software retry/decrement budget; input GPIO predicate is classified separately'
    raise ValueError('Unreviewed sensor predicate: %s %s:%s %s' %
                     (function, filename, line, instruction.mnemonic))


def capture(line):
    if line in (8, 11, 12, 13, 14, 18):
        return False, 'API pointer/configuration/capacity validation'
    if line == 23:
        return False, 'Software sample-count budget'
    if line == 57:
        return False, 'ROI crop index bounds; protocol completeness checks classified separately'
    if line == 26:
        return True, 'Elapsed clock callback value compared with deadline'
    if line == 30:
        return True, 'Port-read callback completion/error status'
    if line == 36:
        return True, 'Observed PCLK transition and configured sampling polarity'
    if line in (38, 39, 41, 42, 45, 46, 51, 52, 55, 56):
        return True, 'Observed HREF/VSYNC/PCLK or protocol state/byte/row progress derived from those observations'
    raise ValueError('Unreviewed capture predicate at line %s' % line)
