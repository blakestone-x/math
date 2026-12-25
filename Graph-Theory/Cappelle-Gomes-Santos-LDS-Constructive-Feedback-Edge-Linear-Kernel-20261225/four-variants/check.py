#!/usr/bin/env python3
from random import Random
from itertools import combinations
from collections import defaultdict,Counter
from math import inf

def random_edges(V,rng):return {frozenset(z) for z in combinations(V,2) if rng.randrange(2)}
def N(E,v):return {next(iter(z-{v})) for z in E if v in z}
def rows(e,V,E,B,C,X):
    A,er,H,R=C
    assert R<=X
    Q={}
    for v in V:
        W=N(E,v)|({v} if e else set())
        if v in B:W|=N(H,v)
        Q[v]=((W&X)|(A[v] if v in B else set()),v in X)
    for w,(L,D,sel) in er.items():Q[w]=(L|(D&X),sel)
    return Q
def compatible(h,Q):
    vals=[q for q,s in Q.values() if h or not s]
    return all(q for q,s in Q.values()) and len(vals)==len({frozenset(q) for q in vals})
def subsets(V):
    V=list(V)
    for m in range(1<<len(V)):yield {v for j,v in enumerate(V) if m>>j&1}
def random_context(B,rng):
    L=set(range(100,100+rng.randrange(6)))
    A={z:{l for l in L if rng.randrange(2)} for z in B}
    er={"x"+str(i):({l for l in L if rng.randrange(2)},{z for z in B if rng.randrange(2)},bool(rng.randrange(2))) for i in range(rng.randrange(9))}
    return A,er,random_edges(B,rng),{z for z in B if rng.randrange(2)}
def compress(B,C):
    A,er,H,R=C
    marked={frozenset()}|{frozenset(a) for a in A.values()}
    groups=defaultdict(Counter)
    for L,D,s in er.values():groups[frozenset(L)][(tuple(sorted(D)),s)]+=1
    rep={g:tuple(sorted((D,s,min(2,n)) for (D,s),n in groups[g].items())) for g in marked}
    seen=set()
    for g,c in groups.items():
        if g in marked:continue
        v=tuple(sorted((D,s,min(2,n)) for (D,s),n in c.items()))
        if v not in seen:rep[g]=v;seen.add(v)
    labels={g:({1000+i} if g else set()) for i,g in enumerate(rep)}
    A1={z:labels[frozenset(a)] for z,a in A.items()};er1={}
    for g,vec in rep.items():
        for D,s,k in vec:
            for _ in range(k):er1["y"+str(len(er1))]=(labels[g],set(D),s)
    return A1,er1,H,R
def transfer(e,B0,B1,J,C,U):
    A,er,H,R=C;J=J|H
    A0={z:(N(J,z)&U)|(A[z] if z in B1 else set()) for z in B0}
    er0={w:(L|(D&U),D&B0,s) for w,(L,D,s) in er.items()}
    # caller supplies all rest vertices including unselected and isolated
    return A0,er0,{q for q in J if q<=B0},R&B0
rng=Random(20261225);ncomp=ncap=ntrans=0
for _ in range(450):
    b=rng.choice([1,2]);V=set(range(b+rng.randrange(0,5)));B=set(range(b));E=random_edges(V,rng);C=random_context(B,rng);C1=compress(B,C)
    for e,h in [(0,0),(0,1),(1,0),(1,1)]:
        baseline=[];cost=[]
        for X in subsets(V):
            Q={v:((N(E,v)|({v} if e else set()))&X,v in X) for v in V-B}
            if compatible(h,Q):baseline.append(len(X))
            if not C[3]<=X:continue
            c=compatible(h,rows(e,V,E,B,C,X));c1=compatible(h,rows(e,V,E,B,C1,X))
            assert c==c1
            ncomp+=1
            if c:cost.append(len(X))
        if not baseline:assert not cost
        if cost:
            assert min(baseline)<=min(cost)<=min(baseline)+4*b+2**b-1+b*(b-1)//2
            ncap+=1
for _ in range(750):
    b=rng.choice([1,2]);P=set(range(b+rng.randrange(0,4)));B0=set(range(b));O=set(range(len(P),len(P)+rng.randrange(0,5)));W=P|O
    EP=random_edges(P,rng);EJ=random_edges(B0|O,rng);EW=EP|EJ
    B1=set(rng.sample(list(B0|O),rng.randrange(1,min(2,len(B0|O))+1)))
    C=random_context(B1,rng)
    U={v for v in O if rng.randrange(2)}|(C[3]&O)
    for e,h in [(0,0),(0,1),(1,0),(1,1)]:
        A0,er0,H0,R0=transfer(e,B0,B1,EJ,C,U);Jplus=EJ|C[2]
        for v in O:
            L=((N(Jplus,v)|({v} if e else set()))&U)|(C[0][v] if v in B1 else set())
            er0[v]=(L,N(Jplus,v)&B0,v in U)
        C0=A0,er0,H0,R0
        for X in subsets(P):
            if not R0<=X:continue
            QW=rows(e,W,EW,B1,C,X|U)
            QP=rows(e,P,EP,B0,C0,X)
            assert QW==QP,(e,h,P,B0,O,B1,C,U,X,QW,QP)
            assert compatible(h,QW)==compatible(h,QP)
            ntrans+=1
print(f"PASS {ncomp} exact abstract summary compatibility checks, {ncap} finite bounded response tests, {ntrans} exact row-by-row gluing/forgetting comparisons, all four variants, 1200 random configurations")
