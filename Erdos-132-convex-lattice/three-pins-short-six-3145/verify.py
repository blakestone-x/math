"""Exact rational comparisons used in the three-pin and six-path arguments."""
from fractions import Fraction as F
from math import factorial, isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def root_bounds(x):
    # Rational lower and strict upper bounds.
    x = F(x)
    scale = 10**12
    n = isqrt((x.numerator * scale**2) // x.denominator)
    lo, hi = F(n, scale), F(n + 1, scale)
    assert 0 <= lo and lo**2 <= x < hi**2
    return lo, hi


def series(x, last):
    return sum((-1)**j * x**(2*j+1) / factorial(2*j+1)
               for j in range(last + 1))


# Starting from 3 < pi < 4; the omitted alternating tails decrease.
lo_pi = F('3.14')
hi_pi = F(22, 7)
assert series(lo_pi, 7) > 0 and series(hi_pi, 8) < 0
assert hi_pi**2 < 10

M, C = F('.1755'), F('1.572')
D0, D1 = F('1.221'), F('1.274')
r3, R3 = root_bounds(3)
assert D0 + 2*M == C < r3
assert (4 + 2*root_bounds(2)[0])**2 * (D1-1) / D1 > 10
assert D1 + 2*root_bounds(F(2, 3))[1]*(D1-1) < r3
assert D0**2 - 1 < 2*M**2 + root_bounds(6)[0]*M

# H(D0) + 16 M > 2 pi and H'(D1) > 8.
def H_lower(x):
    return 4*root_bounds(x*(x-1))[0] + 2*root_bounds(x*x-1)[0]


def derivative_lower(x):
    return (2*(2*x-1)/root_bounds(x*(x-1))[1]
            + 2*x/root_bounds(x*x-1)[1])


assert H_lower(D0) + 16*M > 2*hi_pi
assert derivative_lower(D1) > 8
print("PASS: diameter, preliminary short bound and paired perimeter envelope")

# Angles are in degrees. Use the series through degree seven on [0, pi/2].
def chord_lower(angle):
    z = lo_pi * F(angle) / 360
    return 2 * series(z, 3)


assert chord_lower(12) > M
assert chord_lower(122) > F('1.748') > C + M
assert chord_lower(149) > F('1.926') > C + 2*M
assert chord_lower(89) > F('1.401')
assert F('1.748') + F('1.926') + F('1.401') > F('5.07')
assert 2*C + 1 + 3*R3*M < F('5.06')
print("PASS: wrap triangle lower > 5.07, upper < 5.06")

# beta=2 asin(m/2). For j=1,2,3 use the positive derivative cap
# j/(2 sqrt(1-M^2/4)) on 2 sin(pi/3+j beta/2).
s = M/2
c = root_bounds(1-s*s)[0]
sin_j = (s, 2*s*c, 3*s - 4*s**3)
cos_j = (c, 1-2*s*s, c*(1-4*s*s))
for j, slope in enumerate((1, r3, 2), 1):
    assert j/(2*c) < slope
    slope_upper = R3 if j == 2 else slope
    assert min(sin_j[j-1], cos_j[j-1]) > 0
    assert C + slope_upper*M < r3*cos_j[j-1] + sin_j[j-1]
print("PASS: adjacent, shared-endpoint and disjoint-endpoint margins")

# A raw five-span word has one straight step. A matching of two
# unlike-step corners leaves one span unused in each split location.
for split in range(1, 5):
    assert any(j >= i+2 for i in range(1, 5) if i != split
               for j in range(1, 5) if j != split)
print("PASS: all four possible single splits admit two disjoint products")
