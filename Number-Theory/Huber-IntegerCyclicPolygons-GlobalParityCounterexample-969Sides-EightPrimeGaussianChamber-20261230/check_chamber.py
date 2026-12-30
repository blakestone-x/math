#!/usr/bin/env python3
"""Exact arithmetic only: Gaussian chamber certificate for odd maximum 969."""
from itertools import product
Q = 100_000_000
A = (1952730,82637850,12744542,3687169,57888015,15123453,20341940,62243416)
L = (969,18,801,123,36,560,146,196,603)

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

rows = [
    (117, (-1,-1,0,1,-1,1,1,1,0)),
    (107, (-1,1,1,-1,1,-1,0,1,1)),
    (90, (-1,1,1,1,1,-1,1,-1,1)),
    (149, (0,-1,0,1,0,-1,-1,0,1)),
    (121, (0,0,1,0,0,0,0,-1,-1)),
    (2, (0,1,-1,0,-1,1,-1,-1,1)),
    (67, (0,1,0,1,-1,-1,-1,0,1)),
    (11, (1,0,-1,-1,-1,-1,1,-1,1)),
    (305, (1,0,-1,-1,0,1,0,0,-1)),
]
V = set()
clearances = []
weights = []
for k in product((-1,0,1), repeat=8):
    if not any(k):
        continue
    q,r = divmod(dot(A,k),Q)
    assert 0 < r < Q
    v = (-q,*k)
    V.add(v)
    clearances.append(min(r,Q-r))
    weights.append(dot(L,v))
assert len(V) == 6560
assert min(clearances) == 23760
assert 8*Q < 1_000_000*min(clearances)  # chamber coordinate radius 10^-6
assert min(weights) == 2
assert all(m>0 and v in V and dot(L,v)==2 for m,v in rows)
assert sum(m for m,v in rows) == 969
sums = tuple(sum(m*v[j] for m,v in rows) for j in range(9))
assert sums == (2,0,0,0,0,0,0,0,0)
print("Gaussian signed vectors:",len(V))
print("Minimum remainder clearance:",min(clearances))
print("Minimum dual weight:",min(weights))
print("Primal multiplicity:",sum(m for m,v in rows))
print("Primal vector sum:",sums)
print("PASS: prime-phase chamber exact Gaussian maximum 969")
