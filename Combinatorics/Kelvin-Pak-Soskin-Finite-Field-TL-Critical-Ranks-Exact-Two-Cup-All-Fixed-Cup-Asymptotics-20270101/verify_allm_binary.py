#!/usr/bin/env python3
"""F2 direct exterior coefficient check for the all-m asymptotic theorem."""
from itertools import combinations
from math import comb, factorial, prod
from fractions import Fraction

def rank(A):
    basis={}
    for x in A:
        while x:
            j=x.bit_length()-1
            if j in basis:x^=basis[j]
            else:basis[j]=x;break
    return len(basis)

def pack(v,K):
    return sum((v>>j&1)<<i for i,j in enumerate(K))

def direct(m,cols):
    t=len(cols);n=t+m
    U=[1<<i for i in range(t)]+[sum((c>>j&1)<<i for i,c in enumerate(cols)) for j in range(m)]
    KK=list(combinations(range(t),m)); H=[]
    B=sum(rank([cols[i] for i in K])==m for K in KK)
    # Direct complementary determinant and exterior coefficient, no group formula.
    for S in combinations(range(n),m):
        ss=set(S)
        if rank([U[i] for i in range(n) if i not in ss])!=t:continue
        h=0
        for j,K in enumerate(KK):
            if rank([pack(U[i],K) for i in S])==m:h|=1<<j
        H.append(h)
    h_rank=rank(H)
    # Gram pairing over F2; not a positivity assertion.
    gram=[sum(((x&y).bit_count()&1)<<j for j,y in enumerate(H)) for x in H]
    g_rank=rank(gram)
    E=comb(t+m,m)-comb(t,m)
    assert B<=g_rank<=h_rank<=B+E,(m,t,B,g_rank,h_rank,E)
    kappa=Fraction(prod(2**m-2**j for j in range(m)),(2**m-1)**m)
    assert B<=kappa*t**m/factorial(m)
    if t%(2**m-1)==0 and len(set(cols))==2**m-1 and len(set(cols.count(c) for c in set(cols)))==1:
        assert B==kappa*t**m/factorial(m)
    return B,h_rank,g_rank
count=0
for m,tmax in [(2,12),(3,14),(4,9)]:
    for t in range(m,tmax+1):
        cols=[1+i%(2**m-1) for i in range(t)]
        print("m,t,B,H,Y",m,t,*direct(m,cols),flush=True)
        count+=1
print("direct all-m binary balanced-chart cases",count,"PASS")

