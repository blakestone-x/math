#!/usr/bin/env python3
"""Rational constants used in the one-wall terminal pair exclusion (3070)."""
from fractions import Fraction as Q


def check(test):
    if not test:
        raise ArithmeticError("failed rational guard")


def atan_bounds(z):
    # Alternating arctangent series: six terms end with a negative term.
    lo = sum((-1)**j*z**(2*j+1)/(2*j+1) for j in range(6))
    return lo, lo+z**13/13


a, b = atan_bounds(Q(1, 5))
c, d = atan_bounds(Q(1, 239))
p, P = Q("3.14159"), Q("3.14160")
check(p < 16*a-4*d < 16*b-4*c < P)
root3, upper3 = Q("1.7320"), Q("1.7321")
check(0 < root3**2 < 3 < upper3**2)
check(P/3-root3/2 < Q(".182"))
k2lo, k2hi = 4*p/3-upper3, 4*P/3-root3
check(0 < k2lo < k2hi < Q("2.46"))
check(root3/2 > Q(".5"))
check(p/3-1 > Q(".047"))
check(1-Q(".182")*k2hi > 0)
check(Q(".047") > Q(".182")/4)
print("Height exclusion and all strict polynomial coefficient guards: pass.")

# Algebraic checks for the angular and reflection estimates.
# 1 - v + v^2 = (3 + (sqrt(3)*cot(theta))^2)/4,
# where v = (1 + sqrt(3)*cot(theta))/2.
# Compare coefficients in w = sqrt(3)*cot(theta).
check([1-Q(1, 2)+Q(1, 4), -Q(1, 2)+Q(2, 4), Q(1, 4)]
      == [Q(3, 4), 0, Q(1, 4)])
check(Q(3, 2)**2*2 > 2**2)  # sqrt(2)+1/sqrt(2)=3*sqrt(2)/2
print("Adjacent-wall pressure identity and strict reflection factor: pass.")
