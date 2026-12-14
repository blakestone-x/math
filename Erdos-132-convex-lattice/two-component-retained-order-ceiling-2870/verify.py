#!/usr/bin/env python3
"""Exact rational endpoint and retained-order checks for 2870 (no numerical solver)."""
from fractions import Fraction as Q
from math import isqrt

d0 = Q(106731, 100000)
sqrt3_lower = Q(34641, 20000)
c0 = Q(251127, 10**6)
psi0 = Q(35704, 100000)
gamma0 = Q(64, 125)
pi_upper = Q(22, 7)

def cos_lower(x):
    assert 0 <= x <= 1
    return 1 - x*x/2 + x**4/24 - x**6/720

assert sqrt3_lower > 0 and sqrt3_lower**2 < 3
assert 1 + sqrt3_lower/13 + Q(1, 169) > d0**2
assert c0 > 0 and c0**2 < 1 - 1/d0
assert cos_lower(psi0) > 1/d0
assert cos_lower(gamma0) > (3-d0**2)/(2*d0)
print("radial floor, positive square root, and two alternating cosine bounds: exact")

denom = 10**7
def turns(t):
    r = t - 2
    return 2*c0*Q(isqrt((r//2)*((r+1)//2)*denom**2), denom)

def base(q):
    return 2*((2-q)*psi0 + q*gamma0)

def lower(t1, t2, q):
    return turns(t1) + turns(t2) + base(q)

expect_max = [8, 7, 6]
expect_pairs = [[(4,4),(4,5),(4,6),(5,5)], [(4,4),(4,5)], [(4,4)]]
for q in range(3):
    max_t = expect_max[q]
    assert lower(max_t+1, 2, q) > pi_upper
    assert lower(max_t, 2, q) <= pi_upper
    opts = [(a,b) for a in range(4,max_t+1) for b in range(a,max_t+1)
            if lower(a,b,q) <= pi_upper]
    assert opts == expect_pairs[q]
    print(q, "occupied: maximum retained order", max_t, "both nonstars", opts)

margin = lower(5, 6, 0) - pi_upper
assert margin > Q(1,10000)
print("vacant (5,6) certified surplus over 22/7 exceeds 1/10000:", margin)
