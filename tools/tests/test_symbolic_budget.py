import types
import unittest
from unittest import mock

import angr
from concolic.peripheral import IgnorePeripheral
from concolic.placement import PlacementPolicy, RecordingStats, Role
from concolic.symbolic_budget import SymbolicWindowBudget, SymbolicWindowLimit
from concolic import utils


class SymbolicBudgetTests(unittest.TestCase):
    def test_real_thumb_loop_stops_at_shared_block_limit(self):
        project = angr.load_shellcode(b'\xfe\xe7', arch='ARMEL', load_address=0x1000)
        state = project.factory.blank_state(addr=0x1001)
        budget = SymbolicWindowBudget(5, 3)
        state.inspect.b('irsb', when=angr.BP_BEFORE, action=budget.before_block)
        with self.assertRaisesRegex(SymbolicWindowLimit, 'basic_blocks'):
            project.factory.simgr(state).run()
        self.assertEqual(budget.blocks, 5)

    def test_copied_states_share_the_same_budget(self):
        project = angr.load_shellcode(b'\xfe\xe7', arch='ARMEL', load_address=0x1000)
        state = project.factory.blank_state(addr=0x1001)
        budget = SymbolicWindowBudget(1, 3)
        state.inspect.b('irsb', when=angr.BP_BEFORE, action=budget.before_block)
        project.factory.successors(state.copy())
        with self.assertRaises(SymbolicWindowLimit):
            project.factory.successors(state.copy())

    def test_time_limit_checked_before_work(self):
        now = [10.0]
        budget = SymbolicWindowBudget(128, 3, clock=lambda: now[0])
        now[0] += 3.0
        with self.assertRaisesRegex(SymbolicWindowLimit, 'wall_time'):
            budget.before_block(None)
        self.assertEqual(budget.blocks, 0)

    def test_limit_drops_candidate_and_restores_flags(self):
        project = angr.load_shellcode(b'\xfe\xe7', arch='ARMEL', load_address=0x1000)
        peripheral = IgnorePeripheral.__new__(IgnorePeripheral)
        peripheral.policy = PlacementPolicy({'symbolic_max_blocks': 5})
        peripheral.angr = types.SimpleNamespace(angr=project, ram_file=None)
        events = []
        peripheral._emit_trace = lambda kind, **fields: events.append(dict(kind=kind, **fields))
        peripheral._fallback_read = mock.Mock(return_value=2)
        def explore(*args):
            utils.GV.global_v = [[0x500094c4, 0x1235, 'unfinished']]
            utils.GV.explore = True
            utils.GV.pri_periph = True
            args[1].run()
        peripheral.explore_path = explore
        with mock.patch.object(project.factory, 'avatar_state', create=True,
                               return_value=project.factory.blank_state(addr=0x1001)), \
             mock.patch.object(utils, 'hook_skip'), \
             mock.patch.object(utils.GV, 'global_v', []), \
             mock.patch.object(utils.GV, 'explore', False), \
             mock.patch.object(utils.GV, 'pri_periph', False):
            value = peripheral._symbolic_read(0x500094c4, 4, 0x1235, {}, Role.CONTROL_READ)
            self.assertEqual(value, 2)
            self.assertEqual(utils.GV.global_v, [])
            self.assertFalse(utils.GV.explore)
            self.assertFalse(utils.GV.pri_periph)
        self.assertEqual(peripheral._last_symbolic_fallback, 'symbolic_window_limit')
        self.assertEqual([e['kind'] for e in events], ['symbolic_window_limit'])

    def test_hardware_fallback_not_counted_as_symbolic_validation(self):
        peripheral = IgnorePeripheral.__new__(IgnorePeripheral)
        peripheral.address = 0x50009000
        peripheral.name = 'test'
        peripheral.policy = PlacementPolicy(dict(mode='trustdrive', control_reads=[0x500094c4]))
        peripheral.stats = RecordingStats()
        peripheral._emit_trace = mock.Mock()
        peripheral._emit_placement_decision = mock.Mock()
        peripheral.flush_pending = mock.Mock()
        peripheral.validate_pending = mock.Mock()
        peripheral._finish_read = lambda *args, **kwargs: kwargs
        def fallback(*args):
            peripheral._last_symbolic_fallback = 'symbolic_window_limit'
            return 2
        peripheral._symbolic_read = fallback
        with mock.patch.object(utils, 'arrary_to_dict', return_value={'cpsr': 0}):
            result = peripheral.hw_read(0x4c4, 4, 0x1235, [])
        self.assertEqual(result['backend'], 'hardware')
        self.assertEqual(result['reason'], 'symbolic_window_limit')
        # Only the pre-window pending operations are checked; the fallback is
        # not turned into an invented candidate and validated a second time.
        self.assertEqual(peripheral.validate_pending.call_count, 1)
        self.assertEqual(peripheral.stats.symbolic_reads, 0)


if __name__ == '__main__':
    unittest.main()
