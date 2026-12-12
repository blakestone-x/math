#!/usr/bin/env python3
"""Bounded exact cross-check for exactly three bare edges: cubic orders 4, 6, 8."""
from itertools import combinations, permutations
from collections import Counter

def labeled_representatives(n):
    # Every cubic graph has a labeling with these three neighbors of 0.
    es=[(0,1),(0,2),(0,3)]
    rem=[0,2,2,2]+[3]*(n-4)
    def step():
        v=next((i for i,x in enumerate(rem) if x),None)
        if v is None:
            yield tuple(es)
            return
        d=rem[v]
        js=[i for i in range(v+1,n) if rem[i]]
        rem[v]=0
        for chosen in combinations(js,d):
            for i in chosen:
                rem[i]-=1
                es.append((v,i))
            yield from step()
            for _ in chosen: es.pop()
            for i in chosen: rem[i]+=1
        rem[v]=d
    yield from step()

def neighbor_lists(n,E):
    a=[[] for _ in range(n)]
    for p,q in E: a[p].append(q); a[q].append(p)
    return a

def connected(n,E):
    A=neighbor_lists(n,E)
    old={0}; work=[0]
    for a in work:
        for b in A[a]:
            if b not in old: old.add(b);work.append(b)
    return len(old)==n

def canonical(n,E):
    # All orders produced by BFS with arbitrary local neighbor orders.
    # Isomorphic graphs have exactly the same set of output encodings.
    N=neighbor_lists(n,E)
    best=None
    def visit(k,order,seen):
        nonlocal best
        if k==len(order):
            assert len(order)==n
            labels={v:j for j,v in enumerate(order)}
            key=tuple(sorted(tuple(sorted((labels[a],labels[b]))) for a,b in E))
            if best is None or key<best: best=key
            return
        new=[b for b in N[order[k]] if b not in seen]
        for extra in permutations(new):
            visit(k+1,order+extra,seen.union(extra))
    for a in range(n): visit(0,(a,),{a})
    return best

def unit_graph(n,E,bare):
    edges=[];cur=n
    for i,(a,b) in enumerate(E):
        if i in bare: edges.append((a,b))
        else:
            edges.extend(((a,cur),(cur,b)));cur+=1
    A=[0]*cur
    for a,b in edges: A[a]|=1<<b;A[b]|=1<<a
    return cur,A

def bitindex(v):return (v & -v).bit_length()-1

def is_acyclic(A,S):
    # Peel endpoints of degree <=1 using the induced adjacency masks.
    pending=S
    while pending:
        v=bitindex(pending);pending^=1<<v
        d=A[v]&S
        if d and d&(d-1):continue
        S^=1<<v
        pending|=d
    return not S

def has_tree_matching(A,S):
    while S:
        left=S
        while left:
            v=bitindex(left);left^=1<<v
            n=A[v]&S
            if not n:return False
            if not n&(n-1):
                S^=(1<<v)|n
                break
        else:return False
    return True

def exact_maximum(n,E,bare):
    N,A=unit_graph(n,E,bare)
    allbits=(1<<N)-1
    for k in range(n,-1,-1):
        if 2*k>N:continue
        for omitted in combinations(range(N),N-2*k):
            S=allbits
            for a in omitted:S^=1<<a
            if is_acyclic(A,S) and has_tree_matching(A,S):return k
    raise AssertionError("empty matching missing")

total=Counter()
for n in (4,6,8):
    graphs=set()
    for E in labeled_representatives(n):
        if connected(n,E) and all(connected(n,E[:i]+E[i+1:]) for i in range(len(E))):
            graphs.add(canonical(n,E))
    c=Counter()
    for E in sorted(graphs):
        for bare in combinations(range(len(E)),3):
            allpairs=all(not connected(n,[e for i,e in enumerate(E) if i not in pair]) for pair in combinations(bare,2))
            found=exact_maximum(n,E,bare)
            assert found==n-2,(n,E,bare,found)
            c["series" if allpairs else "some noncut pair"]+=1
    total.update(c)
    print(n,"bridgeless cores",len(graphs),"markings",sorted(c.items()),flush=True)
print("all checks",sum(total.values()),sorted(total.items()),flush=True)

# Explicit three-edge series class (absent at these smaller cubic orders).
n=12
E=[(4*j+a,4*j+b) for j in range(3) for a,b in combinations(range(4),2) if (a,b)!=(0,1)]
bare=tuple(range(len(E),len(E)+3))
E += [(4*j+1,4*((j+1)%3)) for j in range(3)]
assert connected(n,E) and all(connected(n,[e for i,e in enumerate(E) if i!=k]) for k in range(len(E)))
assert all(not connected(n,[e for i,e in enumerate(E) if i not in pair]) for pair in combinations(bare,2))
found=exact_maximum(n,E,bare)
assert found==n-2
print("series-class ring",n,"maximum",found,flush=True)
