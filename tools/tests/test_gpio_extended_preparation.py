from unittest.mock import patch
import unittest

from concolic.gpio_extended_preparation import SCRATCH, arguments, prepare_extended


class ExtendedPreparationTests(unittest.TestCase):
    def test_unknown_recipe_rejected_without_hardware_access(self):
        with self.assertRaises(ValueError):
            prepare_extended(None, 'unverified')

    def test_api_argument_scratch_is_restored_even_on_failure(self):
        from unittest.mock import Mock
        probe = Mock()
        original = list(range(64))
        probe.memory_read8.return_value = original
        with self.assertRaises(RuntimeError):
            with arguments(probe) as address:
                self.assertEqual(address, SCRATCH)
                raise RuntimeError('injected API failure')
        probe.memory_write8.assert_called_once_with(SCRATCH, original)


if __name__ == '__main__':
    unittest.main()
