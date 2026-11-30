"""Additional revision-only histories, executed by the pinned firmware's APIs.

Scratch writes construct API arguments only. Resource bookkeeping and register
status are never forged. These recipes include direct NRFX clients, not just
Zephyr's public GPIO API, and must be labeled accordingly in the evaluation.
"""
from contextlib import contextmanager
import struct

from .gpio_revision import CONFIGURE, DEVICE, invoke

SCRATCH = 0x2007ffc0
INSTANCE = 0x52ac
INPUT_CONFIGURE = 0x2a9c
OUTPUT_CONFIGURE = 0x2c14
CHANNEL_ALLOC = 0x2ddc
CHANNEL_GET = 0x2d24
HANDLER = 0x1ab9
RECIPES = ('task_output', 'input_handler', 'input_handler_shared')


@contextmanager
def arguments(probe):
    previous = probe.memory_read8(SCRATCH, 64)
    try:
        yield SCRATCH
    finally:
        probe.memory_write8(SCRATCH, previous)


def call_checked(probe, result, function, values, expected=0x0bad0000):
    call = invoke(probe, function, values)
    result['calls'].append(call)
    if call['return_value'] != expected:
        raise RuntimeError('GPIO history API failed: ' + str(call))


def pin_flags(probe, pin):
    return struct.unpack('<H', bytes(probe.memory_read8(0x2000002c + 2 * pin, 2)))[0]


def prepare_extended(probe, recipe):
    if recipe not in RECIPES:
        raise ValueError('Unknown extended GPIO recipe')
    if probe.memory_read32(DEVICE + 4, 1)[0] != 0x529c or probe.memory_read32(INSTANCE, 1)[0] != 0x5000d000:
        raise ValueError('Extended GPIO recipe requires the pinned device configuration')
    result = {'recipe': recipe, 'calls': [], 'verified': False,
              'client_scope': 'direct_NRFX_API_preparation_then_Zephyr_backend_transaction',
              'scratch_contents_restored': False, 'no_task_trigger_or_handler_invocation_requested': True}
    with arguments(probe) as scratch:
        if recipe == 'task_output':
            call_checked(probe, result, CONFIGURE, [DEVICE, 28, 0xa0000], expected=0)
            call_checked(probe, result, CHANNEL_ALLOC, [INSTANCE, scratch])
            channel = probe.memory_read8(scratch, 1)[0]
            if channel >= 8:
                raise RuntimeError('Task preparation returned an invalid channel')
            # This ELF uses byte-sized enum fields: channel, polarity, initial level.
            probe.memory_write8(scratch + 8, [channel, 3, 1])
            call_checked(probe, result, OUTPUT_CONFIGURE, [INSTANCE, 28, 0, scratch + 8])
            call_checked(probe, result, CHANNEL_GET, [INSTANCE, 28, scratch])
            if probe.memory_read8(scratch, 1)[0] != channel:
                raise RuntimeError('Task preparation channel lookup disagrees')
            result['channel'] = channel
            result['gpiote_config'] = probe.memory_read32(0x5000d510 + channel * 4, 1)[0]
            result['gpiote_inten'] = probe.memory_read32(0x5000d300, 1)[0]
            result['pin_flags'] = pin_flags(probe, 28)
            if result['pin_flags'] != ((channel << 13) | 0x23):
                raise RuntimeError('Task preparation did not establish valid task-output bookkeeping')
            if result['gpiote_config'] != 0x131c00 or result['gpiote_inten'] & (1 << channel):
                raise RuntimeError('Task preparation did not establish a disabled high-initialized task')
            expected_pin = (3, 1, 1)
        else:
            call_checked(probe, result, CONFIGURE, [DEVICE, 28, 0x10010], expected=0)
            probe.memory_write8(scratch, struct.pack('<III', 0, 0, scratch + 16))
            probe.memory_write8(scratch + 16, struct.pack('<II', HANDLER, 0))
            call_checked(probe, result, INPUT_CONFIGURE, [INSTANCE, 28, scratch])
            result['pin_flags'] = pin_flags(probe, 28)
            if result['pin_flags'] != 0x101:
                raise RuntimeError('Pin 28 handler registration is not the expected valid state')
            if recipe == 'input_handler_shared':
                # Register the same handler for another pin without changing that pin's MMIO.
                before = probe.memory_read32(0x50842774, 1)[0]
                call_checked(probe, result, INPUT_CONFIGURE, [INSTANCE, 29, scratch])
                result['shared_pin_flags'] = pin_flags(probe, 29)
                result['shared_pin_cnf_unchanged'] = probe.memory_read32(0x50842774, 1)[0] == before
                if result['shared_pin_flags'] != 0x100 or not result['shared_pin_cnf_unchanged']:
                    raise RuntimeError('Shared handler preparation changed unexpected pin state')
            result['handler_pointer'] = probe.memory_read32(0x2000001c, 1)[0]
            result['available_handler_mask'] = probe.memory_read32(0x20000094, 1)[0]
            if result['handler_pointer'] != HANDLER or result['available_handler_mask'] != 0:
                raise RuntimeError('Handler slot was not allocated by the driver')
            expected_pin = (12, 0, 0)
        actual_pin = (probe.memory_read32(0x50842770, 1)[0],
                      int(bool(probe.memory_read32(0x50842504, 1)[0] & (1 << 28))),
                      int(bool(probe.memory_read32(0x50842514, 1)[0] & (1 << 28))))
        if actual_pin != expected_pin:
            raise RuntimeError('Extended GPIO history pin precondition mismatch: ' + str(actual_pin))
    result['scratch_contents_restored'] = True
    result['verified'] = True
    return result
