#!/usr/bin/env python3
"""Exact rational first-choice verification of cut-vertex minors in trees."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from random import Random
from heapq import heapify, heappop, heappush

def tree_prufer(n, seq):
    a=[set() for _ in range(n)]
    degree=[1]*n
    for i in seq: degree[i]+=1
    leaves=[i for i in range(n) if degree[i]==1];heapify(leaves)
    for u in seq:
        v=heappop(leaves);a[u].add(v);a[v].add(u)
        degree[v]-=1;degree[u]-=1
        if degree[u]==1: heappush(leaves,u)
    if n>1:
        u,v=leaves;a[u].add(v);a[v].add(u)
    return a

def law(a, rates):
    n=len(a); closed=[(1<<i)+sum(1<<j for j in a[i]) for i in range(n)]
    @lru_cache(None)
    def rec(mask):
        if not mask:return {0:F(1)}
        total=sum(rates[i] for i in range(n) if mask>>i&1)
        out={}
        for i in range(n):
            if not mask>>i&1:continue
            p=F(rates[i],total)
            for s,q in rec(mask&~closed[i]).items():
                t=s|(1<<i);out[t]=out.get(t,F(0))+p*q
        return out
    return rec

def components(a,v):
    remaining=set(range(len(a)))-{v};out=[]
    while remaining:
        root=next(iter(remaining));seen={root};stack=[root]
        while stack:
            x=stack.pop()
            for y in a[x]&remaining-seen:
                seen.add(y);stack.append(y)
        remaining-=seen
        out.append(sum(1<<i for i in seen))
    return out

def check(a,rates):
    n=len(a);v=next((v for v in range(n) if sum(len(a[u])>1 for u in a[v])>=2),None)
    if v is None:return (0,0)
    rec=law(a,rates);L=rec((1<<n)-1)
    N=sum(1<<u for u in a[v]);branches=[]
    for mask in components(a,v):
        sub=rec(mask)
        hit=next(s for s in sub if s&N)
        avoid=next((s for s in sub if not s&N),None)
        branches.append((hit,avoid))
    i,j=[i for i,(_,b) in enumerate(branches) if b is not None][:2]
    # All-baseline-hit and minimal-baseline-hit choices test both minor signs.
    counts=[0,0]
    for pick_hit in [False,True]:
        base=0
        for ell,(h,b) in enumerate(branches):
            if ell not in (i,j):base|=h if pick_hit or b is None else b
        ih,ia=branches[i];jh,ja=branches[j]
        out00=base|ia|ja
        out10=base|ih|ja;out01=base|ia|jh;out11=base|ih|jh
        if out00&N:
            assert L[out10]*L[out01]>L[out00]*L[out11]
            counts[0]+=1
        else:
            out00|=1<<v
            assert L[out00]*L[out11]>L[out10]*L[out01]
            counts[1]+=1
    return tuple(counts)

def main():
    rng=Random(20261225)
    trees=0;checks=[0,0]
    for n in range(3,7):
        for seq in product(range(n),repeat=n-2):
            a=tree_prufer(n,seq)
            k=check(a,[rng.randrange(1,13) for _ in range(n)])
            if sum(k): trees+=1
            checks=[checks[i]+k[i] for i in range(2)]
    for n in range(7,13):
        for _ in range(100):
            a=tree_prufer(n,[rng.randrange(n) for _ in range(n-2)])
            k=check(a,[rng.randrange(1,13) for _ in range(n)])
            if sum(k): trees+=1
            checks=[checks[i]+k[i] for i in range(2)]
    print("trees",trees,"positive baseline-hit",checks[0],"zero baseline-hit",checks[1],"all PASS")
if __name__=="__main__":
    main()

def check_coronas():
    rng=Random(20261225); checked=0
    for n in range(3,6):
        pairs=[(i,j) for i in range(n) for j in range(i)]
        for mask in range(1<<len(pairs)):
            a=[set() for _ in range(2*n)]
            for k,(i,j) in enumerate(pairs):
                if mask>>k&1:a[i].add(j);a[j].add(i)
            xy=next(((x,y) for x in range(n) for y in range(x) if y not in a[x] and a[x]&a[y]),None)
            if xy is None: continue
            x,y=xy
            for i in range(n):a[i].add(i+n);a[i+n].add(i)
            rates=[rng.randrange(1,11) for _ in range(2*n)]
            L=law(a,rates)((1<<(2*n))-1)
            leaf_mask=((1<<n)-1)<<n
            def out(I):
                s=leaf_mask
                for i in I:s=(s^(1<<(i+n)))|(1<<i)
                return L[s]
            assert out([x])*out([y])>out([])*out([x,y])
            checked+=1
    print("corona cores",checked,"all exact minors PASS")
check_coronas()
