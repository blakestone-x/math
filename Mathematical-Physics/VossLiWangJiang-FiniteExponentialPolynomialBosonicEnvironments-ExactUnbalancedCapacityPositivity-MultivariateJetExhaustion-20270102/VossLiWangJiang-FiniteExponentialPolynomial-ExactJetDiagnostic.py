#!/usr/bin/env python3
"""Exact rational polynomial-jet exhaustion and selected full support checks."""
from fractions import Fraction as F
from itertools import product
from math import comb, prod
from collections import defaultdict, deque

def binom(n,j): return comb(n,j) if 0<=j<=n else 0
def polcoef(n,m,k,T,R):
    # Independent direct convolution: coeff z^(n+m-k) w^k.
    return sum((F(binom(n,j)*binom(m,k-j))*T**(n-j+k-j)*(-R)**j*R**(m-k+j)
                for j in range(max(0,k-m),min(n,k)+1)),F(0))
def close(P,targets):
    mu=max(P)
    Fset=set(targets); q=deque(targets)
    while q:
        v=q.popleft()
        for eta in P:
            x=tuple(a+b-c for a,b,c in zip(v,eta,mu))
            if min(x)>=0 and x not in Fset:
                assert x<v  # lex order
                Fset.add(x); q.append(x)
    return Fset

def choose(Ps,Fset,T,R):
    d=len(next(iter(Ps[0])))
    n=[]
    for i in range(d):
        m=max(v[i] for v in Fset)
        while not all(polcoef(m,max(P)[i],v[i],T,R) for P in Ps for v in Fset):
            m+=1
        n.append(m)
    return tuple(n)

def row(P,n,zdeg,T,R):
    out=defaultdict(F)
    for eta,p in P.items():
        v=tuple(a+b-c for a,b,c in zip(n,eta,zdeg))
        if min(v)<0: continue
        out[v]+=p*prod(polcoef(a,b,c,T,R) for a,b,c in zip(n,eta,v))
    return {v:c for v,c in out.items() if c}

def basis(rows):
    piv={}
    for x in rows:
        x={j:F(v) for j,v in x.items() if v}
        while x:
            k=min(x); v=x[k]
            if k not in piv:
                piv[k]={j:y/v for j,y in x.items()}; break
            for j,y in piv[k].items():
                t=x.get(j,F(0))-v*y
                if t:x[j]=t
                elif j in x: del x[j]
    return piv
def contains(piv,k):
    x={k:F(1)}
    while x:
        k=min(x);v=x[k]
        if k not in piv:return False
        for j,y in piv[k].items():
            t=x.get(j,F(0))-v*y
            if t:x[j]=t
            elif j in x:del x[j]
    return True

examples=[
 [{(0,):2,(1,):-1,(3,):4},{(0,):1,(2,):2}],
 [{(2,0):1,(1,3):-2,(0,4):3,(0,0):1},{(0,2):-1,(1,1):2,(2,0):3}],
 [{(1,0,0):1,(0,2,0):2,(0,1,3):3,(0,0,5):1},{(0,1,1):1,(0,0,2):2}]
]
count=0
for T,R in [(F(3,5),F(4,5)),(F(4,5),F(3,5)),(F(5,13),F(12,13)),(F(12,13),F(5,13))]:
    for Ps in examples:
        d=len(next(iter(Ps[0])))
        targets={x for x in product(range(3),repeat=d) if sum(x)<=3}
        Fset=set().union(*(close(P,targets) for P in Ps))
        # Ensure simultaneous closure (extra elements for a different P may
        # introduce new downward exponents; iterate to stability).
        while True:
            new=Fset|set().union(*(close(P,Fset) for P in Ps))
            if new==Fset:break
            Fset=new
        n=choose(Ps,Fset,T,R)
        for P in Ps:
            mu=max(P);rows=[]
            for v in sorted(Fset):
                a=tuple(x+y-z for x,y,z in zip(n,mu,v))
                q=row(P,n,a,T,R)
                assert q.get(v,F(0))!=0
                assert all(u==v or u<v for u in q)
                assert set(q)<=Fset
                rows.append(q)
            piv=basis(rows)
            assert all(contains(piv,v) for v in Fset)
            count+=1

# Full one-use label-and-jet support at two distinct real centers, exact
# rational amplitudes. No approximate coherent-state orthogonality.
full=0
for T,R in [(F(3,5),F(4,5)),(F(4,5),F(3,5)),(F(5,13),F(12,13))]:
    k=(T/R)**2;Ps={0:{(0,):2,(1,):1},1:{(0,):-1,(3,):2}}
    targets={(j,) for j in range(4)}
    n=choose(list(Ps.values()),targets,T,R)[0]
    rows=defaultdict(lambda:defaultdict(F))
    probe=defaultdict(lambda:defaultdict(F))
    for a,P in Ps.items():
        for delta in [-1,0,1]:
            N=0 if delta==0 else n
            B=F(a)+k*delta;Cen=F(a)-delta
            for u in range(N+max(P)[0]+1):
                q=row(P,(N,),(u,),T,R)
                for v,c in q.items():
                    rows[(B,u)][(Cen,v[0])]+=c*(1 if delta==0 else F(2*delta))
                    if delta==0:probe[(B,u)][(Cen,v[0])]+=c
    for rr in [rows,probe]:
        for B in list(rr):
            rr[B]={C:c for C,c in rr[B].items() if c}
            if not rr[B]:del rr[B]
    rbase=basis(rows.values())
    cols=defaultdict(dict);pcols=defaultdict(dict)
    for B,D in rows.items():
        for C,c in D.items():cols[C][B]=c
    for B,D in probe.items():
        for C,c in D.items():pcols[C][B]=c
    cbase=basis(cols.values())
    def insp(piv,v):
        x=dict(v)
        while x:
            k=min(x);q=x[k]
            if k not in piv:return False
            for j,y in piv[k].items():
                t=x.get(j,F(0))-q*y
                if t:x[j]=t
                elif j in x:del x[j]
        return True
    assert all(insp(rbase,v) for v in probe.values())
    assert any(not insp(cbase,v) for v in pcols.values())
    full+=1

print("PASS",count,"exact polynomial-family exhaustion cases and",full,"full one-use dressed support cases")
