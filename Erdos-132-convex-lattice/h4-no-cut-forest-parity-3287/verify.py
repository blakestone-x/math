#!/usr/bin/env python3
"""Exact original roster and half-period parity checks."""
from itertools import product
rows=[]
for n in (25,26):
    for R in range(8,n+1):
        for L in range(3,R+1):
            for M in range(L,R+1):
                e=n-R-L-M-6
                if e>R-4: rows.append((n,R,L,M,e))
assert rows==[(25,8,3,3,5),(26,8,3,3,6),(26,8,3,4,5)]
assert min(j-i+1 for i in (0,1) for j in (6,7))==6
assert (1%2)!=(6%2)
for labels in product((0,1),repeat=4):
    # Jumps j connect component j to j+1 modulo four.
    # At bare component 0, the previous jump's local B endpoint is flipped.
    bare_different=labels[0] != (1-labels[3])
    for long_component in (1,2,3):
        stars=[i for i in (1,2,3) if i!=long_component]
        if bare_different and all(labels[i-1]==labels[i] for i in stars):
            assert labels[long_component-1]==labels[long_component]
print("PASS original residual roster, long-span population, and half-period parity")
