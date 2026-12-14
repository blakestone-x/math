#!/usr/bin/env python3
"""Rational constant checks; no optimization or sampling of partitions."""
from fractions import Fraction as R


def check(condition):
    if not condition:
        raise ArithmeticError("endpoint check failed")


def atan(d):
    # arctan(1/d), after a negative term and the next positive one.
    lo = sum(R((-1)**i, (2*i+1)*d**(2*i+1)) for i in range(10))
    return lo, lo + R(1, 21*d**21)


a, b = atan(5)
c, e = atan(239)
pi0, pi1 = R("3.1415926"), R("3.1415927")
check(pi0 < 16*a-4*e < 16*b-4*c < pi1)  # Machin identity
s0, s1 = R("1.7320508"), R("1.7320509")
check(0 < s0 < s1 and s0*s0 < 3 < s1*s1)
check(pi0 > 2 and R(3, 4) < s0/2 and R(1, 2) < s0/2)
check(R("3.87")**2 < 15)
check(1/R("3.87") + pi1/3 < R(3, 2))
check(7 > 2**2)  # 1 - sqrt(7)/4 < 1/2
g0, g1 = pi0/6 + s0/4, pi1/6 + s1/4
C0, C1 = 5*s0/12 - pi1/6, 5*s1/12 - pi0/6
check(0 < g0 < g1 < 1 and 0 < C0 < C1)
check(2-4*R(1,4)-R(1,4)**2 > 0)
check(R(1,4)*R(3,4)/(2+R(1,4)) == R(1,12))
print("Seam and flank endpoints: positive in d=1 and d=2.")
for d, lower, upper in ((1, R(1,10), R(11,100)),
                        (2, R(3,20), R(4,25))):
    Tlo, Thi = 1+d*(1-g1), 1+d*(1-g0)
    check(1 < Tlo < Thi)
    # T/(T+d*C) is increasing in T and decreasing in C.
    lo = d/(4*s1)*(Tlo/(Tlo+d*C1))**2
    hi = d/(4*s0)*(Thi/(Thi+d*C0))**2
    check(lower < lo < hi < upper)
    check(Thi + hi < 4/pi1)
    print("d =", d, ":", lower, "< Gamma <", upper, "; T0 + Gamma < 4/pi.")
