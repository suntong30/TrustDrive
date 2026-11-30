import unittest
from concolic.mpu_software_fault import (
    SoftwareFault, SPECS, HOOK_PCS, EVENT_RESULT_PC, ERROR_RESULT_PC, ERROR_CLEAR_PC,
    TWIM, EVIDENCE_CLASS, fault_checks, output_oracle)
from check_mpu6050_connection import PROJECT
from trustdrive_edge_coverage import Firmware
from analyze_mpu6050_software import fault_phase_edges
from concolic import mpu_revision as mpu


class FakeCPU:
    def __init__(self):
        self.registers = {'r0': TWIM, 'r1': 0, 'r2': 0x160, 'r3': 2, 'pc': EVENT_RESULT_PC}
        self.writes = []
        self.backing = 2

    def read(self, name):
        return self.registers[name]

    def write(self, name, value):
        self.writes.append((name, value))
        self.registers[name] = value

    def step(self):
        pc = self.registers['pc']
        if pc == ERROR_CLEAR_PC:
            self.backing &= ~self.registers['r3']
            self.registers['pc'] += 4
        else:
            self.registers['pc'] += 2


class SoftwareFaultTests(unittest.TestCase):
    def run_model(self, case):
        model = SoftwareFault(case)
        cpu = FakeCPU()
        model.arm(dict(address=0x69, error_event=1, errorsrc=2, stopped=0), SPECS[case]['transfer_type'])
        for pc in HOOK_PCS:
            cpu.registers['pc'] = pc
            if pc == ERROR_RESULT_PC:
                cpu.registers['r2'] = TWIM
            model.handle(pc, cpu.read, cpu.write, cpu.step, lambda addr: cpu.backing)
        return model, cpu

    def test_injection_never_writes_pc_flags_or_output(self):
        for case in SPECS:
            model, cpu = self.run_model(case)
            self.assertEqual({r for r, _ in cpu.writes}, {'r1', 'r3'})
            self.assertEqual(cpu.backing, 0)
            self.assertEqual(cpu.read('r3'), SPECS[case]['errorsrc'])
            self.assertTrue(all(fault_checks(case, model.snapshot()).values()))

    def test_fault_return_alone_is_insufficient(self):
        model, _ = self.run_model('dnack_lasttx')
        check = lambda record, after, result: output_oracle('dnack_lasttx', '00'*20, after,
            -5, result, record, {'pending': False})['passed']
        self.assertTrue(check(model.snapshot(), '00'*20, 0x0bae0002))
        self.assertFalse(check({}, '00'*20, 0x0bae0002))
        self.assertFalse(check(model.snapshot(), '01'*20, 0x0bae0002))
        self.assertFalse(check(model.snapshot(), '00'*20, 0x0bae0001))

    def test_labels_and_w1c_are_rechecked(self):
        for key, value in (('evidence_class', 'physical'), ('physical_fault_validated', True)):
            model, _ = self.run_model('dnack_lasttx')
            record = model.snapshot()
            record[key] = value
            self.assertFalse(all(fault_checks('dnack_lasttx', record).values()))
        model, _ = self.run_model('dnack_lasttx')
        record = model.snapshot()
        record['events'][-1]['backing_after'] = 2
        self.assertFalse(all(fault_checks('dnack_lasttx', record).values()))
        for event, field, value in ((0, 'register', 'r3'), (1, 'backing_value', 4)):
            record = model.snapshot()
            record['events'][event][field] = value
            self.assertFalse(all(fault_checks('dnack_lasttx', record).values()))

    def test_wrong_phase_and_backing_state_rejected(self):
        for state, phase in ((dict(address=0x69, error_event=1, errorsrc=2, stopped=0), 0),
                             (dict(address=0x69, error_event=0, errorsrc=2, stopped=0), 1)):
            with self.assertRaises(ValueError):
                SoftwareFault('overrun_rx').arm(state, phase)

    def test_unarmed_and_unknown_sites_rejected(self):
        model = SoftwareFault('dnack_lasttx')
        cpu = FakeCPU()
        with self.assertRaises(ValueError):
            model.handle(EVENT_RESULT_PC, cpu.read, cpu.write, cpu.step, lambda addr: 0)
        with self.assertRaises(ValueError):
            SoftwareFault('unknown')

    def test_hooks_are_at_original_load_results_and_w1c(self):
        instructions = Firmware(PROJECT / 'zephyr.elf').instructions
        self.assertEqual(instructions[0x6f5c].op_str, 'r1, [r0, r2]')
        self.assertEqual(instructions[0x4172].op_str, 'r3, [r2, #0x4c4]')
        self.assertEqual(instructions[ERROR_CLEAR_PC].op_str, 'r3, [r2, #0x4c4]')
        self.assertEqual(instructions[ERROR_CLEAR_PC].mnemonic, 'str.w')
        self.assertEqual(instructions[EVENT_RESULT_PC].mnemonic, 'cbz')
        self.assertEqual(instructions[ERROR_RESULT_PC].mnemonic, 'lsls')

    def test_phase_matching_retains_only_post_injection_edges(self):
        normal = {'errorsrc': 0}
        error = {'errorsrc': 2}
        stopped = {'stopped': 1}
        stream = [(0, pc) for pc in (mpu.IRQ, 0x4184, 0x4186, mpu.IRQ,
                                     mpu.IRQ, 0x4184, 0x421c)]
        allowed = {(0x4184, 0x4186), (0x4184, 0x421c)}
        edges, ordinal = fault_phase_edges(stream, [normal, error, stopped],
            {'backing_state_at_arm': error}, allowed, mpu.EXIT)
        self.assertEqual(ordinal, 1)
        self.assertEqual(edges, {(0x4184, 0x421c)})
        wrong = stream[:-1] + [(0, 0x4186)]
        edges, _ = fault_phase_edges(wrong, [normal, error, stopped],
            {'backing_state_at_arm': error}, allowed, mpu.EXIT)
        self.assertNotEqual(edges, {(0x4184, 0x421c)})

    def test_ambiguous_or_incomplete_phase_rejected(self):
        for states in ([{'error': 1}], [{'error': 1}, {'error': 1}]):
            with self.assertRaises(ValueError):
                fault_phase_edges([(0, mpu.IRQ), (0, mpu.IRQ)], states,
                    {'backing_state_at_arm': {'error': 1}}, set(), mpu.EXIT)
        with self.assertRaises(ValueError):
            fault_phase_edges([(0, mpu.IRQ)], [{'error': 1}],
                {'backing_state_at_arm': {'error': 1}}, set(), None)


if __name__ == '__main__':
    unittest.main()
