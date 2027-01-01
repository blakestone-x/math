#!/usr/bin/env python3
"""Exact finite diagnostics for weighted lifetime recourse; no external dependencies."""
from fractions import Fraction as F
from itertools import product
from heapq import heappush, heappop
import random

def distances(n, m, E, M, w):
    # labels: left 0..n-1; right n..n+m-1. Reverse arcs for distance to free left.
    rev = [[] for _ in range(n+m)]
    for r, l in E:
        if M.get(r)==l:
            rev[r].append((l,F(0)))
        else:
            rev[l].append((r,w[r]+w[l]))
    d = [None]*(n+m); steps=[None]*(n+m); nxt=[None]*(n+m); q=[]
    free=set(range(n))-set(M.values())
    for l in free:
        d[l]=F(0); steps[l]=0; heappush(q,(d[l],0,l))
    while q:
        x,h,v=heappop(q)
        if (x,h)!=(d[v],steps[v]): continue
        for u,c in rev[v]:
            y=(x+c,h+1)
            if d[u] is None or y<(d[u],steps[u]):
                d[u],steps[u]=y; nxt[u]=v; heappush(q,(*y,u))
    return d,nxt
def optimum(n, neighborhoods):
    # right-prefix matching DP on used-left masks
    masks={0}
    for N in neighborhoods:
        masks |= {mask|(1<<l) for mask in tuple(masks) for l in N if not (mask>>l)&1}
    return max(mask.bit_count() for mask in masks)
def check(n, stream, T, delta):
    T=F(T); delta=F(delta)
    E=[]; M={}; w=[F(1)]*n; A=[0]*n; prev=[F(0)]*n
    prefixes=0; rejected=set()
    for i,N in enumerate(stream):
        r=n+i
        E.extend((r,l) for l in N); w.append(F(1)); A.append(0)
        d,nxt=distances(n,i+1,E,M,w)
        assert d[:-1]==prev
        old=M.copy(); oldrev={v:u for u,v in old.items()}
        if d[r] is None or d[r]>T:
            rejected.add(r)
        else:
            P=[r]
            while nxt[P[-1]] is not None:
                P.append(nxt[P[-1]])
                assert len(P)==len(set(P))
            assert P[-1] not in oldrev and P[-1]<n
            assert sum(w[v] for v in P)==d[r]
            assert d[r]<=T and len(P)%2==0
            assert not (set(P)&rejected)
            for j in range(0,len(P),2): M[P[j]]=P[j+1]
            for v in P[1:-1]:
                A[v]+=1; w[v]*=1+delta
        newrev={v:u for u,v in M.items()}
        assert len(newrev)==len(M) and set(old)<=set(M) and set(oldrev)<=set(newrev)
        assert not (set(M)&rejected) and all((r,l) in E for r,l in M.items())
        internal={u for u in old if old[u]!=M[u]}|{l for l in oldrev if oldrev[l]!=newrev[l]}
        if d[r] is None or d[r]>T: assert not internal
        else: assert internal==set(P[1:-1])
        for v in internal:
            assert w[v]/(1+delta)<=T
        assert all(w[v]==(1+delta)**A[v] for v in range(len(w)))
        newd,_=distances(n,i+1,E,M,w)
        for x,y in zip(d,newd):
            assert y is None or (x is not None and y>=x)
        prev=newd
        S=sum(w[v] for v in M)+sum(w[v] for v in newrev)
        assert S<=(2+delta*(T-2))*len(M)
        nu=optimum(n,stream[:i+1])
        assert (T-2)*(nu-len(M))<=S
        assert nu-len(M)<=(F(2)/(T-2)+delta)*len(M)
        prefixes+=1
    return prefixes

def main():
    rng=random.Random(20270101)
    cases=checks=0
    params=[(3,F(1,2)),(4,F(1,3)),(6,F(1,2)),(16,F(1,8))]
    allN=[tuple(l for l in range(3) if (s>>l)&1) for s in range(8)]
    for stream in product(allN,repeat=3):
        for T,delta in params:
            checks+=check(3,stream,T,delta); cases+=1
    for j in range(200):
        n=rng.randrange(2,9); m=rng.randrange(1,15)
        stream=[tuple(l for l in range(n) if rng.random()<((i%4)+1)/5) for i in range(m)]
        for T,delta in params:
            checks+=check(n,stream,T,delta); cases+=1
    print(f"PASS {cases} exact runs, {checks} prefix checks of distance monotonicity, path prices, individual lifetime, and optimum deficit")
if __name__=="__main__": main()
