#!/usr/bin/env python3
"""Exact reference implementation of the histogram recurrence on trees.

No external dependencies.  The manuscript proves the general nice-tree
decomposition algorithm; this small reference verifier checks its tree
specialization against every orientation and, for small trees, every ordering.
"""
from collections import Counter
from itertools import permutations, product
from random import Random

def add_hist(a,b):
    return tuple(x+y for x,y in zip(a,b))

def hist_cost(h):
    count=0
    result=0
    for x in reversed(h):
        count += x
        result += count*(count+1)//2
    return result

def profiles_tree(n, edges):
    adj=[[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)
    D=max(map(len, adj), default=0)
    zero=(0,)*D
    # Result at vertex v indexed by whether its parent edge was assigned v.
    def rec(v,parent):
        states={(0,zero)}
        for u in adj[v]:
            if u==parent: continue
            child=rec(u,v)
            new=set()
            for load,h in states:
                for childgets in (0,1):
                    for g in child[childgets]:
                        new.add((load + (1-childgets),add_hist(h,g)))
            states=new
        res=[set(),set()]
        for parentgets in (0,1):
            for load,h in states:
                d=load+parentgets
                if d>D: continue
                g=list(h)
                if d: g[d-1]+=1
                res[parentgets].add(tuple(g))
        return res
    return rec(0,-1)[0]

def brute_profiles(n,edges):
    D=max(Counter(x for e in edges for x in e).values(), default=0)
    out=set()
    for choices in product((0,1),repeat=len(edges)):
        d=[0]*n
        for e,c in zip(edges,choices): d[e[c]]+=1
        h=[0]*D
        for x in d:
            if x: h[x-1]+=1
        out.add(tuple(h))
    return out

def brute_order(n,edges):
    best=n*len(edges)
    for perm in permutations(range(n)):
        order=[0]*n
        for i,v in enumerate(perm,1): order[v]=i
        best=min(best,sum(min(order[u],order[v]) for u,v in edges))
    return best

rng=Random(20261228)
checked_profiles=checked_orders=0
for n in range(1,11):
    families=[[(i-1,i) for i in range(1,n)], [(0,i) for i in range(1,n)]]
    families += [[(rng.randrange(i),i) for i in range(1,n)] for _ in range(10)]
    for edges in families:
        A=profiles_tree(n,edges)
        B=brute_profiles(n,edges)
        assert A==B
        checked_profiles+=1
        if n<=7:
            assert min(map(hist_cost,A))==brute_order(n,edges)
            checked_orders+=1
print(f"Exact profile agreement: {checked_profiles} tree instances")
print(f"Exact permutation-optimum agreement: {checked_orders} tree instances")
