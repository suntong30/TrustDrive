"""Pinned-image, test-only MPU6050 request preparation and output oracle."""
import struct
import time

ENTRY = 0x69b8
EXIT = 0x6a18
CALL = 0x69d4
IRQ = 0x40a8
MESSAGE = 0x2598
DATA = 0x20000440
DRIVER_RESULT = 0x200003c4
CASES = {'normal': 0x68, 'address_nack': 0x69, 'receive_nack': 0x68, 'short_rx': 0x68,
         'coalesced_nack': 0x69, 'held_busy': 0x68, 'irq_timeout': 0x68}
NATIVE_EDGE_TARGETS = {
    'normal': [0x69da, 0x2510],
    'address_nack': [0x417c, 0x23de],
    'receive_nack': [0x417c, 0x23de],
    'short_rx': [0x6ec6, 0x23e4],
    'coalesced_nack': [0x40c6, 0x417c],
    'held_busy': [0x3db0, 0x25e0, 0x24d8],
    'irq_timeout': [0x24e6],
}
REGISTERS = {
    'address': 0x50009588, 'error_event': 0x50009124,
    'errorsrc': 0x500094c4, 'stopped': 0x50009104,
    'suspended': 0x50009148, 'lasttx': 0x50009160,
    'lastrx': 0x5000915c, 'tx_amount': 0x5000954c,
    'rx_amount': 0x5000953c, 'rx_pointer': 0x50009534,
    'rx_maxcnt': 0x50009538, 'enable': 0x50009500,
    'txstarted': 0x50009150, 'shorts': 0x50009200,
}
FAULT_REGISTERS = {
    'timer2_compare_event': 0x50011140, 'timer2_compare_ticks': 0x50011540,
    'timer2_publish_compare': 0x500111c0, 'timer2_subscribe_start': 0x50011080,
    'twim_publish_rxstarted': 0x500091cc, 'twim_subscribe_stop': 0x50009094,
    'dppi_channels': 0x50017500,
    'twim_publish_error': 0x500091a4,
}


def prepare_fault(case, read_word, write_word):
    if case == 'irq_timeout':
        before = read_word(0xe000e100)
        write_word(0xe000e180, 1 << 9)
        after = read_word(0xe000e100)
        if after & (1 << 9) or not after & (1 << 21):
            raise ValueError('Cannot mask SERIAL1 while retaining the real RTC IRQ')
        return {'case': case, 'before_nvic_enable': before, 'after_nvic_enable': after,
                'method': 'Mask physical SERIAL1 IRQ9; preserve RTC IRQ21 and native timeout machinery.'}
    if case == 'coalesced_nack':
        before = {name: read_word(address) for name, address in FAULT_REGISTERS.items()}
        if before['dppi_channels'] & (1 << 14) or before['twim_publish_error'] or before['twim_subscribe_stop']:
            raise ValueError('ERROR-to-STOP fault endpoints are not idle')
        writes = [(0x500091a4, 0x8000000e), (0x50009094, 0x8000000e), (0x50017504, 1 << 14)]
        for address, value in writes:
            write_word(address, value)
        return {'case': case, 'before': before, 'writes': [[hex(a), v] for a, v in writes],
                'after': {name: read_word(address) for name, address in FAULT_REGISTERS.items()},
                'method': 'Real ERROR -> DPPI14 -> TWIM STOP before ISR consumption; no fabricated event.'}
    if case != 'short_rx':
        return {'case': case, 'hardware_setup': 'none'}
    before = {name: read_word(address) for name, address in FAULT_REGISTERS.items()}
    channels = (1 << 14) | (1 << 15)
    if before['dppi_channels'] & channels or any(before[name] for name in (
            'timer2_publish_compare', 'timer2_subscribe_start', 'twim_publish_rxstarted',
            'twim_subscribe_stop')) or read_word(0x50011300):
        raise ValueError('Fault timer/DPPI endpoints are not idle; refusing to change them')
    writes = [(0x50011004, 1), (0x5001100c, 1), (0x50011504, 0),
              (0x50011508, 3), (0x50011510, 4), (0x50011200, 0x100),
              (0x50011140, 0), (0x50011540, 300), (0x5000914c, 0),
              (0x500111c0, 0x8000000e), (0x50011080, 0x8000000f),
              (0x500091cc, 0x8000000f), (0x50009094, 0x8000000e),
              (0x50017504, channels)]
    for address, value in writes:
        write_word(address, value)
    return {'case': case, 'before': before, 'writes': [[hex(a), v] for a, v in writes],
            'after': {name: read_word(address) for name, address in FAULT_REGISTERS.items()},
            'method': 'Real RXSTARTED -> DPPI15 -> TIMER2 300us -> DPPI14 -> TWIM STOP; no fabricated RX count.'}


