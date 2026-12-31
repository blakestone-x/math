#!/usr/bin/env python3
"""Exact weighted quantile and coordinate-max diagnostics; no floating point."""
from itertools import product
from random import Random
R=Random(20261231)
def in_orthant(x,t):return all(a<=b for a,b in zip(x,t))
def mass(P,W,t):return sum(w for p,w in zip(P,W) if in_orthant(p,t))
def check_grid(P,W,d,m,queries):
    total=sum(W); grids=[]
    for i in range(d):
        vals=sorted(set(p[i] for p in P));cdf=[sum(w for p,w in zip(P,W) if p[i]<=v) for v in vals]
        g=[min(vals)-1]
        for j in range(1,m+1):g.append(next(v for v,c in zip(vals,cdf) if m*c>=j*total))
        grids.append(g)
    cases=0;heavy=0
    for u in queries:
        levels=[]
        for i in range(d):
            c=sum(w for p,w in zip(P,W) if p[i]<=u[i]);j=m*c//total;q=grids[i][j]
            cq=sum(w for p,w in zip(P,W) if p[i]<=q)
            assert cq<=c and (c-cq)*m<=total
            if u[i]<q:assert c==cq==0
            levels.append(q)
        a=mass(P,W,u);b=mass(P,W,levels);assert b<=a and (a-b)*m<=d*total
        if a*m>=2*d*total:
            assert b>0;heavy+=1
            witness=next(p for p in P if in_orthant(p,levels))
            assert in_orthant(witness,u)
        cases+=1
    return cases,heavy
cases=heavy=0
P=[(0,0),(0,1),(1,0),(1,1)]
for W in product(range(1,4),repeat=len(P)):
    for m in range(4,11):
        a,b=check_grid(P,W,2,m,product(range(-1,3),repeat=2));cases+=a;heavy+=b
for d in range(1,7):
    for _ in range(150):
        P=[tuple(R.randrange(-3,4) for _ in range(d)) for __ in range(R.randrange(1,15))]
        W=[R.randrange(1,10) for p in P];m=R.randrange(2*d,8*d+1)
        Q=[tuple(R.randrange(-4,5) for _ in range(d)) for __ in range(100)]
        a,b=check_grid(P,W,d,m,Q);cases+=a;heavy+=b
max_cases=0
for d in range(1,7):
    for _ in range(500):
        P=[tuple(R.randrange(-3,4) for _ in range(d)) for __ in range(d+1)]
        a=tuple(max(p[i] for p in P) for i in range(d))
        witnesses={next(j for j,p in enumerate(P) if p[i]==a[i]) for i in range(d)}
        assert len(witnesses)<=d and tuple(max(P[j][i] for j in witnesses) for i in range(d))==a
        lo=tuple(R.randrange(-3,4) for _ in range(d));hi=tuple(R.randrange(-3,4) for _ in range(d))
        lo,hi=tuple(min(x,y) for x,y in zip(lo,hi)),tuple(max(x,y) for x,y in zip(lo,hi))
        mid=tuple(R.randrange(x,y+1) for x,y in zip(lo,hi));assert in_orthant(mid,hi)
        max_cases+=1
print(f'PASS quantile_queries={cases}; heavy={heavy}; witness_cases={max_cases}')
