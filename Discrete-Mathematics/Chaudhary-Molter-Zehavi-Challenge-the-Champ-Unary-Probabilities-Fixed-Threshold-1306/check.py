#!/usr/bin/env python3
"""Supplementary exact rational replay. The proof does not depend on this test."""
from fractions import Fraction as F
from itertools import combinations
from math import prod
import random

def is_prime(p):
    return p >= 2 and all(p%d for d in range(2,int(p**0.5)+1))

def check(n,sets):
    m=len(sets)
    degree=[sum(u in a for a in sets) for u in range(n)]
    assert min(degree)>=1
    K=3*m-n
    J=K+1
    P=max(4,2*J+1,n*n)
    while True:
        ps=[p for p in range(P+1,2*P) if is_prime(p)]
        if len(ps)>=n:break
        P*=2
    ps=ps[:n]
    gains=[F(p,p-1) for p in ps]
    g=[prod(gains[u] for u in a) for a in sets]
    target=prod(gains)
    R=(2*P)**(3*m+n)
    M=4*(m+1)*(R+1)
    h=(M*(3*m+n)).bit_length()+1
    assert (3*m+n)*M<2**h
    ell=[sum(F(1,r*p**r) for r in range(1,h+1)) for p in ps]
    weights=[int(M*sum(ell[u] for u in a)) for a in sets]
    cutoff=M*sum(ell)+1
    B=-(-cutoff.numerator//cutoff.denominator)
    assert min(weights)>0
    extras=[u for u in range(n) for _ in range(degree[u]-1)]
    v=list(range(2*J,J-1,-1))
    probs=[gains[u]*F(v[j+1],v[j]) for j,u in enumerate(extras)]
    probs += [F(v[J],v[J-1])]
    assert len(probs)==J and all(0<x<=1 for x in probs)
    assert prod(probs)==prod(gains[u]**(degree[u]-1) for u in range(n))/2
    base=prod(1/x for x in g)*prod(probs)
    Q=(2*P)**3
    a=[prod(ps[u] for u in S) for S in sets]
    b=[prod(ps[u]-1 for u in S) for S in sets]
    T=prod(ps[u]*(ps[u]-1)**(degree[u]-1) for u in range(n))
    assert T<=Q**m
    solutions=0
    for mask in range(1<<m):
        inds=[i for i in range(m) if mask>>i&1]
        cover=all(sum(u in sets[i] for i in inds)==1 for u in range(n))
        aff=sum(weights[i] for i in inds)<=B
        win=base*prod(g[i] for i in inds)
        assert win==prod(g[i] for i in inds)/(2*target)
        assert (aff and win>=F(1,2))==cover
        num=prod(a[i] if mask>>i&1 else b[i] for i in range(m))
        assert (aff and num>=T)==cover
        assert (aff and F(num,Q**m)>F(2*T-1,2*Q**m))==cover
        solutions+=cover
    return 1<<m,solutions

def main():
    rng=random.Random(1306)
    count=checks=sol=0
    for n in (3,6,9):
        triples=list(combinations(range(n),3))
        for _ in range(24):
            if n==3:
                sets=[triples[0]]*rng.randrange(1,5)
            else:
                m=rng.randrange(n//3,10)
                sets=[rng.choice(triples) for _ in range(m)]
                # Enforce positive incidence by adding a triple per uncovered element.
                for u in range(n):
                    if not any(u in s for s in sets):
                        sets.append(rng.choice([s for s in triples if u in s]))
            c,z=check(n,sets)
            count+=1;checks+=c;sol+=z
    print(f'PASS {count} instances, {checks} subsets, {sol} exact covers')

if __name__=='__main__':main()
