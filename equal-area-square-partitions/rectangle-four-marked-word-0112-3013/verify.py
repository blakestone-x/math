#!/usr/bin/env python3
"""Exact comparisons for batch 3013. No search or floating-point arithmetic."""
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
tl, th = R("1.41421"), R("1.41422")
check(0 < tl < th and tl*tl < 2 < th*th)
check(R("1.733")**2 > 3)
check(R(3, 2)-ph/6-R("1.733")/4 > R(1, 2))
rl, rh = 9*(3-2*th)/ph, 9*(3-2*tl)/pl
check(1/pl < R(".49") < rl < rh < R(".5"))
check(2*rl > R(".9"))
print("3013: 1/pi < 0.49 < r < 1/2 < W0/4")
check(2-R(".45")*ph > 0)
check(ph/4 + (2-R(".45")*pl)**2/pl < R(".9"))
print("3013: large-radius maximal disk comparison < 0.9 < 2r")


def mul(x, y):
    """Represent x0+x1 sqrt(2) by the pair (x0,x1)."""
    return x[0]*y[0]+2*x[1]*y[1], x[0]*y[1]+x[1]*y[0]


pir = (27, -18)  # pi r = 9(3 - 2 sqrt(2))
no_span = (1, 1)
one_span = (1, R(1, 2))  # 1 + 1/sqrt(2)
check(mul(mul(no_span, no_span), pir) == (9, 0))
check(R(5, 2) > 1+th)
print("3013: no-span endpoints >= 3, with strict tree inequality")
g = mul(one_span, one_span)
check(mul(g, pir) == (R(9, 2), 0) and R(9, 2) > 4)
check(mul(g, (pir[0]-1, pir[1])) == (3, -1) and 3-th > 1)
print("3013: one-span endpoints 1 + 3/sqrt(2), 2 + sqrt(3-sqrt(2)) > 3")
