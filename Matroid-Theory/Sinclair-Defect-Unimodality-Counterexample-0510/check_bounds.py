#!/usr/bin/env python3
"""Check the finite integer inequalities and construction parameters only.
The mathematical rank proof is in the manuscript; no giant matrix computed.
"""
from math import comb

r, m, blocks, unused = 9, 15, 46, 5
n = m + comb(m, r-1) + blocks*r + unused
assert r >= 3 and n >= r+1 and n == 6869
for k in (2, 3, 4):
    j = r-k
    assert j >= k+1 and n-j >= k and unused >= k+1
    d = k-1
    assert d <= min(r-1-d, r-(r-1-d))
    q = r-1-d
    assert q <= min(q+1, m-q-1)
lower2 = comb(m,7) + blocks*comb(r,1)
upper3 = comb(m,6) + comb(m,2) + blocks*comb(r,2)
lower4 = comb(m,5) + blocks*comb(r,3)
assert (lower2,upper3,lower4) == (6849,6766,6867)
assert lower2 > upper3 < lower4
print(f"rank={r}, n={n}, circuit_hyperplanes={comb(m,r-1)+blocks}")
print(f"delta2 >= {lower2}, delta3 <= {upper3}, delta4 >= {lower4}")
print("PASS: strict valley; analytic rank proof in manuscript.")
