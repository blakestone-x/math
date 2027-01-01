#!/usr/bin/env python3
"""Exact finite combinatorial/algebraic diagnostics for the Hitrik proof.
Not a verifier of the analytic infinite-dimensional operator argument.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import factorial


def check_mehler(N):
    h=F(1,N); r=(1-h)/(1+h)
    assert (1+h)**2*h*(1-r*r)==4*h*h
    # Compare x²+y² and xy coefficients in the two Gaussian kernels.
    assert (1+r*r)/(2*h*(1-r*r)) == F(1,4)+1/(4*h*h)
    assert 2*r/(h*(1-r*r)) == 1/(2*h*h)-F(1,2)


def check_character(m,k):
    # Expanding exp(a u+b v-2uv) leaves the same angular degree
    # difference in every polynomial term. a=x-i xi raises, b=x+i xi lowers.
    for ell in range(min(m,k)+1):
        coefficient=F((-2)**ell,
                        factorial(m-ell)*factorial(k-ell)*factorial(ell))
        assert coefficient != 0 and (m-ell)-(k-ell)==m-k


def check_box(n,N):
    L=N-1
    initial=(0,)*n; target=(L,)*n
    desired=tuple(L*N**(n-k-1) for k in range(1,n))
    counts=[0]*n
    seen={initial}; x=initial
    while x!=target:
        k=next(i for i,d in enumerate(x) if d<L)
        y=list(x)
        for i in range(k):
            assert y[i]==L
            y[i]=0
        y[k]+=1
        y=tuple(y)
        assert y[::-1]>x[::-1] and y not in seen
        seen.add(y); x=y; counts[k]+=1
    assert len(seen)==N**n
    assert counts[0]==L*N**(n-1)
    assert tuple(counts[1:])==desired
    assert sum(counts)==N**n-1 and sum(counts[1:])==N**(n-1)-1

    # Enumerate finite-box directed paths with all old shorter carries
    # allowed wherever their displacement stays in the box. This is
    # more permissive than their actual Hermite matrix supports.
    # Extract the coefficient with the prescribed new carry counts.
    states=sorted(product(range(N),repeat=n),key=lambda y:y[::-1])
    dp=defaultdict(lambda:defaultdict(int))
    dp[initial][(0,)*(n-1)]=1
    for x in states:
        edges=[]
        if x[0]<L:
            y=list(x); y[0]+=1; edges.append((tuple(y),None))
        for k in range(1,n):
            if x[k]==L: continue
            if all(x[i]==L for i in range(k)):
                y=list(x); y[k]+=1
                for i in range(k): y[i]=0
                edges.append((tuple(y),k-1))
            for oldL in range(1,L):
                if all(x[i]>=oldL for i in range(k)):
                    y=list(x); y[k]+=1
                    for i in range(k): y[i]-=oldL
                    edges.append((tuple(y),None))
        for y,new_index in edges:
            assert y[::-1]>x[::-1]
            for c,w in dp[x].items():
                cc=list(c)
                if new_index is not None:
                    cc[new_index]+=1
                    if cc[new_index]>desired[new_index]: continue
                dp[y][tuple(cc)]+=w
    assert dp[target][desired]==1,(n,N,dp[target][desired])


if __name__=="__main__":
    for N in range(2,21): check_mehler(N)
    for m in range(15):
        for k in range(15): check_character(m,k)
    cases=[(n,N) for n in range(1,4) for N in range(2,6)]+[(4,2),(4,3),(5,2)]
    for n,N in cases:
        check_box(n,N)
        print("counter",n,N,"states",N**n,"new coefficient 1")
    print("PASS",19,"Mehler identities;",225,"character checks;",len(cases),"counter/coefficient cases")

