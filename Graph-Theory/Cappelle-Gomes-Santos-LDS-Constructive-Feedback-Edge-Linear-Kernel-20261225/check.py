#!/usr/bin/env python3
from random import Random
from itertools import combinations
from collections import defaultdict,Counter

def edges(g):
    return {tuple(sorted((u,v))) for u,N in enumerate(g) for v in N if u<v}
def graph(n,es):
    g=[set() for _ in range(n)]
    for u,v in es:g[u].add(v);g[v].add(u)
    return g
def randgraph(n,rng):
    return graph(n,[e for e in combinations(range(n),2) if rng.randrange(2)])
def compatible(P,C,b,Y,X):
    p=len(P)
    ren=lambda u:u if u<b else u-b+p
    es=edges(P)|{tuple(sorted((ren(u),ren(v)))) for u,v in edges(C)}
    g=graph(p+len(C)-b,es)
    S=set(X)|{ren(u) for u in Y}
    D=[g[v]&S for v in range(len(g)) if v not in S]
    return all(D) and len({frozenset(d) for d in D})==len(D)
def compress(C,b,Y):
    B=set(range(b)); Az=[frozenset(C[z]&Y) for z in B]
    marked={frozenset()}|set(Az)
    groups=defaultdict(Counter)
    for w in range(b,len(C)):
        if w in Y:continue
        groups[frozenset(C[w]&Y)][frozenset(C[w]&B)]+=1
    rep={}
    for A in marked:rep[A]=tuple(sorted((tuple(sorted(D)),min(2,c)) for D,c in groups[A].items()))
    seen=set()
    for A,counts in groups.items():
        if A in marked:continue
        v=tuple(sorted((tuple(sorted(D)),min(2,c)) for D,c in counts.items()))
        if v not in seen:rep[A]=v;seen.add(v)
    E={e for e in edges(C) if max(e)<b};Y1=set();N=b;labels={}
    for A,vec in rep.items():
        if A:labels[A]=N;Y1.add(N);N+=1
        for D,c in vec:
            for _ in range(c):
                if A:E.add(tuple(sorted((N,labels[A]))))
                for z in D:E.add((z,N))
                N+=1
    for z,A in enumerate(Az):
        if A:E.add((z,labels[A]))
    return graph(N,E),Y1
def baseline(P,b):
    for k in range(len(P)+1):
        for X in combinations(range(len(P)),k):
            X=set(X);D=[P[v]&X for v in range(b,len(P)) if v not in X]
            if all(D) and len({frozenset(d) for d in D})==len(D):return k
def outsideok(C,b,Y):
    S=set(range(b))|Y
    D=[C[v]&S for v in range(b,len(C)) if v not in Y]
    return all(D) and len({frozenset(d) for d in D})==len(D)
rng=Random(20261225)
cases=0;masks=0;finite=0
for _ in range(1500):
    b=rng.choice([1,2]);P=randgraph(b+rng.randrange(0,5),rng);C=randgraph(b+rng.randrange(0,10),rng)
    Y={i for i in range(b,len(C)) if rng.randrange(2)}
    C1,Y1=compress(C,b,Y)
    a=baseline(P,b);feasible=[]
    for mask in range(1<<len(P)):
        X={i for i in range(len(P)) if mask>>i&1}
        f=compatible(P,C,b,Y,X);f1=compatible(P,C1,b,Y1,X)
        assert f==f1,(b,P,C,Y,X,C1,Y1)
        if f:feasible.append(X)
        masks+=1
    for r in range(1<<b):
        R={z for z in range(b) if r>>z&1}
        costs=[len(X) for X in feasible if R<=X]
        assert bool(costs)==outsideok(C,b,Y)
        if costs:
            assert a<=min(costs)<=a+b+2**b-1
            finite+=1
        cases+=1
print(f"PASS {cases} exact forced-boundary responses, {masks} individual candidate compatibility comparisons across 1500 random piece/context pairs; {finite} finite responses")