def prepare_held_busy(probe):
    registers = {probe.register_name(i).split(' ')[0]: i for i in probe.register_list()}
    names = ['R%d' % i for i in range(16)] + ['XPSR']
    saved = {name: probe.register_read(registers[name]) for name in names}
    if saved['R15'] & ~1 != ENTRY or saved['XPSR'] & 0x1ff:
        raise ValueError('Held-transfer preparation requires the pinned thread entry')
    if (probe.memory_read32(0x7c58, 1)[0] != 0x50009000 or
            probe.memory_read32(0x200003e8, 1)[0] != 0x23d9 or
            probe.memory_read8(0x2000040c, 1)[0] != 0):
        raise ValueError('Unexpected initialized NRFX instance or preexisting busy transfer')
    scratch = 0x2007ffc0
    previous = probe.memory_read8(scratch, 64)
    descriptor = struct.pack('<BBHIIII', 0, 0x68, 0, 1, 0, scratch + 32, 0)
    result = {'method': 'Original nrfx_twim_xfer(TX length=1, HOLD_XFER=8) before measured entry',
              'function': '0x3d58', 'arguments': [0x7c58, scratch, 8], 'verified': False,
              'direct_NRFX_client_preparation': True}
    try:
        probe.memory_write8(scratch, descriptor)
        probe.memory_write8(scratch + 32, [0x3b])
        probe.breakpoint_clear_all()
        probe.hardware_breakpoint_set(ENTRY, thumb=True)
        for i, value in enumerate(result['arguments']):
            probe.register_write(registers['R%d' % i], value)
        probe.register_write(registers['R14'], ENTRY | 1)
        probe.register_write(registers['R15'], 0x3d58)
        probe.restart()
        deadline = time.monotonic() + 3
        while not probe.halted():
            if time.monotonic() > deadline:
                raise TimeoutError('Original HOLD transfer API did not return')
            time.sleep(0.002)
        if probe.register_read(registers['R15']) & ~1 != ENTRY or probe.register_read(registers['R13']) != saved['R13']:
            raise RuntimeError('HOLD transfer preparation failed to restore caller stack/PC')
        result['return_value'] = probe.register_read(registers['R0'])
        result['busy'] = probe.memory_read8(0x2000040c, 1)[0]
        result['flags'] = probe.memory_read32(0x20000404, 1)[0]
        result['pending'] = pending_twim_irq(lambda addr: probe.memory_read32(addr, 1)[0])
        result['driver_result_before'] = probe.memory_read32(DRIVER_RESULT, 1)[0]
        result['verified'] = (result['return_value'] == 0x0bad0000 and result['busy'] == 1
                              and result['flags'] == 8 and not result['pending']['pending'])
        if not result['verified']:
            raise RuntimeError('Original API did not establish held-busy state')
    finally:
        probe.halt()
        probe.breakpoint_clear_all()
        for name in names:
            probe.register_write(registers[name], saved[name])
        probe.memory_write8(scratch, previous)
    result['scratch_restored'] = True
    return result


def driver_completion_matches(case, native_value, recorder_value, native_preparation=None, recorder_preparation=None):
    if case == 'held_busy':
        left, right = native_preparation or {}, recorder_preparation or {}
        return bool(left.get('verified') and right.get('verified') and
                    native_value == left.get('driver_result_before') and
                    recorder_value == right.get('driver_result_before') and native_value == recorder_value)
    expected = 0x0bad0000 if case in ('normal', 'irq_timeout') else 0x0bad0001 if case == 'short_rx' else 0x0bae0001
    return native_value == recorder_value == expected


def mutate_receive_address(read_register, read_word, write_word):
    flags = read_register('r1')
    if flags not in (0, 7):
        raise ValueError('Unexpected pinned transaction message flags')
    stack = read_register('sp')
    original = read_word(stack)
    if original != 0x68:
        raise ValueError('Unexpected message address')
    if flags & 1:
        write_word(stack, 0x69)
    return {'pc': hex(MESSAGE), 'flags': flags, 'original_address': original,
            'injected_address': 0x69 if flags & 1 else original,
            'receive_mutated': bool(flags & 1)}


