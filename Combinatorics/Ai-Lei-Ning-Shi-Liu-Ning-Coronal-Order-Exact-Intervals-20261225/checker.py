#!/usr/bin/env python3
"""Exact rational check of coronal crossing construction and k=2 example."""
from fractions import Fraction as F
from math import prod, lcm
for k in range(1,31):
    roots=list(range(k+3,2*k+3))
    def P(x): return (-1)**k*prod(x-r for r in roots)
    poles=list(range(k+2))
    c=[F(P(i),prod(i-j for j in poles if i!=j)) for i in poles]
    assert sum(c)==0 and c[-1]>0
    L=lcm(*(F(c[i],i+1).denominator for i in poles))
    m=[int(L*c[i]/(i+1)) for i in poles]
    assert sum((i+1)*m[i] for i in poles)==0
    # Evaluate rational functions at roots and one sample per sign interval.
    pts=[F(k+1+roots[0],2)] + [F(roots[i]+roots[i+1],2) for i in range(k-1)] + [F(roots[-1]+1)]
    for r in roots:
        assert sum(F((i+1)*m[i],r-i) for i in poles)==0
    for j,x in enumerate(pts):
        val=sum(F((i+1)*m[i])/(x-i) for i in poles)
        assert val*((-1)**j)>0
    if k==2:
        assert m==[-20,20,-8,1]
        g=lambda x:sum(F((i+1)*m[i],1)/(x-i) for i in poles if m[i]>0)
        assert F(5)/g(5)==F(5,12) and F(6)/g(6)==F(9,14)
        assert 4*F(5)/g(5)==F(5,3) and 4*F(6)/g(6)==F(18,7)
print("PASS k=1..30 exact residue and sign checks, k=2 integer crossings")
