"""Exact checks of the shell-overlap and downstream exponents."""
from fractions import Fraction as F

beta = F(7, 8)
eta = 1 - beta
eps = eta / 21
alpha = F(1, 3696)
assert 1 - 2 * beta < 0
assert F(7, 3) - F(8, 3) * beta == 0
assert 3 - 4 * beta < 0
assert alpha < beta
assert 2 * alpha < 1
assert alpha < eta
assert 5 * alpha < eta
assert 11 * alpha == eps / 2
assert 4 * alpha < eps
assert F(1, 8) - F(1, 32) > F(1, 16)
assert F(1, 2) - F(1, 16) == F(7, 16)
print("11 exact checks passed")
