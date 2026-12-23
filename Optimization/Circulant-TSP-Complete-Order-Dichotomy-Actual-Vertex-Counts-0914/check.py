from collections import Counter
from itertools import product
from math import gcd
from random import Random

rng = Random(9122026)

def length(n, x):
    return min(x % n, (-x) % n)

def rotor(m, parts):
    P=list(range(m))
    for ell in parts:
        x=P[-1]-ell
        j=P.index(x)
        assert P[j+1]==x+1
        P=P[:j+1]+P[j+1:][::-1]
    assert P[0]==0 and P[-1]==m-1-sum(x-1 for x in parts)
    assert len(set(P))==m
    assert Counter(length(m,P[i+1]-P[i]) for i in range(m-1))==Counter({1:m-1-len(parts), **dict(Counter(parts))})
    return P

def coeffs(q,budget):
    if q==0:
        yield ()
    else:
        for x in range(-budget,budget+1):
            for t in coeffs(q-1,budget-abs(x)):
                yield (x,)+t

def good(d, parts):
    q=len(parts)
    return all(c==(-1,)*q or abs(sum((x+1)*ell for x,ell in zip(c,parts)))>2*max(q,d)
               for c in coeffs(q,q))

def witness(d,m,parts):
    assert d>2 and m>d and m%2 and d%2
    q=len(parts); n=d*m
    L=m//(16*q)
    assert all(L<=x<=2*L and 2<=x<m//2 for x in parts)
    assert 4*q*L+2*max(q,d)<m
    s=1+sum(x-1 for x in parts)
    t=s+d-1
    if gcd(m,d)==1:
        b=(t+m*((1-t)*pow(m,-1,d)%d))%n
    else:
        b=t
        assert gcd(b,d)==1
    assert b%m==t%m and gcd(b,d)==1
    U=list(range(m))
    R=rotor(m,parts)
    T=[]; u=0
    for i in range(d):
        P=R if i==0 else U
        T.extend((u+d*x)%n for x in P)
        u=(u+d*P[-1]+b)%n
    assert u==0 and len(T)==n and len(set(T))==n
    C=Counter(length(n,T[(i+1)%n]-T[i]) for i in range(n))
    ex=Counter({d:d*(m-1)-q,length(n,b):d})
    for ell in parts: ex[d*ell]+=1
    assert C==ex
    assert length(n,b)%d!=0
    return b

cases=[(3,401),(3,729),(3,999),(5,751),(5,3125),(7,1001),(7,2401),(11,1331),(13,2197),(17,4913),(23,12167),(31,29791),(101,10201)]
replays=0; candidates=0; shared=0; coprime=0
for d,m in cases:
    for q in (1,2,3):
        L=m//(16*q)
        if L<2 or 4*q*L+2*max(q,d)>=m: continue
        accepted=0
        for _ in range(1000):
            parts=[rng.randint(L,2*L) for __ in range(q)]
            t=1+sum(x-1 for x in parts)+d-1
            if gcd(d,m)>1 and gcd(t,d)>1: continue
            candidates+=1
            if not good(d,parts): continue
            witness(d,m,parts); replays+=1; accepted+=1
            if gcd(d,m)>1: shared+=1
            else: coprime+=1
            if accepted>=2: break
assert replays and shared and coprime
directions=0
for d in (3,5,7,11):
    for signs in product((-1,1),repeat=d):
        x=0; seen={0}
        for s in signs[:-1]:
            x=(x+s)%d; seen.add(x)
        if len(seen)==d and (x+signs[-1])%d==0:
            assert len(set(signs))==1
            directions+=1
print(f"PASS {replays} complete swapped-coset lifts ({shared} shared-factor, {coprime} coprime), {candidates} coefficient-enumerated candidates, {directions} oriented quotient cycles")
