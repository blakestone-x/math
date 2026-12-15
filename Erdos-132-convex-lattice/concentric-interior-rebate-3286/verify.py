#!/usr/bin/env python3
"""Exact rational scale and original integer population checks."""
from fractions import Fraction as Q
assert Q(49,51)**2>Q(1,2)
rows=[]
for n in (25,26):
    for R in range(8,n+1):
        for L in range(3,R+1):
            for M in range(L,R+1):
                e=n-R-L-M-6
                if e<0: continue
                saved=sum(i-4 for i in (R,L,M) if i>=6)
                if e>saved: rows.append((n,R,L,M,e))
assert rows==[(25,8,3,3,5),(26,8,3,3,6),(26,8,3,4,5)]
assert [e-(R-4) for _,R,_,_,e in rows]==[1,2,1]
print("PASS strict scale and three residual original saturated profiles")
