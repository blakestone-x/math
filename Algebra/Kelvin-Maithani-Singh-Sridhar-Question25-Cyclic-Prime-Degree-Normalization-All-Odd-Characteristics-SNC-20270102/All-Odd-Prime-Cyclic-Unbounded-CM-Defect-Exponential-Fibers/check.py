#!/usr/bin/env python3
"""Exact polynomial diagnostics for the full coefficient-filtration theorem."""
import sympy as s
from itertools import product
from math import comb
count=0
for p,r,ds in [(3,3,range(2,3)),(5,2,range(2,5)),(7,2,range(2,7))]:
    X=s.symbols(f"x1:{r+1}");Y=s.symbols(f"y1:{r+1}");Z=s.symbols(f"z1:{r+1}")
    T=s.Symbol("T"); V=(*X,*Y,*Z)
    Pi=[X[i]**p-X[i]*Y[i]**(p-1) for i in range(r)]
    Yi=[s.prod(Y[j] for j in range(r) if j!=i) for i in range(r)]
    Po=[s.prod(Pi[j] for j in range(r) if j!=i) for i in range(r)]
    Tnum=[Z[i]*Yi[i] for i in range(r)]
    def poly(expr): return s.Poly(expr,*V,modulus=p)
    def divisible(expr,i,m):
        return all(exps[r+i]>=m for exps,c in poly(expr).terms() if c)
    for d in ds:
        for exponents in product(range(d),repeat=r):
            # exponents_i counts x_i choices, remaining factors y_i.
            D=s.prod(X[i]**exponents[i]*Y[i]**(d-1-exponents[i]) for i in range(r))
            Q=[]
            for h in range(d-1):
                factors=[X[i] if h<exponents[i] else Y[i] for i in range(r)]
                Dh=s.prod(factors)
                Qh=Dh*T-sum(Tnum[i]*s.prod(factors[j] for j in range(r) if j!=i)
                             for i in range(r) if h<exponents[i])
                Q.append(Qh)
            G=s.Poly(d*s.prod(Q),T)
            # coefficient A_j of formal antiderivative, exact modulo p.
            A=[0]+[poly(G.nth(j-1)*pow(j,-1,p)).as_expr() for j in range(1,d+1)]
            assert poly(A[-1]-D).is_zero;count+=1
            targets=[]
            for i in range(r):
                # x_i^(d-j) clears each T shift denominator in the derivative coefficients.
                for j in range(1,d+1):
                    num=sum(comb(l,j)*A[l]*Tnum[i]**(l-j)*X[i]**(d-l)
                            for l in range(j,d+1))
                    assert divisible(num,i,d-j);count+=1
                Gi=-Po[i]*sum(A[l]*Tnum[i]**l*X[i]**(p-l) for l in range(1,d+1))
                targets.append(Gi)
            for i in range(r):
                for j in range(i+1,r):
                    assert all(exps[r+i]>=d-1 or exps[r+j]>=d-1
                               for exps,c in poly(targets[i]-targets[j]).terms() if c)
                    count+=1
for p in s.primerange(3,40):
    for r in range(1,21):
        B=[1+sum(d**r for d in range(1,p))]
        B += [comb(r,j)*sum((d-1)**j*d**(r-j) for d in range(2,p))
              for j in range(1,r+1)]
        assert sum((-1)**j*b for j,b in enumerate(B))==p;count+=1
        assert B[-1]>0 and 2*(p*r+r-1)-(p*r+(r-1)*(p-1))==3*r+p-3;count+=1
print(f"PASS: {count} exact checks; polynomial lifts and pairwise glue for p=3,5,7 and all listed monomial generators; arbitrary-range rank and weight identities tested on finite grid.")