def pending_twim_irq(read_word):
    enabled = read_word(0x50009300)
    events = {name: read_word(address) for name, address in (
        ('stopped', 0x50009104), ('error', 0x50009124), ('suspended', 0x50009148))}
    return {'enabled': enabled, 'events': events,
            'pending': any(events[name] and enabled & mask for name, mask in (
                ('stopped', 2), ('error', 0x200), ('suspended', 0x40000)))}


def signed(value):
    return value - 2**32 if value >= 2**31 else value


def output_values(data_hex):
    raw = bytes.fromhex(data_hex)
    if len(raw) != 20:
        raise ValueError('Expected the pinned 20-byte mpu6050_data structure')
    return [struct.unpack_from('<h', raw, offset)[0] for offset in (0, 2, 4, 8, 10, 12, 14)]


def output_oracle(case, before, after, result, payloads, hardware_events):
    expected = 0 if case == 'normal' else -5
    facts = {'expected_return': expected, 'return_matches': result == expected,
             'output_unchanged': before == after,
             'address_nack_observed': any(row.get('address') == 0x69
                                        and row.get('error_event') == 1
                                        and row.get('errorsrc', 0) & 2
                                        for row in hardware_events),
             'payload_matches_output': False}
    if case == 'normal':
        values = output_values(after)
        facts['payload_matches_output'] = any(len(bytes.fromhex(payload)) == 14
            and list(struct.unpack('>7h', bytes.fromhex(payload))) == values for payload in payloads)
        facts['passed'] = facts['return_matches'] and facts['payload_matches_output']
    elif case in ('address_nack', 'receive_nack', 'coalesced_nack'):
        facts['passed'] = (facts['return_matches'] and facts['output_unchanged']
                           and facts['address_nack_observed'])
        if case == 'receive_nack':
            facts['preceding_tx_completed'] = any(row.get('address') == 0x68
                and row.get('tx_amount') == 1 and row.get('suspended') == 1 for row in hardware_events)
            facts['passed'] = facts['passed'] and facts['preceding_tx_completed']
        if case == 'coalesced_nack':
            facts['error_stop_coalesced'] = any(row.get('address') == 0x69 and row.get('error_event') == 1
                and row.get('errorsrc', 0) & 2 and row.get('stopped') == 1 for row in hardware_events)
            facts['passed'] = facts['passed'] and facts['error_stop_coalesced']
    elif case == 'short_rx':
        facts['real_partial_rx_observed'] = any(row.get('address') == 0x68
            and row.get('rx_maxcnt') == 14 and 0 < row.get('rx_amount', 0) < 14
            and row.get('stopped') == 1 and row.get('errorsrc') == 0
            and row.get('timer2_compare_event') == 1 for row in hardware_events)
        facts['passed'] = (facts['return_matches'] and facts['output_unchanged']
                           and facts['real_partial_rx_observed'])
    elif case == 'held_busy':
        facts['no_transaction_irq'] = not hardware_events
        facts['passed'] = facts['return_matches'] and facts['output_unchanged'] and facts['no_transaction_irq']
    elif case == 'irq_timeout':
        facts['native_wait_timed_out'] = any(row.get('boundary_pc') == '0x24e6'
            and row.get('wait_return') == -11 and row.get('suspended') == 1
            and row.get('tx_amount') == 1 and row.get('errorsrc') == 0 for row in hardware_events)
        facts['passed'] = facts['return_matches'] and facts['output_unchanged'] and facts['native_wait_timed_out']
    else:
        raise ValueError('Unknown MPU6050 test case: ' + case)
    return facts


def apply_request(case, read_register, write_register, read_bytes, read_word):
    if case not in CASES:
        raise ValueError('Unsupported test case')
    address = read_register('r1')
    register_pointer = read_register('r2')
    size = read_word(read_register('sp'))
    register_byte = bytes(read_bytes(register_pointer, 1)).hex()
    if address != 0x68 or register_byte != '3b' or size != 14:
        raise ValueError('Unexpected native request; refusing fault injection')
    write_register('r1', CASES[case])
    return {'case': case, 'pc': hex(CALL), 'original_address': address,
            'injected_address': CASES[case], 'register_byte': register_byte,
            'read_length': size,
            'method': 'Change request address before real I2C; no status/data register fabrication.'}
