#!/usr/bin/env python3
"""Exact polynomial congruences and degree checks; not the proof for arbitrary r."""
import sympy as s
from itertools import product
from math import comb
count=0
for r in range(1,5):
    X=s.symbols(f"x1:{r+1}"); Yv=s.symbols(f"y1:{r+1}"); Z=s.symbols(f"z1:{r+1}")
    V=(*X,*Yv,*Z)
    Pi=[X[i]**3-X[i]*Yv[i]**2 for i in range(r)]
    P=s.prod(Pi); Y=s.prod(Yv)
    Yi=[s.prod(Yv[j] for j in range(r) if j!=i) for i in range(r)]
    Po=[s.prod(Pi[j] for j in range(r) if j!=i) for i in range(r)]
    h=[Z[i]*(X[i]**2-Yv[i]**2)*Po[i]*Yi[i] for i in range(r)]
    def zero(expr): return s.Poly(expr,*V,modulus=3).is_zero
    lifts={}
    for eps in product((0,1),repeat=r):
        factors=[(X[i] if eps[i]==0 else Yv[i]) for i in range(r)]
        D=s.prod(factors)
        Di=[(s.prod(factors[j] for j in range(r) if j!=i) if eps[i]==0 else 0) for i in range(r)]
        B=-2*sum(Z[i]*Yi[i]*Di[i] for i in range(r))
        A=sum(Z[i]**2*X[i]*Po[i]*Yi[i]**2*D for i in range(r))
        lifts[eps]=(A,B,D)
        for i in range(r):
            assert zero((P*B+2*h[i]*D).subs(Yv[i],0));count+=1
            assert zero((P*A+P*h[i]*B+h[i]**2*D).subs(Yv[i],0));count+=1
    for eps in lifts:
        for i in range(r):
            if eps[i]!=0: continue
            ep=list(eps);ep[i]=1;ep=tuple(ep)
            A0,B0,D0=lifts[eps];A1,B1,D1=lifts[ep]
            Dprime=s.cancel(D0/X[i])
            assert zero(X[i]*A1-Yv[i]*A0);count+=1
            assert zero(X[i]*D1-Yv[i]*D0);count+=1
            assert zero(X[i]*B1-Yv[i]*B0-2*Z[i]*Dprime*Y);count+=1
for r in range(1,41):
    pd=r; d=4*r-1
    betti=[2+2**r]+[comb(r,j)*2**(r-j) for j in range(1,r+1)]
    assert sum((-1)**j*b for j,b in enumerate(betti))==3;count+=1
    assert betti[-1]==1 and len(betti)==r+1;count+=1
    assert 3*r-pd==2*r and 3*r-2*r==r;count+=1
    assert 12*r-3==3*d and 12*r-1==3*d+2;count+=1
    assert (r-1)+d==5*r-2 and -3*r+2*d==5*r-2;count+=1
    assert 2*d-(5*r-2)==3*r>0;count+=1
print(f"PASS: {count} exact checks; polynomial congruences and lifted syzygies for r=1..4; Betti and formal-degree identities for r=1..40.")

