"""Check correctness constraints independently of estimated execution costs."""
from pathlib import Path
import unittest

from trustdrive_next.model import AccessType, Backend, Dependency, Region, Role
from trustdrive_next.solver import CostProfile, PlacementSolver
from trustdrive_next.trace_import import load_jsonl, regionize

ROOT = Path(__file__).resolve().parents[2]


class PlacementConstraints(unittest.TestCase):
    def test_device_output_stays_on_hardware_even_with_free_symbolic_execution(self):
        solver = PlacementSolver(CostProfile({'hardware_read': 1e9, 'symbolic_window': 0,
                                             'symbolic_validate': 0}))
        region = Region('output', Role.DATA_READ, AccessType.READ,
                        deps=[Dependency.OUTPUT_TAINTED])
        self.assertEqual(solver.solve([region]).placements[0].backend, Backend.HARDWARE)

    def test_unknown_access_has_conservative_fallback(self):
        region = Region('unknown', Role.UNKNOWN, AccessType.READ)
        self.assertEqual(PlacementSolver().solve([region]).placements[0].backend, Backend.HARDWARE)

    def test_irq_causality_requires_physical_observation(self):
        region = Region('irq', Role.IRQ_EVENT, AccessType.IRQ, deps=[Dependency.IRQ_CAUSAL])
        self.assertEqual(PlacementSolver().solve([region]).placements[0].backend,
                         Backend.HARDWARE_OBSERVE)

    def test_start_is_committed_after_pending_configuration(self):
        records = load_jsonl(str(ROOT / 'trustdrive_next/examples/i2c_transaction.jsonl'))
        plan = PlacementSolver().solve(regionize(records))
        start = next(p for p in plan.placements if p.region.role == Role.START_WRITE)
        self.assertEqual(start.backend, Backend.HARDWARE)
        self.assertTrue(start.flush_before)
        self.assertEqual(plan.placements[-1].backend, Backend.HARDWARE)

    def test_control_read_requires_validation(self):
        region = Region('control', Role.CONTROL_READ, AccessType.READ,
                        deps=[Dependency.CONTROL_TAINTED])
        self.assertEqual(PlacementSolver().solve([region]).placements[0].backend,
                         Backend.SYMBOLIC_VALIDATE)


if __name__ == '__main__':
    unittest.main()
