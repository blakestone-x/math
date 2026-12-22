#!/usr/bin/env python3
"""Small exact direct tests of the reversible critical-set reduction.
This is regression evidence, not a substitute for the general proof.
"""
from itertools import combinations

def small_families(m):
    subs=[frozenset(c) for k in range(1,m+1) for c in combinations(range(m),k)]
    for r in range(1,min(3,len(subs))+1):
        for fam in combinations(subs,r):
            if set().union(*fam)==set(range(m)):
                yield fam

def reduction(m,F,b):
    K=m+1+b
    adj=[set() for _ in range(m+1+(K+1)*len(F))]
    for j,S in enumerate(F):
        for h in range(K+1):
            v=m+1+j*(K+1)+h
            for u in S|{m}:
                adj[u].add(v)
                adj[v].add(u)
    f=[len(adj[u]) if u<=m else 1 for u in range(len(adj))]
    return adj,f,K

def has_cover(m,F,b):
    return any(set().union(*S)==set(range(m)) for r in range(1,b+1) for S in combinations(F,r))

def critical_bit(adj,f,S):
    return all((sum(v in S for v in N)>=f[u]) if u not in S else (sum(v not in S for v in N)<f[u]) for u,N in enumerate(adj))

def direct_search(adj,f,K):
    # Independent forced-vertex pruning valid because an unseeded
    # vertex of threshold > K cannot change at first update.
    forced={u for u,x in enumerate(f) if x>K}
    rest=[u for u in range(len(adj)) if u not in forced]
    return any(critical_bit(adj,f,forced|set(C)) for r in range(K-len(forced)+1) for C in combinations(rest,r))

def full_search(adj,f,K):
    return any(critical_bit(adj,f,set(C)) for r in range(K+1) for C in combinations(range(len(adj)),r))

if __name__=="__main__":
    cnt=full=0
    for m in range(1,4):
        for F in small_families(m):
            for b in range(1,m+1):
                adj,f,K=reduction(m,F,b)
                want=has_cover(m,F,b)
                assert direct_search(adj,f,K)==want,(m,F,b)
                cnt+=1
                if m<=2:
                    assert full_search(adj,f,K)==want,(m,F,b)
                    full+=1
    print(f"PASS {cnt} exact incidence reductions; {full} fully unpruned seed enumerations")
