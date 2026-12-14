#!/usr/bin/env python3
"""Exact rational angle bracket for theorem 2881."""
from fractions import Fraction as F

def atan_box(x):
    z = sum((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(20))
    return z, z+x**41/F(41)

a, b = atan_box(F(1,5))
c, d = atan_box(F(1,239))
pi_lo, pi_hi = 16*a-4*d, 16*b-4*c

def tan_box(x):
    lo_s = x-x**3/6+x**5/120-x**7/5040
    hi_s = lo_s+x**7/5040
    lo_c = 1-x**2/2+x**4/24-x**6/720
    hi_c = lo_c+x**8/40320
    assert 0 < lo_c <= hi_c
    assert 0 < lo_s <= hi_s
    return lo_s/hi_c, hi_s/lo_c

lo,hi = F(539,500),F(1079,1000)
assert 0 < lo < hi < pi_lo/2
assert tan_box(lo)[1]-lo < pi_lo/4
assert tan_box(hi)[0]-hi > pi_hi/4
print("strict half-turn bracket: 1078/1000 < beta_* < 1079/1000")
print("strict full-turn bracket: 2156/1000 < 2 beta_* < 2158/1000")
