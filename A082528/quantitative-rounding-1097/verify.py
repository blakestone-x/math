"""Exact comparisons for time-shifted barriers; not inputs to the proof."""
from fractions import Fraction as Q
from math import ceil, floor

def exact_update(y, i, a, b):
    target = y**b * i**a
    den = (i-1)**a
    lo, hi = y-1, 2*y
    while den * hi**b < target:
        hi *= 2
    while hi-lo > 1:
        z = (hi+lo)//2
        if den*z**b >= target:
            hi = z
        else:
            lo = z
    return hi

def phase_values(p, K, Z, points):
    T, Y = Q(K), Q(Z)
    q = floor(p * Y / T) + 1
    for t in points:
        while True:
            cut = p * (Y+q*T) / ((p+1)*q)
            assert 0 < cut < T
            if t >= cut:
                yield Y+q*(T-t)
                break
            Y += q*(T-cut)
            assert p*Y == q*cut
            T, q = cut, q+1

total = 0
for a,b in ((1,2),(1,1),(3,2),(2,1),(3,1),(5,1)):
    p = Q(a,b)
    C = a+3
    this = 0
    for k in (32,64,128,512):
        lo = ceil(Q(4*k,5))
        indices = range(k,lo-1,-1)
        for M in (1,k//2,k,ceil(k/p),2*k):
            lows = phase_values(p,k+C,M-1,[i+C for i in indices])
            highs = phase_values(p,k-C,M,[i-C for i in indices])
            y = M
            for i, lower, upper in zip(indices,lows,highs,strict=True):
                assert lower+1 <= y <= upper, (a,b,k,M,i)
                this += 2
                if i != lo:
                    y = exact_update(y,i,a,b)
    total += this
    print(f'p={p}: {this} exact barrier comparisons')
assert total == 8940
print(f'PASS {total} exact barrier comparisons (including terminal equalities)')
