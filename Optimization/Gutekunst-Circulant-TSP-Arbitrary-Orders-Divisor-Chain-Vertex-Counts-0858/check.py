from math import gcd
from itertools import product, permutations
from collections import Counter

def pt(n):
    p=2; a=[]; v=n
    while p*p<=v:
        while v%p==0: a.append(p); v//=p
        p+=1
    if v>1:a.append(v)
    return sorted(a, reverse=True)

def lengths(n, j): return min(j%n, (-j)%n)

def proper_choices(n):
    gs=[n]
    for p in pt(n): gs.append(gs[-1]//p)
    opts=[[j for j in range(1,n//2+1) if gcd(gs[i],j)==gs[i+1]] for i in range(len(gs)-2)]
    return gs, opts

def cycle(n, seq):
    P=[0]; g=n
    for j in (*seq,1):
        h=gcd(g,j); q=g//h
        old=P
        P=[]
        for k in range(q):
            Q=old if k%2==0 else old[::-1]
            P.extend((x+k*j)%n for x in Q)
        g=h
    assert len(P)==n and len(set(P))==n
    X=Counter(lengths(n,P[(i+1)%n]-P[i]) for i in range(n))
    return X

checks=0; exposure=0
for n in range(3,151):
    gs,opts=proper_choices(n)
    if not opts: continue
    for seq in product(*opts):
        X=cycle(n,seq)
        for i,j in enumerate(seq):
            assert X[j]==gs[i]-gs[i+1],(n,seq,X,gs)
        checks+=1
        if checks>100000:break
    if checks>100000:break
# Exhaustively enumerate cycles for n≤10, assert lex optimum matches counts and
# each prefix lex-exposed face has distinct vertex witness modulo 2 collisions.
for n in range(3,11):
    gs,opts=proper_choices(n)
    if not opts:continue
    vectors=set()
    for P in permutations(range(1,n)):
        if P[0]>P[-1]:continue
        Q=(0,)+P
        X=Counter(lengths(n,Q[(i+1)%n]-Q[i]) for i in range(n))
        vectors.add(tuple(X[i] for i in range(1,n//2+1)))
    chosen=Counter()
    for seq in product(*opts):
        v=max(vectors,key=lambda x: tuple(x[j-1] for j in seq)+x)
        assert tuple(v[j-1] for j in seq)==tuple(gs[i]-gs[i+1] for i in range(len(seq)))
        chosen[v]+=1; exposure+=1
    assert max(chosen.values())<=2
print(f'PASS: {checks} explicit closed snake constructions, {exposure} exhaustive lexicographic exposed vectors over n<=10')
