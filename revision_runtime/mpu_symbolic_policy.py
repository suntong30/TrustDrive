"""Revision experiment: explore ERRORSRC, retaining physical IRQ/output reads.

Full-word validation is intentional: masking only documented error bits could
accept a symbolic value with physically unobserved reserved bits.
"""
import copy
import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('mpu_base_policy', str(
    ROOT / 'proj/nrf5340dk/mpu6050_trustdrive/placement_policy.py'))
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
PLACEMENT_POLICY = copy.deepcopy(base.PLACEMENT_POLICY)
PLACEMENT_POLICY['control_reads'].append(0x500094c4)
PLACEMENT_POLICY['register_names'][0x500094c4] = 'ERRORSRC'
PLACEMENT_POLICY['validate_control_reads'] = True
PLACEMENT_POLICY['validation_retries'] = 3
PLACEMENT_POLICY['validation_delay_s'] = .001
PLACEMENT_POLICY['symbolic_max_blocks'] = 128
PLACEMENT_POLICY['symbolic_max_seconds'] = 3.0
PLACEMENT_POLICY['symbolic_solver_timeout_ms'] = 1000
PLACEMENT_POLICY['symbolic_branch_depth'] = 1
PLACEMENT_POLICY['symbolic_forward_depth'] = 3
