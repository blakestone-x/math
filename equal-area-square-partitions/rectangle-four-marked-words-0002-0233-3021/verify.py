#!/usr/bin/env python3
"""Exact comparisons for batch 3021. No search or floating-point arithmetic."""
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
tl, th = R("1.414"), R("1.415")
check(0 < tl < th and tl**2 < 2 < th**2)
check(R("1.732")**2 < 3 < R("1.733")**2)
r = R(13, 24)
check(R(3, 2)-ph/6-R("1.733")/4 > r > 1/pl)
check(r < 4/ph)
print("3021: 1/pi < 13/24 < W0/4")

# 0002, without a span.
check(pl*r > R("1.304")**2)
check((1+tl)*R("1.304") > 3)
check(pl*r-R(1, 2) > R("1.09")**2)
check(1+R("1.304")+R("1.09") > 3)
print("3021: 0002 no-span endpoints > 3")

# 0002, with a span.
check(2*pl*r > R("1.84")**2 and 2*pl*r-2 > R(".84")**2)
check(2-R("1.84") == R(".16") and 1-R(".16") == R(".84"))
check(R("1.732")*R(".84")/2 > R(".16"))
print("3021: 0002 one-span forced final tangent component > 1")

# 0233, without a span (one span excluded by pressures and 1/pi < r).
check(pl*r/2 > R(".92")**2)
check(3*r+pl/4+R(".92") > 3)
check(2*r+pl/4+R("1.304") > 3)
check(3*r+pl/4+2-4/pl > 3)
print("3021: 0233 no-span endpoints > 3")
