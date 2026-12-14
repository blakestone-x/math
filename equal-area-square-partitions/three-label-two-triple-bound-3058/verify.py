#!/usr/bin/env python3
"""Rational constants used in the unrestricted three-label bound (3058)."""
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
root3, root89 = Q("1.7320"), Q("9.4339")
check(0 < root3**2 < 3 and 0 < root89**2 < 89)
check(p > 3 and (4/p)**2 < 2 and 6*P < 12*root3)
print("Largest-label floor, quarter separation and two-triple bound: pass.")
check(Q(8, 5)**2 == Q(64, 25))
check(2+Q(8, 5) == Q(18, 5) and 1+Q(8, 5)**2 == Q(89, 25))
check(root89 < 18 and P*(((18-root89)/5)**2 + 1 + 1/(p-1)) < 8*root3)
print("Small-mass comparability guard n/m <= 64/25: pass.")
