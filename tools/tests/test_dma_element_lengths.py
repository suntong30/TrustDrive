import unittest
from concolic.placement import PlacementPolicy


class DMAElementLengths(unittest.TestCase):
    def policy(self, width):
        return PlacementPolicy(dict(
            buffer_pointer_regs={0x10: 'rx'},
            buffer_size_regs={0x14: dict(name='count', ptr='rx', sync='none')},
            buffer_readback_triggers={0x18: dict(ptr='rx', size_name='count', element_bytes=width)}))

    def test_adc_readback_copies_two_bytes_per_sample(self):
        policy = self.policy(2)
        policy.note_register_value(0x10, 0x20000000)
        policy.note_register_value(0x14, 3)
        self.assertIsNone(policy.buffer_readback_for_read(0x18, 4, 0, 0))
        self.assertEqual(policy.buffer_readback_for_read(0x18, 4, 1, 0)['size'], 6)

    def test_byte_dma_unchanged(self):
        self.assertEqual(PlacementPolicy()._buffer_length(dict(size=14)), 14)

    def test_invalid_element_width_rejected(self):
        with self.assertRaises(ValueError):
            PlacementPolicy()._buffer_length(dict(size=1, element_bytes=-1))

    def test_tx_copy_uses_same_units(self):
        policy = PlacementPolicy(dict(buffer_pointer_regs={0x10: 'tx'}, buffer_size_regs={
            0x14: dict(name='count', ptr='tx', sync='qemu_to_hardware', element_bytes=2)}))
        policy.note_register_value(0x10, 0x20000000)
        self.assertEqual(policy.buffer_sync_for_write(0x14, 4, 2, 0)['size'], 4)


if __name__ == '__main__':
    unittest.main()
