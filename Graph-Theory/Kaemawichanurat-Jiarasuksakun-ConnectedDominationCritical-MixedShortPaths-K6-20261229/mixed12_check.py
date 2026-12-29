#!/usr/bin/env python3
"""Exact independent verification of mixed lengths (1,2,3).
Vertices 0..5 clique endpoints; 6..11 internal path vertices.
Only integer/bit-set operations; no solver or numerical approximation.
"""
from itertools import combinations
n=12
C=tuple(range(6)); groups=((0,1,(6,)),(2,3,(7,8)),(4,5,(9,10,11)))
adj=[set() for _ in range(n)]
def add(g,u,v):
    g[u].add(v);g[v].add(u)
for a,b in combinations(C,2):add(adj,a,b)
for c,d,P in groups:
    path=(c,)+P+(d,)
    for a,b in zip(path,path[1:]):add(adj,a,b)

def connected_dom(g,S):
    if not S:return False
    S=set(S)
    if any(v not in S and not (g[v]&S) for v in range(n)):return False
    seen={min(S)}
    while True:
        nxt=seen|set.union(set(),*(g[v]&S for v in seen))
        if nxt==seen:return seen==S
        seen=nxt

def witness(g,m):
    return next((S for S in combinations(range(n),m) if connected_dom(g,S)),None)
assert witness(adj,5) is None
D=witness(adj,6); assert D is not None
# Every smaller CDS can be enlarged to size 5 in the connected graph.
alpha=max(len(S) for m in range(1,n+1) for S in combinations(range(n),m)
          if all(v not in adj[u] for u,v in combinations(S,2)))
omega=max(len(S) for m in range(1,n+1) for S in combinations(range(n),m)
          if all(v in adj[u] for u,v in combinations(S,2)))
assert (alpha,omega)==(5,6)
print("n 12, gamma_c 6, alpha 5, omega 6")
print("CDS6",D)
print("No CDS5 among",len(list(combinations(range(n),5))),"subsets")
edges=[(u,v) for u,v in combinations(range(n),2) if v in adj[u]]
print("edges",edges)
nonedges=0
for u,v in combinations(range(n),2):
    if v in adj[u]:continue
    H=[set(a) for a in adj];add(H,u,v)
    D=witness(H,5)
    assert D is not None
    print("nonedge",u,v,"CDS5",D)
    nonedges+=1
print("PASS",len(edges),"edges",nonedges,"nonedges")

