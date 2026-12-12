#!/usr/bin/env python3
from math import comb
from fractions import Fraction

def v2(x):
    assert x > 0
    return (x & -x).bit_length() - 1

N = 8192
a = [0] * (N + 1)
local = 0
for d in range(1, N + 1):
    p, q = 0, 1
    for j in range(1, N // d + 1):
        c, rem = divmod(2*d*q+(j-2)*p, j)
        assert not rem
        p, q = q, c
        if (d+j) % 2 == 0:
            a[d*j] += 2*c
        if d % 2 == j % 2 == 0:
            assert v2(c) == 2*v2(d)+v2(j), (d,j)
            if max(d,j) <= 80:
                u,v = d//2,j//2
                vals = []
                for r in range(1,min(u,v)+1):
                    vals.append(Fraction(d * 16**r * comb(u+r-1,2*r-1)
                                         * comb(v+r-1,2*r-1), 4*r))
                assert sum(vals) == c, (d,j)
                local += 1

sigma = [0] * (N+1)
for d in range(1,N+1,2):
    for j in range(d,N+1,2*d):
        sigma[j] += d
for n in range(4,N+1,4):
    b = v2(n)
    assert v2(a[n]) == b+2+v2(sigma[n>>b]), n
print(f"Local kernel identity: {local} recurrence coefficients.")
print("Exact valuation: all 2048 multiples of four up to 8192.")
