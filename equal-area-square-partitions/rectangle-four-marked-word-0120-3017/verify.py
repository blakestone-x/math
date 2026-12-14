#!/usr/bin/env python3
"""Exact comparisons for batch 3017. No search or floating-point arithmetic."""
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
check(R("2.237")**2 > 5 and R("1.733")**2 > 3)
r = R(13, 24)
check(R(3, 2)-ph/6-R("1.733")/4 > r > 1/pl)
check(4/pl < pl and 3-3*r == R(11, 8))
print("3017: 1/pi < 13/24 < W0/4")

# No span: upper bound on M and the two pocket endpoints.
check(3-3*r-pl/4 < R(".590"))
q = R(".2")
check(q < r and q < 4/ph)
check(pl*q > (q+R(".590"))**2)
check(2-4/pl > R(".590"))
# Both terms of (5): test the lower envelope at 0 and 0.2.
check(pl*r > R("1.304")**2 and 2-R("1.304") == R(".696"))
check((1+tl)*R("1.304") > R("3.145"))
check(pl*(r-q) > 1 and pl*q > R(".79")**2)
check(1+tl+2*R(".79")-q > R("3.145"))
print("3017: Q < 0.2; connector < 0.696; combined bound > 3.145")

# Localization of v by v+G(v), followed by the k=2 comparison.
check(R("1.145")-R(".590") == R(".555") > R(1, 2))
check(R(11, 8)+(th-1)*R(".696") < R("1.664"))
check(R(".97")**2 < 1-q*q)
Glo = R(".24") + R(1, 2) - R(1, 24) + q*R(".97")
check(Glo > R(".89") and R(".8")+Glo > R("1.664"))
check(R(11, 8) - R(".89") == R(".485"))
check(R("1.145")-2*R(".485") == R(".175") > R(".237")*R(".696"))
print("3017: G(0.8) > 0.89; no-span displacement bounds contradict")

# One span: endpoint minima for the one-wall face plus pockets.
check(2*pl*r > R("1.84")**2)
check(2*pl*r-2 > R(".84")**2)
check(2-2*r-pl/4 < R(".132"))
check(R(".132")+th-1 == R(".547") < R(".84"))
print("3017: one span forces both v > 0.84 and v < 0.547")
