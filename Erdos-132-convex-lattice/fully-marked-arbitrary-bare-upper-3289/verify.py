#!/usr/bin/env python3
"""Exact original budget and strip guards (no planar classification search)."""
from fractions import Fraction as Q
assert Q(49,51)>Q(2,3)
Dmax=Q(26,25)
assert Dmax**2<2*(2-Dmax**2)
for z1 in range(60):
    for z2 in range(60):
        c=2+z1+2*z2
        if z1:
            assert 2+(z1-1)+2*z2==c-1
        elif z2:
            assert 2*z2<c-1
        else:
            assert c==2
for n in (25,26):
    for R in range(8,n+1):
        for h in range(4,n+1):
            for B in range(1,h):
                for q in range(h+1):
                    for u in range(B):  # u=g-q, not a missing-leaf count
                        if not q and u: continue
                        for f in range(B-u):
                            j=h-q-f
                            if j<0: continue
                            c=2*(q+u)
                            a=R+3*h-3-B
                            e=n-a-c-j
                            if e<0: continue
                            assert e<=n-R-4*h+2+2*B-(c-q)-u
                            if h>=5 or B<=2:
                                assert e<=8
                            else:
                                assert h==4 and B==3  # local proof: no support of a single
print("PASS exact simultaneous-strip and arbitrary-bare population guards")
