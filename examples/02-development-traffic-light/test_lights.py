# Tests for lights.py. Run them with: python3 examples/02-development-traffic-light/test_lights.py
import unittest

from lights import next_light


class TestNextLight(unittest.TestCase):
    def test_green_warns_before_stopping(self):
        self.assertEqual(next_light("green"), "amber")

    def test_four_changes_make_a_full_cycle(self):
        light = "red"
        for _ in range(4):
            light = next_light(light)
        self.assertEqual(light, "red")

    def test_unknown_light_is_an_error(self):
        with self.assertRaises(KeyError):
            next_light("blue")


if __name__ == "__main__":
    unittest.main()
