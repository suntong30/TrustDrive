"""Recording policy for the revision's bounded, single-buffer transactions.

DMA outputs are read from hardware at the corresponding completion event.
SAADC MAXCNT counts int16 samples; TWIM/SPIM MAXCNT count bytes.
"""
import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location('mpu_policy', str(
    ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py'))
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
PLACEMENT_POLICY = module.PLACEMENT_POLICY

for base, events, tasks, configs in (
    (0x5000a000, [0x104, 0x110, 0x118, 0x120, 0x14c], [0x10, 0x14, 0x1c, 0x20],
     [0x200, 0x300, 0x308, 0x500, 0x508, 0x50c, 0x510, 0x524, 0x534, 0x538,
      0x540, 0x544, 0x548, 0x550, 0x554, 0x5c0]),
    (0x5000e000, [0x100, 0x104, 0x108, 0x10c, 0x110, 0x114], [0, 4, 8, 0xc],
     [0x300, 0x308, 0x500, 0x5f0, 0x5f4, 0x5f8, 0x62c, 0x630] +
     [0x510 + channel * 16 + offset for channel in range(8) for offset in (0, 4, 8)]),
):
    for key, offsets in (('irq_status_reads', events), ('irq_clear_writes', events),
                         ('commit_barrier_writes', tasks), ('config_reads', configs),
                         ('config_writes', configs), ('irq_enable_writes', [0x304])):
        PLACEMENT_POLICY[key] += [base + offset for offset in offsets]

PLACEMENT_POLICY['commit_barrier_writes'] += [0x50842508, 0x5084250c]
PLACEMENT_POLICY['data_reads'] += [0x5000a53c, 0x5000a54c, 0x5000e634]
PLACEMENT_POLICY['buffer_pointer_regs'].update({
    0x5000a534: 'spim_rx', 0x5000a544: 'spim_tx', 0x5000e62c: 'saadc_rx'})
PLACEMENT_POLICY['buffer_size_regs'].update({
    0x5000a538: dict(name='spim_rx_count', ptr='spim_rx', sync='none'),
    0x5000a548: dict(name='spim_tx_count', ptr='spim_tx', sync='qemu_to_hardware'),
    0x5000e630: dict(name='saadc_rx_count', ptr='saadc_rx', sync='none', element_bytes=2)})
PLACEMENT_POLICY['buffer_readback_triggers'].update({
    0x5000a118: dict(name='spim_rx_buffer', ptr='spim_rx', size_name='spim_rx_count'),
    0x5000e104: dict(name='saadc_rx_buffer', ptr='saadc_rx', size_name='saadc_rx_count', element_bytes=2)})
