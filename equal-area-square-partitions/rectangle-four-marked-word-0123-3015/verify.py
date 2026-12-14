#!/usr/bin/env python3
"""Exact comparisons for batch 3015. No search or floating-point arithmetic."""
from fractions import Fraction as R


def check(condition):
    if not condition:
        raise ArithmeticError("comparison failed")


def atan_bounds(d):
    # Alternating series for arctan(1/d), exponents through 19 and 21.
    lo = sum(R((-1)**i, (2*i+1)*d**(2*i+1)) for i in range(10))
    return lo, lo + R(1, 21*d**21)


# Machin's identity and positive square roots.
a, b = atan_bounds(5)
c, d = atan_bounds(239)
pl, ph = R("3.14159"), R("3.14160")
check(pl < 16*a-4*d < 16*b-4*c < ph)
tl, th = R("1.4142"), R("1.4143")
check(0 < tl < th and tl**2 < 2 < th**2)
check(R("1.733")**2 > 3)
r = R(13, 24)
check(R(3, 2)-ph/6-R("1.733")/4 > r)
print("3015: W0/4 > 13/24")
check(2*(th-1) < tl)
check(pl*r > R("1.304")**2)
check(4*r + 1 + 2*(tl-1)*R("1.304") > 3*th)
print("3015: m >= 13/24 implies strict four-wall exclusion condition")
