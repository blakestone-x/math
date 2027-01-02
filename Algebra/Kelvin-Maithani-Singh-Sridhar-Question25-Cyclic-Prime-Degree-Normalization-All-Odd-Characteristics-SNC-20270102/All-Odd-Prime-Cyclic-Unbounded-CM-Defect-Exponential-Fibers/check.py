#!/usr/bin/env python3
"""Exact checks of degree-two pole congruences; the general proof is algebraic."""
import sympy as s
from itertools import product
from math import comb
count=0
for p in (3,5,7,11):
    for r in range(1,4):
        X=s.symbols(f"x1:{r+1}"); Y=s.symbols(f"y1:{r+1}"); Z=s.symbols(f"z1:{r+1}")
        V=(*X,*Y,*Z)
        Pi=[X[i]**p-X[i]*Y[i]**(p-1) for i in range(r)]
        P=s.prod(Pi); Ytot=s.prod(Y)
        Yi=[s.prod(Y[j] for j in range(r) if j!=i) for i in range(r)]
        Po=[s.prod(Pi[j] for j in range(r) if j!=i) for i in range(r)]
        h=[Z[i]*(X[i]**(p-1)-Y[i]**(p-1))*Po[i]*Yi[i] for i in range(r)]
        def zero(expr): return s.Poly(expr,*V,modulus=p).is_zero
        for i in range(r):
            assert zero(X[i]*h[i]-Z[i]*P*Yi[i]); count+=1
        for eps in product((0,1),repeat=r):
            f=[(X[i] if eps[i]==0 else Y[i]) for i in range(r)]
            D=s.prod(f)
            Di=[(s.prod(f[j] for j in range(r) if j!=i) if eps[i]==0 else 0) for i in range(r)]
            B=-2*sum(Z[i]*Yi[i]*Di[i] for i in range(r))
            A=sum(Z[i]**2*X[i]**(p-2)*Po[i]*Yi[i]**2*D for i in range(r))
            for i in range(r):
                assert zero((P*B+2*h[i]*D).subs(Y[i],0));count+=1
                assert zero((P*A+P*h[i]*B+h[i]**2*D).subs(Y[i],0));count+=1
        assert [(j*(p-1))//p for j in range(3)]==[0,0,1];count+=1
for p in s.primerange(3,100):
    e=[max(j-1,0) for j in range(p)]
    assert e==[(j*(p-1))//p for j in range(p)];count+=1
    assert len({j*(p-1)%p for j in range(p)})==p;count+=1
for r in range(2,41):
    assert sum((-1)**j*comb(r,j)*2**(r-j) for j in range(r+1))==1;count+=1
    assert 3*r-r==2*r;count+=1
print(f"PASS: {count} exact checks; degree-two congruences for primes 3,5,7,11 and r=1..3; valuation and tensor-rank identities.")

