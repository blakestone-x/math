#!/usr/bin/env python3
"""Exact small-case regression for capped-cover/random-separation critical set DP.
All colorings instead of a fast universal family are used for small D.
"""
from itertools import combinations
import random
def subsets(V,k):
    V=list(V)
    for r in range(max(0,min(k,len(V)))+1):
        for X in combinations(V,r): yield set(X)
def direct(adj,f,k):
    if any(x==0 for x in f): return False
    return any(all(len(N-S)<f[v] if v in S else len(N&S)>=f[v] for v,N in enumerate(adj)) for S in subsets(range(len(adj)),k))
def algorithm(adj,f,k):
    n=len(adj)
    if any(x==0 for x in f): return False
    if k>=n: return True
    if k==0: return n==0
    V=set(range(n)); A={v for v in V if f[v]>k}; C={v for v in V if len(adj[v])-k>=f[v]}
    if A&C or len(A)>k:return False
    B=V-A-C
    Ap={v for v in A if len(adj[v]-A)>=f[v]}
    Bp={v for v in B if len(adj[v]&A)<f[v]}
    Cp={v for v in C if len(adj[v]&A)<f[v]}
    F=sorted(Ap|Bp|Cp)
    if len(F)>2*k*k:return False
    D=B-Bp
    for R in subsets(Bp,k-len(A)):
        Y=A|R; b=k-len(Y)
        caps=tuple(max(0,(len(adj[v])-f[v]+1 if v in Y else f[v])-len(adj[v]&Y)) for v in F)
        if sum(caps)>(2*k-1)*b:continue
        for red in subsets(D,len(D)):
            comps=[]; todo=set(red)
            while todo:
                u=todo.pop(); P={u}; stack=[u]
                while stack:
                    z=stack.pop()
                    for v in adj[z]&todo:
                        todo.remove(v);P.add(v);stack.append(v)
                if len(P)<=b and all(len(adj[v]-(Y|P))<f[v] for v in P):comps.append(P)
            states={tuple(0 for v in F):0}
            for P in comps:
                nxt=dict(states); h=tuple(len(adj[v]&P) for v in F)
                for s,cost in states.items():
                    if cost+len(P)<=b:
                        t=tuple(min(q,a+x) for q,a,x in zip(caps,s,h))
                        nxt[t]=min(nxt.get(t,b+1),cost+len(P))
                states=nxt
            if states.get(caps,b+1)<=b:return True
    return False
if __name__=="__main__":
    rng=random.Random(4493);cases=0
    for n in range(1,9):
        for rep in range(90):
            adj=[set() for _ in range(n)]
            for u in range(n):
                for v in range(u):
                    if rng.random()<rep%9/8:adj[u].add(v);adj[v].add(u)
            f=[rng.randrange(len(N)+2) for N in adj]
            for k in range(n+1):
                assert algorithm(adj,f,k)==direct(adj,f,k),(n,rep,f,k)
                cases+=1
    print(f"PASS {cases} exact graph/threshold/budget comparisons")
