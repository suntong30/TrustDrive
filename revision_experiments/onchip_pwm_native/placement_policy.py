"""PWM0 register policy; configuration only, no recorder implementation change."""
import importlib.util
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location('fixed_mpu_policy', str(
    ROOT/'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py'))
module = importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
PLACEMENT_POLICY = module.PLACEMENT_POLICY
base = 0x50021000
events = [0x104,0x108,0x10c,0x110,0x114,0x118,0x11c]
configs = [0x200,0x300,0x308,0x500,0x504,0x508,0x50c,0x510,0x514]
configs += [offset+sequence*0x20 for sequence in (0,1) for offset in (0x520,0x524,0x528,0x52c)]
configs += [0x560+4*channel for channel in range(4)]
for key, offsets in [('irq_status_reads',events),('irq_clear_writes',events),
                     ('config_reads',configs),('config_writes',configs),
                     ('commit_barrier_writes',[4,8,12,16]),('irq_enable_writes',[0x304])]:
    PLACEMENT_POLICY[key] += [base+offset for offset in offsets]
PLACEMENT_POLICY['commit_barrier_writes'] += [0x50842508,0x5084250c]
for sequence in (0,1):
    pointer = base+0x520+sequence*0x20
    size = pointer+4
    name = 'pwm_sequence_%d'%sequence
    PLACEMENT_POLICY['buffer_pointer_regs'][pointer] = name
    PLACEMENT_POLICY['buffer_size_regs'][size] = dict(name=name+'_count',ptr=name,
        sync='qemu_to_hardware',element_bytes=2)
