#!/usr/bin/env python3
"""Endpoint-order coefficient reduction and strong-module diagnostic."""
from itertools import product,permutations,combinations
from collections import defaultdict
from functools import lru_cache
from math import factorial
import random

def poset(k,rng):
    order=list(range(k));rng.shuffle(order)
    R={(order[i],order[j]) for i in range(k) for j in range(i+1,k) if rng.randrange(3)==0}
    for v in order:
        for x in order:
            for y in order:
                if (x,v) in R and (v,y) in R:R.add((x,y))
    return R

def brute_word(n,R):
    k=len(n)
    @lru_cache(None)
    def rec(u):
        if u==n:return 1
        return sum(rec(u[:i]+(u[i]+1,)+u[i+1:]) for i in range(k) if u[i]<n[i] and all(u[j]==n[j] for j in range(k) if (j,i) in R))
    return rec((0,)*k)
def coefficient(active,d):
    k=len(d);state={(0,)*k:1}
    for S in active:
        factors=[]
        ranges=[range(d[i]+1) if i in S else (0,) for i in range(k)]
        for a in product(*ranges):
            ways=factorial(sum(a))
            for v in a:ways//=factorial(v)
            factors.append((a,ways))
        nxt=defaultdict(int)
        for a,x in state.items():
            for b,y in factors:
                c=tuple(i+j for i,j in zip(a,b))
                if all(i<=j for i,j in zip(c,d)):nxt[c]+=x*y
        state=nxt
    return state.get(d,0)
def endpoint_word(n,R):
    k=len(n);F=[];L=[];events=[]
    for i,ni in enumerate(n):
        F.append(len(events));events.append((i,'F' if ni>1 else 'U'))
        if ni>1:L.append(len(events));events.append((i,'L'))
        else:L.append(F[-1])
    preds=[set() for _ in events]
    for i in range(k):
        if F[i]!=L[i]:preds[L[i]].add(F[i])
    for i,j in R:preds[F[j]].add(L[i])
    d=tuple(max(0,ni-2) for ni in n)
    def rec(used,active,gaps):
        if len(used)==len(events):return coefficient(gaps,d),1
        count=cases=0
        for e,(i,kind) in enumerate(events):
            if e in used or not preds[e]<=used:continue
            nx=set(active)
            if kind=='F':nx.add(i)
            elif kind=='L':nx.remove(i)
            w,c=rec(used|{e},nx,gaps+[frozenset(nx)])
            count+=w;cases+=c
        return count,cases
    return rec(set(),set(),[frozenset()])
def module_test(k,R):
    allv=set(range(k))
    def adjacent(x,y):return (x,y) in R or (y,x) in R
    mods=[]
    for mask in range(1,1<<k):
        M={i for i in range(k) if mask>>i&1}
        if all(len({adjacent(x,y) for y in M})==1 for x in allv-M):mods.append(M)
    checks=0
    for M in mods:
        if any(M&N and M-N and N-M for N in mods):continue
        for x in allv-M:
            rel={1 if (x,y) in R else -1 if (y,x) in R else 0 for y in M}
            assert len(rel)==1
            checks+=1
    return checks
def main():
    rng=random.Random(260114482)
    cases=orders=modulechecks=0
    for k in range(1,5):
        for t in range(30):
            R=poset(k,rng)
            n=tuple(rng.randrange(1,4) for _ in range(k))
            count,o=endpoint_word(n,R)
            assert count==brute_word(n,R),(n,R,count)
            cases+=1;orders+=o
    for k in range(2,8):
        for t in range(50):
            modulechecks+=module_test(k,poset(k,rng))
    print('PASS',cases,'weighted quotients',orders,'endpoint orders',modulechecks,'strong-module outside checks')
if __name__=='__main__':main()
