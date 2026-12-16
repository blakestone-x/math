"""Exact exponent and separation-constant checks; run with python3 verify.py."""
from fractions import Fraction as F

eta, alpha = F(1, 13), F(1, 6006)
assert 2 * eta < 1
assert F(2, 3) + F(8, 3) * eta < 1
assert 4 * eta < 1
assert F(2, 3) + F(10, 3) * eta == 1 - eta
assert 6 * eta < 1 - eta
assert alpha < eta
assert 5 * alpha < eta
assert 11 * alpha == eta / 42
assert 4 * alpha < eta / 21
assert F(99, 100)**2 + F(1, 100000)**2 < 1
assert (F(99, 100) * F(1, 100) - F(1, 100000)) / 100 > F(1, 20000)
assert F(1, 1000000) < F(1, 20000)
assert 4 + 2 * 6 == 16 < 25
assert 9 + 4 < 15 < 19
print("14 exact checks passed")
