"""Opt-in pinned-MPU timer/exception bridge for a physical IRQ-loss test."""
import time

ENTRY = 0x69b8
RTC = 0x50015000
IRQ = 21
CORE_FIELDS = ('MSP', 'PSP', 'CONTROL', 'BASEPRI', 'PRIMASK', 'FAULTMASK')
# Assembled from tools/mpu_context.S; only restores and reads back CPU state.
CONTEXT_STUB = bytes.fromhex(
    '80f3088881f3098882f3148883f3118884f3108885f31388bff36f8f'
    'eff30880eff30981eff31482eff31183eff31084eff3138500be')


def scs(qemu, address, value=None):
    args = {'offset': address - 0xe000e000}
    if value is not None:
        args['value'] = value
    result = qemu.protocols.monitor.execute_command('m-profile-scs', args)
    if not isinstance(result, dict) or not result.get('secure') or 'value' not in result:
        raise RuntimeError('Secure SCS bridge unavailable: ' + str(result))
    return result['value']


def snapshot_context(probe):
    names = {probe.register_name(i).split(' ')[0].upper(): i for i in probe.register_list()}
    values = {}
    for field in CORE_FIELDS:
        selected = field + '_S' if field + '_S' in names else field
        if selected not in names:
            raise ValueError('Missing native system register %s; available=%s' % (field, sorted(names)))
        values[field] = probe.register_read(names[selected])
    raw_values = dict(values)
    # This J-Link exposes CONTROL in the high byte of its CFBP register.
    if values['CONTROL'] > 0xff:
        if values['CONTROL'] & 0x00ffffff:
            raise ValueError('Unexpected packed CONTROL/CFBP representation')
        values['CONTROL'] >>= 24
    if values['CONTROL'] & ~2 or values['PRIMASK'] or values['FAULTMASK']:
        raise ValueError('Timeout bridge requires privileged thread mode without active FP context or masks: ' + str(values))
    addresses = [0xe000ed08, 0xe000ed14, 0xe000ed18, 0xe000ed1c, 0xe000ed20,
                 0xe000ed24, 0xe000ed88, 0xe000e100, 0xe000e104, 0xe000e380, 0xe000e384]
    addresses += list(range(0xe000e400, 0xe000e440, 4))
    system = {hex(addr): probe.memory_read32(addr, 1)[0] for addr in addresses}
    return {'registers': values, 'raw_jlink_registers': raw_values, 'system': system,
            'scope': 'MSP/PSP/CONTROL/masks, VTOR, priorities and enabled IRQs; not MPU/security-state equivalence.'}


def install_context(qemu, context):
    from avatar2.targets import TargetStates
    scratch = 0x2007fe00
    registers = ['r%d' % i for i in range(13)] + ['sp', 'lr', 'pc']
    saved = {name: qemu.read_register(name) for name in registers}
    if saved['pc'] & ~1 != ENTRY:
        raise ValueError('Context restore must precede the measured entry')
    old = qemu.read_memory(scratch, 1, len(CONTEXT_STUB), raw=True)
    bp = None
    try:
        qemu.write_memory(scratch, 1, CONTEXT_STUB, raw=True)
        bp = qemu.set_breakpoint(scratch + len(CONTEXT_STUB) - 2)
        for index, field in enumerate(CORE_FIELDS):
            qemu.write_register('r%d' % index, context['registers'][field])
        qemu.write_register('pc', scratch)
        qemu.cont()
        deadline = time.monotonic() + 3
        while qemu.state != TargetStates.STOPPED:
            if time.monotonic() > deadline:
                raise TimeoutError('M-profile context stub did not stop')
            time.sleep(0.005)
        if qemu.read_register('pc') & ~1 != scratch + len(CONTEXT_STUB) - 2:
            raise RuntimeError('Context stub stopped outside its readback boundary')
        actual = {field: qemu.read_register('r%d' % index) for index, field in enumerate(CORE_FIELDS)}
        if actual != context['registers']:
            raise RuntimeError('M-profile context readback mismatch: ' + str(actual))
    finally:
        if bp is not None:
            qemu.remove_breakpoint(bp)
        qemu.write_memory(scratch, 1, old, raw=True)
        for name, value in saved.items():
            qemu.write_register(name, value)
    for addr in (0xe000e180, 0xe000e184, 0xe000e280, 0xe000e284):
        scs(qemu, addr, 0xffffffff)
    for address, value in context['system'].items():
        scs(qemu, int(address, 0), value)
    readback = {address: scs(qemu, int(address, 0)) for address in context['system']}
    # QEMU omits CCR.STKOFHFNMIGN (bit 10). This bridge does not validate
    # stack-overflow handling in HardFault/NMI; other restored bits must match.
    mismatches = {address: value for address, value in readback.items()
                  if address != '0xe000ed14' and value != context['system'][address]}
    if (readback['0xe000ed14'] ^ context['system']['0xe000ed14']) & ~0x400:
        mismatches['0xe000ed14'] = readback['0xe000ed14']
    if mismatches:
        raise RuntimeError('System-register readback mismatch: ' + str(mismatches))
    return {'core_readback': actual, 'verified': True,
            'system_readback': readback,
            'qemu_enabled_irq_word0': readback['0xe000e100']}


def rtc_pending(read_word):
    enabled = read_word(RTC + 0x300)
    events = [read_word(RTC + 0x140 + 4*i) for i in range(4)]
    overflow = read_word(RTC + 0x104)
    return {'enabled': enabled, 'compare_events': events, 'overflow': overflow,
            'counter': read_word(RTC + 0x504),
            'compare_values': [read_word(RTC + 0x540 + 4*i) for i in range(4)],
            'pending': bool(overflow and enabled & 2 or
                any(event and enabled & (1 << (16+i)) for i, event in enumerate(events)))}


def wait_with_physical_rtc(qemu, hardware, perips, boundaries, evidence, seconds=30):
    from avatar2.targets import TargetStates
    deadline = time.monotonic() + seconds
    while True:
        if qemu.state == TargetStates.STOPPED:
            return
        if time.monotonic() > deadline:
            raise TimeoutError('Physical RTC bridge exceeded wait budget')
        time.sleep(0.02)
        if qemu.state == TargetStates.STOPPED:
            return
        if any(perip.busy for perip in perips):
            continue
        qemu.stop()
        stop_deadline = time.monotonic() + 2
        while qemu.state != TargetStates.STOPPED:
            if time.monotonic() > stop_deadline:
                raise TimeoutError('Cannot pause QEMU for physical RTC sample')
            time.sleep(0.002)
        if qemu.read_register('pc') & ~1 in boundaries:
            return
        rtc = rtc_pending(lambda addr: int(hardware.read_memory(addr, 4)))
        pending = scs(qemu, 0xe000e200)
        active = scs(qemu, 0xe000e300)
        enabled = scs(qemu, 0xe000e100)
        if rtc['pending'] and enabled & (1 << IRQ) and not (pending | active) & (1 << IRQ):
            if not scs(qemu, 0xe000e200, 1 << IRQ) & (1 << IRQ):
                raise RuntimeError('Real RTC event was not pended in the secure NVIC')
            evidence.data.setdefault('physical_rtc_deliveries', []).append(rtc)
            evidence.save()
        qemu.cont()
