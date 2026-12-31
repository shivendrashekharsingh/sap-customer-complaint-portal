import sys
from pathlib import Path
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parent))
from domain import evaluate

class DomainTests(unittest.TestCase):
    def test_case_1(self):
        self.assertEqual(evaluate("Damaged packaging", "photo.jpg"), 'resolved')

    def test_case_2(self):
        self.assertEqual(evaluate("  "), 'new')

if __name__ == '__main__':
    unittest.main()
