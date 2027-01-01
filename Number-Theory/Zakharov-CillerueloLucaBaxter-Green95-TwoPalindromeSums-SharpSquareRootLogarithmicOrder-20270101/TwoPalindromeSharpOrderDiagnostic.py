#!/usr/bin/env python3
"""Exact finite diagnostics for the two-palindrome switch and collision lemma.

This is a finite regression test, not a proof of the asymptotic theorem.
No third-party dependencies.
"""
from collections import Counter
from itertools import product

def palindromes(g,n):
    h=(n+1)//2
    for low in product(range(g),repeat=h):
        if not low[0]:
            continue
        digits=low+low[:n-h][::-1]
        value=sum(a*g**i for i,a in enumerate(digits))
        yield digits,value

def has_extreme_run(digits,g,w):
    return any(all(x==a for x in digits[j:j+w])
               for j in range(len(digits)-w+1) for a in (0,g-1))

def switch_starts(a,b,g,d):
    starts=[]
    j=1
    while j+d+1<len(b)//2:
        if (a[j]<g-1 and a[j+d+1]<g-1
            and all(x==g-1 for x in a[j+1:j+d+1])
            and b[j]>0 and b[j+1]>0):
            starts.append(j)
            j+=d+2
        else:
            j+=1
    return starts

def value(a,g):
    return sum(x*g**i for i,x in enumerate(a))

def all_switched(a,b,g,d,starts):
    out=set()
    for mask in range(1<<len(starts)):
        p,q=list(a),list(b)
        for k,j in enumerate(starts):
            if (mask>>k)&1:
                for i,delta in enumerate([1]+[-(g-1)]*d+[1]):
                    p[j+i]+=delta
                    p[len(p)-1-j-i]+=delta
                for i in [0,1]:
                    q[j+i]-=1
                    q[len(q)-1-j-i]-=1
        for v in (p,q):
            assert v[0]>0 and v==v[::-1] and all(0<=x<g for x in v)
        pair=(value(p,g),value(q,g))
        assert sum(pair)==value(a,g)+value(b,g)
        out.add(pair)
    assert len(out)==1<<len(starts)

identities=0
for g in range(2,13):
    for d in range(41):
        coeff=[1]+[-(g-1)]*d+[1]
        assert sum(x*g**i for i,x in enumerate(coeff))==g+1
        # g^(d+1) D(1/g) = g+1.
        assert sum(x*g**(d+1-i) for i,x in enumerate(coeff))==g+1
        identities+=2
pairs=collisions=switched=0
for g,N in [(2,16),(3,10),(4,8),(5,6)]:
    P={n:list(palindromes(g,n)) for n in range(1,N+1)}
    for n in range(1,N+1):
        for m in range(1,n+1):
            d=n-m
            R=Counter(x+y for _,x in P[n] for _,y in P[m])
            for a,x in P[n]:
                for b,y in P[m]:
                    pairs+=1
                    r=R[x+y]
                    if d>=2 and r>1:
                        assert has_extreme_run(a,g,d-1), (g,n,m,a,b)
                        collisions+=1
                    starts=switch_starts(a,b,g,d)
                    assert r>=1<<len(starts)
                    if starts:
                        all_switched(a,b,g,d,starts)
                        switched+=1
print("integer switch identities:",identities)
print("ordered pairs:",pairs)
print("colliding pairs with length gap >= 2:",collisions)
print("pairs admitting tested disjoint switches:",switched)
print("PASS")
