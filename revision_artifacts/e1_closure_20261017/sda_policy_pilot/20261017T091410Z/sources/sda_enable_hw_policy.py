"""E1 policy variant: commit TWIM ENABLE configuration directly to hardware.

Paper Table 1 permits both HW and BATCH-HW for configuration writes. This
experiment selects HW for one register using the existing placement-overrides
interface. It changes neither the register role nor the recorder implementation,
source transaction, symbolic algorithm, or physical read values. Count this as
one additional manually supplied placement rule; retain the default-policy
failure as a separate result.
"""
import copy
import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location('e1_base_policy', str(
    ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py'))
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
PLACEMENT_POLICY = copy.deepcopy(base.PLACEMENT_POLICY)
PLACEMENT_POLICY.setdefault('placement_overrides', []).append({
    'kind': 'mmio_write', 'addr': base.TWIM1_ENABLE, 'backend': 'hardware',
})
