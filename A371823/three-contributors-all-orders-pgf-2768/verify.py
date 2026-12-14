#!/usr/bin/env python3
"""Exact controls for the three-contributor theorem; no input or network."""
from itertools import combinations
from collections import Counter
from math import comb

if not __debug__:
    raise RuntimeError("Use ordinary Python without -O")


def validate(pos,k):
    # pos[i] is location of v_i=m-i.
    m=len(pos)
    assert m>=2*k+1 and sorted(pos)==list(range(m))
    for i,j in combinations(range(m),2):
        d=abs(pos[i]-pos[j])
        assert j-i+min(d,m-d)>=k+2


def direct(pos,k,literal=False):
    # Separately loop through all indexed children.
    m=len(pos)
    N=m+1
    parent=[0]*m
    for i,p in enumerate(pos):
        parent[p]=m-i
    out=Counter()
    for gap in range(m):
        circle=parent[:gap+1]+[N]+parent[gap+1:]
        for shift in range(N):
            child=circle[shift:]+circle[:shift]
            x=child.index(N)
            z=0
            for i in range(k):
                t=i+abs(child.index(m-i)-x)
                if t<=k:
                    z+=comb(m-t,k-t)
            if literal:
                patterns=set()
                for keep in combinations(range(N),N-k):
                    word=[child[j] for j in keep]
                    # Inverse standardized pattern.
                    patterns.add(tuple(sorted(range(N-k),key=word.__getitem__)))
                assert z==comb(N,k)-len(patterns)
            out[z]+=1
    return out


def formula(pos,k):
    # Independent control implementation using small dictionaries,
    # not a benchmark of the deterministic complexity statement.
    m=len(pos)
    N=m+1
    items=[[] for _ in pos]
    for i in range(k):
        for h in range(1,k-i+1):
            w=comb(m-i-h,k-i-h)
            for side,g in ((0,pos[i]+h-1),(1,pos[i]-h)):
                items[g%m].append((side,h,w,i+h))
    assert sum(map(len,items))==k*(k+1)
    assert max(map(len,items))<=3
    out=Counter()
    codes={}
    for gap,entries in enumerate(items):
        a=Counter()
        # Expand the PGF over all subsets.
        for n in range(len(entries)+1):
            for chosen in combinations(entries,n):
                U=sum(max([0]+[h for s,h,w,t in chosen if s==i]) for i in (0,1))
                for r in range(n+1):
                    for plus in combinations(chosen,r):
                        a[sum(w for s,h,w,t in plus)]+=(-1)**(n-r)*(N-U)
        assert min(a.values())>=0
        # Reconstruct by side ranks.
        clean=N
        b=Counter()
        def credit(kept,mu):
            code=tuple(sorted(t for s,h,w,t in kept))
            value=sum(w for s,h,w,t in kept)
            assert codes.setdefault(value,code)==code
            b[value]+=mu
        for side in (0,1):
            prev=0
            arm=sorted(h for s,h,w,t in entries if s==side)
            assert len(arm)<=2
            for h0 in arm:
                credit([e for e in entries if e[0]!=side or e[1]<h0],h0-prev)
                prev=h0
            clean-=prev
        credit(entries,clean)
        assert +a==b and sum(b.values())==N and len(b)<=4
        if k==5 and m==25 and gap==3:
            assert b=={23:18,1:1,2:3,22:4}
            print("sharp gap:",sorted(b.items()))
        out.update(b)
    assert sum(out.values())==m*N
    assert sum(z*f for z,f in out.items())==2*(N*comb(N,k-1)-comb(N+1,k-1))
    return out


for k,m,step in [(1,5,2),(2,8,3),(3,13,5),(4,18,5),(5,25,7)]+[
        (j,(j+1)**2+1,j+1) for j in range(6,13)]:
    pos=[step*i%m for i in range(m)]
    validate(pos,k)
    z=formula(pos,k)
    assert z==direct(pos,k,literal=k<=3)
    print(k,m,sum(z.values()),"indexed children;",len(z),"losses; zero",z[0])
