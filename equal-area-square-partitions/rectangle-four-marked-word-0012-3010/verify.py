#!/usr/bin/env python3
"""Exact endpoint checks for the 0012 cap debit. No floating point or search."""
from fractions import Fraction as R


def check(condition):
    if not condition:
        raise ArithmeticError("comparison failed")


def atan_bounds(d):
    # Alternating series through exponents 19 and 21, arctan(1/d).
    low = sum(R((-1)**i, (2*i + 1)*d**(2*i + 1)) for i in range(10))
    return low, low + R(1, 21*d**21)


a5, b5 = atan_bounds(5)
a239, b239 = atan_bounds(239)
pl, ph = R("3.14159"), R("3.14160")
# Machin's identity: pi = 16 arctan(1/5) - 4 arctan(1/239).
check(pl < 16*a5 - 4*b239 < 16*b5 - 4*a239 < ph)
rl, rh = R("1.73205"), R("1.73206")
check(0 < rl < rh and rl**2 < 3 < rh**2)
al = ah = R(13, 24)
check(0 < al < R(3, 2)-ph/6-rh/4 < 1)
check(pl/4 > R(".785"))
print("3010: 13/24 < W0/4; pi/4 > 0.785")

# M' evaluated at pi/6, pi/4, pi/3, 7pi/12.
check(4 - 2*pl*rl/3 < R(".38"))
check(2 - pl/2 < R(".43"))
check((rh/2 - pl/6) / (rl/2)**3 < R(".53"))
# sin(7pi/12) = positive sqrt((2+sqrt(3))/4).
# -cos(7pi/12) = positive sqrt((2-sqrt(3))/4).
sl, sh, cl = R(".965"), R(".967"), R(".258")
check(sl**2 < (2+rl)/4 < (2+rh)/4 < sh**2)
check(cl**2 < (2-rh)/4)
check((sl + (7*pl/12)*cl) / sh**3 > R("1.58"))
check(sl > R(".96") and R(".71")**2 > R(1, 2))
check(R(".866") < rl/2 < rh/2 < R(".867"))
sigma = R(".72")
check((R(".96")-sigma)*R(".62") > R(".71")*(R(".43")-R(1, 3)))
check((R(".866")-sigma)*R("1.20") > R(".867")*(R(".53")-R(1, 3)))
k0l, k0h = 4*pl/9 - 1/rl, 4*ph/9 - 1/rh
f0l = 4*pl/(3*rh) - 1
delta, k = R(".828"), R("1.54")
check(k0l > R(".8"))
check(f0l-sigma*k0h > delta and 4*sigma*delta > k*k)
print("3010: all derivative bounds; K(0) > 0.8; F(0)-0.72 K(0) > 0.828")
print("3010: 2 sqrt(0.72 * 0.828) > 1.54")

# No-span deductions.
check(pl > k**2 and k*k > 4*ah)
check(R(".7359")**2 < al)
check(2*al + R(".785") + k*R(".7359") > 3)
check(pl*al > (R(".7")+ah)**2 and 2-4/pl > R(".7"))
check(3*al + R(".785") + R(".7") > 3)
print("3010: large-cap and no-span comparisons strict")

# One-span deductions, including the small-cap rectangle.
check(ah+1/pl < R(".87"))
for m in (R(".02"), R(".87")):
    check(k*k*m > (m+R(".19"))**2)
check(1 + 2*al + R(".785") + R(".19") > 3)
check(R(".02")/R(".8") < R(".16")**2)
check(1 + R(".16")/rl < R("1.10") and R(".16")+2-rl < R(".43"))
check(R(".02") + R("1.10")*R(".43") < al)
print("3010: one-span comparison and small-cap contradiction strict")
