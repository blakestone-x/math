#!/usr/bin/env python3
"""Exact explicit-list weighted distance realization and independent small tests."""
from collections import deque
from fractions import Fraction
from itertools import combinations, product
from math import inf
from random import Random

def greatest_metric(n, domains, directed=False):
    """Return the greatest feasible matrix, or None. Keys are ordered if directed,
    and increasing unordered pairs otherwise. Values: positive exact numbers/inf."""
    def key(i, j):
        return (i, j) if directed or i < j else (j, i)
    pairs = [(i,j) for i in range(n) for j in range(n)
             if i != j and (directed or i < j)]
    lists = {e: sorted(set(domains[e])) for e in pairs}
    if any(not v or min(v) <= 0 for v in lists.values()):
        raise ValueError("positive off-diagonal distances required")
    pos = {e:len(ds)-1 for e,ds in lists.items()}
    def val(i,j): return 0 if i == j else lists[key(i,j)][pos[key(i,j)]]
    triples = list(combinations(range(n),3))
    incident = {e:[] for e in pairs}
    for t in triples:
        for i in t:
            for j in t:
                if i != j and (directed or i < j):
                    incident[(i,j)].append(t)
    queue = deque(triples)
    pending = set(triples)
    repairs = 0
    while queue:
        t = queue.popleft(); pending.remove(t)
        for i,j in combinations(t,2):
            h = next(v for v in t if v != i and v != j)
            orientations = [(i,j),(j,i)] if directed else [(i,j)]
            for a,b in orientations:
                lim = val(a,h)+val(h,b)
                e = key(a,b)
                if val(a,b) <= lim: continue
                while pos[e] >= 0 and lists[e][pos[e]] > lim:
                    pos[e]-=1
                if pos[e]<0:return None
                repairs += 1
                for s in incident[e]:
                    if s not in pending:
                        queue.append(s); pending.add(s)
    assert repairs <= sum(len(v)-1 for v in lists.values())
    return tuple(tuple(val(i,j) for j in range(n)) for i in range(n))

def brute(n, domains, directed=False):
    """Independent brute enumeration with triangle tests."""
    pairs = list(domains)
    largest = None
    for weights in product(*(domains[e] for e in pairs)):
        m = [[0]*n for _ in range(n)]
        for (i,j),w in zip(pairs,weights):
            m[i][j]=w
            if not directed:m[j][i]=w
        if not all(m[i][j]<=m[i][h]+m[h][j]
                   for i in range(n) for j in range(n) for h in range(n)):
            continue
        if largest is None:largest=m
        else:largest=[[max(m[i][j],largest[i][j]) for j in range(n)] for i in range(n)]
    return None if largest is None else tuple(map(tuple,largest))

def subsets(a):
    return [tuple(a[i] for i in range(len(a)) if b>>i&1)
            for b in range(1,1<<len(a))]

def run():
    count=0
    ds=subsets((1,2,3,inf))
    p=list(combinations(range(3),2))
    for s in product(ds,repeat=3):
        d=dict(zip(p,s))
        assert greatest_metric(3,d)==brute(3,d)
        count+=1
    print("PASS", count, "all undirected three-vertex instances, nonempty subsets of {1,2,3,inf}")
    rng=Random(20261231)
    for directed,n,attempts in [(False,4,2000),(True,3,2000)]:
        p=[(i,j) for i in range(n) for j in range(n) if i!=j and (directed or i<j)]
        ds=subsets((Fraction(1,3),Fraction(2,3),Fraction(7,3),inf))
        for _ in range(attempts):
            d={e:rng.choice(ds) for e in p}
            assert greatest_metric(n,d,directed)==brute(n,d,directed)
        print("PASS",attempts,("directed" if directed else "undirected"),
              n,"vertices, rational/infinite domains, seed 20261231")
if __name__=="__main__":run()
