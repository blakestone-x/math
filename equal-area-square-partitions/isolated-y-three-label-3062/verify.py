#!/usr/bin/env python3
"""Rational constants used in the three-label isolated Y theorem (3062)."""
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
check(4-2*p*root3/3 < Q(".38"))
check((upper3/2-p/6)/(3*root3/8) < Q(".53"))
check(Q(".38")+2*Q(".182")/root3 < 1)
print("Corner-Y derivative constants: pass.")

# K^2, cap fit, alternate two-quarter comparison.
k, K = 4*p/3-upper3, 4*P/3-root3
check(upper3 < k < K < Q("2.46") < Q("3.14") < p)
check(P < 2*k)
# (2 sqrt(pi) - sqrt(K^2)) / sqrt(2 K^2) < 1 follows
# from 4 pi < (3 + 2 sqrt(2)) K^2.
check(Q("1.414")**2 < 2)
check(4*P < (3+2*Q("1.414"))*k)
print("Global cap comparison, including small second area: pass.")

# In the contradiction use q >= pi/2 > 1.57 and K^2 < 2.46.
P0, k0 = Q("3.14"), Q("2.46")
check(1-Q(".182")*k0 > 0)
check(P0-k0/2 > 0)
check((1-k0/P0)*(P0/2)**2-Q(".182")*k0/4 > 0)
print("Spanning Y plus a quarter: all three coefficients strictly positive.")
