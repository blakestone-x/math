"""Rational checks of the changed bounds only; see the 1229 proof."""
from fractions import Fraction as F
from math import factorial

N, E0 = 100, 10**4
pi_lo, pi_hi = 3, F(22, 7)
ln_lo, ln_hi = 2, F(12, 5)  # e<3 and exp(12/5)>10
assert sum(F(1, factorial(i)) for i in range(11)) + F(2, factorial(11)) < 3
assert sum(ln_hi**i / factorial(i) for i in range(8)) > 10

# ell <= .08 N by monotonicity of ln(N)/N (ln N >= 2 ln 10 > 1).
assert 2 * ln_lo > 1
ell_per_N = 2 * F(2, N) + F(4, 100)
assert ell_per_N == F(8, 100) and 5 * ell_per_N / 4 == F(1, 10)
# 2aE <= 2 N^2 10^(-.96N); compare with .1 g' E = ell/40.
assert F(2, N) < F(96, 100) * ln_lo
assert F(2 * N**2, 10**96) < F(1, 10) == F(4, 40)
assert 2 * pi_lo * F(9, 10) * 39 / 4 == F(5265, 100) > 21 * ln_hi
assert F(40, E0**20) < F(1, 2)
print("PASS: g' <= g/10, 2a <= g'/10, thermal correction < 1/2.")

assert F(2 * pi_lo * 9, 4) == F(27, 2) > F(11, 2) * ln_hi
assert F(8, N) < F(36, 100) * ln_lo  # first term decreases
ratio1 = 192 * 200000 * 241 * F(N**8, 10**36)
ratio2 = 192 * 9 * pi_hi * 100 / (2 * 10**6)
assert E0**5 == 10**20
ratio3 = F(192 * 2410, 10**10)
assert ratio1 + ratio2 + ratio3 < F(28, 100)
assert F(4, 2) > F(1, 4)  # ell/2 > (N delta)^2
print("PASS: squared grid error / delta^2 < 0.28; scalar approximant nonzero.")

E = 4 * N**2
assert E == 40000 and F(2 * 2, 1000 * 2 * E * N) == F(5, 10**10)
assert 4**125 < 10**76
assert (4 + F(76, 125)) / (4 * E) == F(288, 10**7)
print("PASS: q=2, p=0, N=100 forces scalar dimension < 2.88e-5.")
