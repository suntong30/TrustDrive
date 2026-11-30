"""Decode pointer-probe RAM without treating an unfinished boot as a pass."""
import struct

SIZE = 348
NAMES = ('null_input', 'secure_input', 'wrapped_input', 'null_output',
         'secure_output', 'wrapped_output', 'secure_invec_array', 'secure_outvec_array')


def signed(value):
    return value - (1 << 32) if value & (1 << 31) else value


def decode(raw):
    if len(raw) != SIZE:
        raise ValueError('Unexpected pointer evidence size')
    header = struct.unpack('<7I', raw[:28])
    magic, version, count, failures, completed, active_case, phase = header
    if magic != 0x54445054 or version != 1 or count > 8 or phase > 4 or active_case > 7:
        raise ValueError('Invalid or uninitialized pointer evidence header')
    rows = []
    for index in range(count):
        row = struct.unpack_from('<10I', raw, 28 + 40 * index)
        kind, status, claimed, unchanged, before_writes, after_writes, before_calls, after_calls, pre, post = row
        passed = (kind == index and signed(status) == -129 and claimed == 1 and unchanged == 1
                  and before_writes == after_writes and after_calls == (before_calls + 1) & 0xffffffff
                  and pre == post == 0)
        rows.append(dict(case=NAMES[index], result=signed(status), passed=passed,
                         output_unchanged=unchanged == 1, before_mmio_writes=before_writes,
                         after_mmio_writes=after_writes, before_accepted=before_calls,
                         after_accepted=after_calls, before_ping_status=signed(pre),
                         after_ping_status=signed(post)))
    suite_complete = count == 8 and completed == 0x434f4d50 and phase == 4 and active_case == 7
    return dict(suite_completed=suite_complete, assertions_passed=(suite_complete and failures == 0
                and all(row['passed'] for row in rows)), active_case=NAMES[active_case], phase=phase,
                reported_failures=failures, rows=rows,
                scope='TF-M invalid-pointer rejection and bounded service liveness; not availability against DoS')
