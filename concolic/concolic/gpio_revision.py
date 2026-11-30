"""Revision-only GPIO state preparation using existing target driver functions.

Call only after verifying the campaign's GPIO firmware. No synthetic register
status or driver bookkeeping is injected: the target executes its own APIs.
"""
import time

DEVICE = 0x4fa0
CONFIGURE = 0x1b04
INTERRUPT_CONFIGURE = 0x1970
CHANNEL_GET = 0x2d24
SCRATCH = 0x2007fff0


def wait_halted(probe, seconds=5):
    deadline = time.monotonic() + seconds
    while not probe.halted():
        if time.monotonic() >= deadline:
            raise TimeoutError('GPIO preparation function did not return')
        time.sleep(0.002)


def invoke(probe, address, arguments):
    registers = {probe.register_name(index).split(' ')[0]: index
                 for index in probe.register_list()}
    names = ['R%d' % index for index in range(16)] + ['XPSR']
    saved = {name: probe.register_read(registers[name]) for name in names}
    boundary = saved['R15'] & ~1
    if boundary not in (0x724, 0x728):
        raise ValueError('GPIO preparation requires the transaction entry boundary')
    if saved['XPSR'] & 0x1ff:
        raise ValueError('GPIO preparation cannot run in exception context')
    record = {'function': hex(address), 'arguments': list(arguments), 'complete': False}
    try:
        probe.breakpoint_clear_all()
        probe.hardware_breakpoint_set(boundary, thumb=True)
        for index, value in enumerate(arguments):
            probe.register_write(registers['R%d' % index], value)
        probe.register_write(registers['R14'], boundary | 1)
        probe.register_write(registers['R15'], address)
        probe.restart()
        wait_halted(probe)
        if probe.register_read(registers['R15']) & ~1 != boundary:
            raise RuntimeError('GPIO preparation stopped outside its return boundary')
        if probe.register_read(registers['R13']) != saved['R13']:
            raise RuntimeError('GPIO preparation did not restore the caller stack')
        record.update({'complete': True, 'return_value': probe.register_read(registers['R0'])})
    finally:
        probe.halt()
        probe.breakpoint_clear_all()
        # Preserve the prepared peripheral/RAM state, but restore the caller ABI.
        for name in names:
            probe.register_write(registers[name], saved[name])
    return record


def prepare_gpio_channel(probe):
    api = probe.memory_read32(DEVICE + 8, 1)[0]
    if probe.memory_read32(0x76c, 1)[0] != DEVICE or probe.memory_read32(api, 1)[0] & ~1 != CONFIGURE:
        raise ValueError('GPIO preparation firmware ABI mismatch')
    sequence = [(CONFIGURE, [DEVICE, 28, 0x10010]),
                (INTERRUPT_CONFIGURE, [DEVICE, 28, 0x1400000, 0x4000000]),
                (INTERRUPT_CONFIGURE, [DEVICE, 28, 0x200000, 0])]
    result = {'recipe': 'input_pull_up; rising_edge_interrupt; disable_trigger_keep_channel',
              'calls': [], 'verified': False}
    for address, arguments in sequence:
        call = invoke(probe, address, arguments)
        result['calls'].append(call)
        if call['return_value'] != 0:
            raise RuntimeError('GPIO preparation driver call failed: ' + str(call))
    previous = probe.memory_read8(SCRATCH, 4)
    try:
        cfg = probe.memory_read32(DEVICE + 4, 1)[0]
        call = invoke(probe, CHANNEL_GET, [cfg + 16, 28, SCRATCH])
        result['calls'].append(call)
        channel = probe.memory_read8(SCRATCH, 1)[0]
    finally:
        probe.memory_write8(SCRATCH, previous)
    result['channel_get_return'] = call['return_value']
    result['channel'] = channel
    result['gpiote_config'] = probe.memory_read32(0x5000d510, 8)
    result['gpiote_inten'] = probe.memory_read32(0x5000d300, 1)[0]
    if call['return_value'] != 0x0bad0000 or channel >= 8:
        raise RuntimeError('GPIO preparation did not allocate a channel')
    if result['gpiote_inten'] & (1 << channel):
        raise RuntimeError('Prepared channel interrupt remains enabled')
    result['verified'] = True
    return result


def prepare_gpio(probe, preparation):
    if preparation == 'irq_disabled':
        return prepare_gpio_channel(probe)
    if preparation in ('task_output', 'input_handler', 'input_handler_shared'):
        from .gpio_extended_preparation import prepare_extended
        return prepare_extended(probe, preparation)
    if preparation != 'output_high':
        raise ValueError('Unknown GPIO preparation recipe')
    api = probe.memory_read32(DEVICE + 8, 1)[0]
    if probe.memory_read32(0x76c, 1)[0] != DEVICE or probe.memory_read32(api, 1)[0] & ~1 != CONFIGURE:
        raise ValueError('GPIO preparation firmware ABI mismatch')
    call = invoke(probe, CONFIGURE, [DEVICE, 28, 0xa0000])
    result = {'recipe': 'configure_output_high', 'calls': [call], 'verified': False}
    result['pin_cnf'] = probe.memory_read32(0x50842770, 1)[0]
    result['out_bit'] = int(bool(probe.memory_read32(0x50842504, 1)[0] & (1 << 28)))
    result['dir_bit'] = int(bool(probe.memory_read32(0x50842514, 1)[0] & (1 << 28)))
    if call['return_value'] != 0 or (result['pin_cnf'], result['out_bit'], result['dir_bit']) != (3, 1, 1):
        raise RuntimeError('GPIO output-high preparation did not establish its postcondition')
    result['verified'] = True
    return result
