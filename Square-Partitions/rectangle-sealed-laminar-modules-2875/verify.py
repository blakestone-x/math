#!/usr/bin/env python3
"""Optional exact checks for theorem 2875. No external data or packages."""
from fractions import Fraction as F
from math import isqrt

g = ((-F(1,16), F(1,16)), (F(1,64), -F(1,64)))
length = (F(7,5), F(3,5))
parent = (-1, 0)
weight = tuple(length[j] - sum(length[h] for h in range(2)
                               if parent[h] == j) for j in range(2))
assert weight == (F(4,5), F(3,5))
direction = (F(1), F(5))
def val(xs, j, exterior):
    return exterior if parent[j] == -1 else xs[parent[j]]
for sign in (-1, 1):
    t = tuple(sign*x/1000 for x in direction)
    assert all(sum((t[j]-val(t,j,0))*g[j][i] for j in range(2)) == 0
               for i in range(2))
print("nested two-label ledger: both exact volume differences zero")

s = (F(1001,1000), F(1005,1000))
L = sum((s[j]-val(s,j,1))*length[j] for j in range(2))
assert L == sum((s[j]-1)*weight[j] for j in range(2))
print("parent-corrected perimeter identity:", L)

S = 1000000000
def sqrt_upper(x):
    v = isqrt((x.numerator*S*S)//x.denominator)
    lo, hi = F(v,S), F(v+1,S)
    assert lo*lo <= x < hi*hi
    return hi
upper = sum(weight[j]*(sqrt_upper(1+direction[j]/1000)
                      + sqrt_upper(1-direction[j]/1000) - 2)
            for j in range(2))
assert upper < 0
print("two-sided change bounded above by", upper)
