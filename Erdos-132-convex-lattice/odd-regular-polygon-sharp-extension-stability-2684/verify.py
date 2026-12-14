#!/usr/bin/env python3
"""Supplementary exact checks for 2684. Standard library; assertions required."""
from fractions import Fraction as Q
from itertools import combinations
from math import gcd, isqrt

if not __debug__:
    raise RuntimeError("Enable assertions")

# Clearing denominators in (6) gives polynomials of degree <= 12;
# the H division has degree <= 8. The 13 integer inputs suffice for both.
def H(w):
    return w**4 + 3*w**3 - w**2 - 6*w - 1

for w in range(2, 15):
    a = 1-Q(1,w*(w+2))
    b = 1-Q(1,w*w*(w*w-2))
    L, M = b-a*a+4*a-6, 2*a-4
    assert (L*L-L*M-a*M*M)*w**4*(w+2)**4*(w*w-2)**2 == \
        -4*(w+1)**5*(w**3-3*w+1)*H(w)
    assert H(w*w-2) == (w**4-3*w**3+5*w*w-12*w+29)*H(w) \
        -72*w**3-36*w**2+162*w+28
    assert 1+w*(w+2)*(w*w-w-1) == (w+1)*(w**3-3*w+1)
print("cleared identities: 13 inputs")

def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p)+1))

def witness(h, t, d, j):
    # A good reduction for the sharp examples. A collision can arise in
    # a bad reduction, so never use a failed modulus as a real obstruction.
    for k in range(1, 1000):
        p = k*h+1
        if not prime(p):
            continue
        for a in range(2,p):
            z = pow(a,k,p)
            if len({pow(z,i,p) for i in range(h)}) == h:
                break
        else:
            raise AssertionError("missing generator")
        w = [(pow(z,i,p)+pow(z,-i,p))%p for i in range(h)]
        x = (-w[h*j//d]) % p
        if x in (0,1,p-1):
            continue
        old = {(2-v)%p for v in w[1:]}
        spokes = {(1+x*x-x*v)%p for v in w}
        all_inner = {(x*x*v)%p for v in old}
        S = range(0,h,h//d)
        inner = {(x*x*(2-w[i]))%p for i in S if i}
        expected = x*x*(2-w[(2*h*j//d)%h])%p
        if len(old|spokes|inner) != h+t or 0 in old|spokes|all_inner:
            continue
        if (old|spokes)&all_inner != {expected}:
            continue
        if len({1,x*x%p}-(old|spokes|all_inner)) < 1:
            continue
        assert len(old&spokes)==2 and len(inner)==t+3
        assert expected in inner&old and len(S)==2*t+7
        return p
    raise AssertionError("no matching diagnostic reduction")

orders = []
for t in range(26):
    d = 2*t+7
    j = (d+1)//4
    assert 6*j>d>3*j and gcd(j,d)==1
    for h in (3*d,9*d):
        orders.append(witness(h,t,d,j))
print("sharp examples:",len(orders),"split reductions; largest prime",max(orders))

# Deleted vertices of one core. Check all subsets of the specified sizes
# and all placements of one extra ray, grouped by relative index.
checked = 0
for h in (13,15,17,19,21):
    m = h//2
    for r in range(m-5):
        for deleted in combinations(range(h),r):
            Y = set(range(h))-set(deleted)
            assert {(a-b)%h for a in Y for b in Y} == set(range(h))
            for k in range(h):
                traced = {min((a-k)%h,(k-a)%h) for a in Y}
                assert m+1-len(traced) <= (r+1)//2
                checked += 1
print("single-ray deletion tests:",checked)
print("all diagnostics passed")
