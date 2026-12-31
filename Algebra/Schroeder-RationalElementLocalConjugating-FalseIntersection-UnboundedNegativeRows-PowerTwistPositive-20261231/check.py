#!/usr/bin/env python3
"""Exact finite checks for support-orbit formulas; not character-table enumeration."""
from itertools import combinations
from fractions import Fraction
from math import prod, gcd, lcm

def squarebit(k,p):
    assert k % p
    return 0 if pow(k % p,(p-1)//2,p)==1 else 1

def mass(P):
    return 2*prod((p-1)//2 for p in P)

def row_by_signatures(P, signatures):
    h=mass(P)
    row=Fraction(h)
    for r in range(1,len(P)+1):
        for S in combinations(P,r):
            if len({signatures[p] for p in S})==1:
                L=2*prod((p-1)//2 for p in S)
                assert h % L==0
                row += (-1)**r*(h//L)
    return row

P=[3,5,7,11]
H=mass(P)
assert H==60 and prod(P)*H==69300
E=lcm(prod(P),lcm(*(p-1 for p in P)))
assert E==4620 and all(gcd(k,E)==1 for k in [19,43])
signs={p:(squarebit(19,p),squarebit(43,p)) for p in P}
assert len(set(signs.values()))==4
r=H*(1-sum(Fraction(1,p-1) for p in P))
assert r==row_by_signatures(P,signs)==-1
print("RATIONAL/TWO-POWER:",prod(P)*H,H,signs,"row",r)
P=[3,5,7,13,17]
H=mass(P)
signs={p:(squarebit(-1,p),squarebit(2,p)) for p in P}
assert H==576 and prod(P)*H==13366080
r=row_by_signatures(P,signs)
blocks=[[p for p in P if signs[p]==s] for s in set(signs.values())]
total=sum(prod(Fraction(1)-Fraction(2,p-1) for p in B) for B in blocks)
assert total==Fraction(47,24)
assert r==Fraction(H,2)*(total-2)==-12
print("REAL/FROBENIUS 2-REGULAR:",prod(P)*H,H,signs,"block sum",total,"row",r)
print("PASS")
