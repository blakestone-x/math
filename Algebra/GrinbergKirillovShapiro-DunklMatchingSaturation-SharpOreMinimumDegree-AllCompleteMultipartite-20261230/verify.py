"""Finite exact sanity checks over F2 and F101; general theorem is algebraic."""
from itertools import combinations, product

def rank(vectors, p):
    basis = {}
    for sparse in vectors:
        x = {k: v % p for k, v in sparse.items() if v % p}
        while x:
            i = min(x)
            if i not in basis:
                inv = pow(x[i],-1,p)
                basis[i] = {k:v*inv%p for k,v in x.items()}
                break
            c=x[i]
            for k,v in basis[i].items():
                y=(x.get(k,0)-c*v)%p
                if y: x[k]=y
                else: x.pop(k,None)
    return len(basis)

def instance(n):
    edges=list(combinations(range(n),2))
    matchings=[[] for _ in range(n//2+1)]
    for k in range(n//2+1):
        for ids in combinations(range(len(edges)),k):
            endpoints=[v for i in ids for v in edges[i]]
            if len(set(endpoints))!=2*k: continue
            v={}
            for selectors in product(range(2),repeat=k):
                mask=sum(1<<edges[i][s] for i,s in zip(ids,selectors))
                v[mask]=(-1)**sum(selectors)
            matchings[k].append((sum(1<<i for i in ids),v))
    return edges, matchings

def ranks(mask, matchings,p):
    return tuple(rank((v for m,v in ms if m&mask==m),p) for ms in matchings)

edgechecks=0
for n in range(2,6):
    edges,ms=instance(n)
    full=(1<<len(edges))-1
    for p in (2,101):
        R=[ranks(g,ms,p) for g in range(full+1)]
        for g in range(full+1):
            adj=[set() for _ in range(n)]
            for i,(a,b) in enumerate(edges):
                if (g>>i)&1: adj[a].add(b);adj[b].add(a)
            for i,(a,b) in enumerate(edges):
                if (g>>i)&1:continue
                for k in range(1,min(n//2,len(adj[a]&adj[b]))+1):
                    assert R[g][k]==R[g|(1<<i)][k]
                    edgechecks+=1
print("exhaustive eligible edge-addition rank comparisons",edgechecks)

def partitions(n,maxpart=None):
    if not n:yield []
    else:
        for first in range(1,min(n,maxpart or n)+1):
            for rest in partitions(n-first,first):yield [first]+rest

checks=0
for n in range(2,9):
    edges,ms=instance(n)
    full=(1<<len(edges))-1
    for p in (2,101):
        R=ranks(full,ms,p)
        for k in range(1,n//2+1):
            s=k-1
            mid=s+(n-s)//2
            g=sum(1<<i for i,(a,b) in enumerate(edges) if not s<=a<mid<=b)
            assert ranks(g,ms,p)[k]<R[k]
            checks+=1
        for parts in partitions(n):
            labels=[i for i,s in enumerate(parts) for _ in range(s)]
            g=sum(1<<i for i,(a,b) in enumerate(edges) if labels[a]!=labels[b])
            S=ranks(g,ms,p)
            for k in range(1,n//2+1):
                assert (S[k]==R[k])==(n-max(parts)>=k)
                checks+=1
print("sharp witnesses and complete multipartite rank comparisons",checks)
