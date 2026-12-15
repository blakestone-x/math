#!/usr/bin/env python3
"""Rational visibility and marked-column margins, plus integer bound."""
from fractions import Fraction as Q
assert Q(433,250)**2<3
assert Q(433,500)-Q(51,1250)>Q(4,5)
assert Q(5,8)<Q(2,3) and Q(2,9)<Q(1,4)
profiles=[]
for n in (25,26):
    for R in range(8,n+1):
        for h in range(4,n+1):
            for B in range(1,h):
                for f in range(B):
                    for c in [0]+list(range(2,n+1)):
                        base=n-R-5*h+2-c+f
                        assert base-(R-4)<=-2
                        if base>0: profiles.append((n,R,h,B,f,c))
assert set(profiles)=={
    (26,8,4,2,1,0), (25,8,4,3,2,0), (26,8,4,3,1,0),
    (26,8,4,3,2,0), (26,9,4,3,2,0)}
print("PASS strict scalar margins, interior rebate count, and five former residual budgets")
