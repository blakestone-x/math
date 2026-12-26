"""Rigorous enclosure of S(0), using only integer and rational arithmetic."""

from math import comb, factorial
from fractions import Fraction as F

# D=x+exp(-x)>=1, |D^(j)|<=1 for j>=1. For N=x exp(-x),
# |N^(j)|<=j+1. Differentiate D f=N to bound the fourth derivative.
M = []
for j in range(5):
    M.append(j + 1 + sum(comb(j, i) * M[i] for i in range(j)))
# Integrate f on [0,40]. An alternating expansion gives interval bounds
# on exp(-dx). Propagate bounds on exp(-i*dx) in scaled integers.
H = 2**15
P = 10**35
dx = F(1, H)
exp_hi = sum((-dx) ** j / factorial(j) for j in range(10 + 1))
exp_lo = exp_hi - dx**11 / factorial(11)


def ceil_fraction(x):
    return -((-x.numerator) // x.denominator)


step_lo = int(P * exp_lo)
step_hi = ceil_fraction(P * exp_hi)
assert 0 < step_lo <= step_hi < P
lo = hi = P
n = 40 * H
slo = shi = 0
for i in range(n + 1):
    coeff = 1 if i in (0, n) else 4 if i % 2 else 2
    # P*x*y/(x+y) for x=i/H, y an enclosure endpoint divided by P.
    # The expression is increasing in y.
    slo += coeff * ((P * i * lo) // (i * P + H * lo))
    shi += coeff * (-((-P * i * hi) // (i * P + H * hi)))
    if i < n:
        lo = lo * step_lo // P
        hi = -((-hi * step_hi) // P)
error = F(40 * M[4], 180 * H**4)
lower = F(slo, 3 * H * P) - error
upper = F(shi, 3 * H * P) + error + F(hi, P)  # f(x)<=exp(-x)
a = int(lower * 10**17)
b = ceil_fraction(upper * 10**17)
print("derivative upper bounds", M)
print(f"0.{a} <= S(0) <= 0.{b}")
assert F(555228458706143, 10**15) < lower < upper < F(555228458706144, 10**15)
