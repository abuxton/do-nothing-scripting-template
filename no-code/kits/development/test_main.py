# Tests for main.py. Run them with: python3 {{FOLDER}}/test_main.py
import unittest

from main import greet


class TestGreet(unittest.TestCase):
    def test_greets_by_name(self):
        self.assertEqual(greet("Ada"), "Hello, Ada")


if __name__ == "__main__":
    unittest.main()
