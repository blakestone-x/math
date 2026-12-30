"""Exact diagnostic of bounded-arity torso forest lifting.

Random elimination forests are sampled first, then graph edges only between
comparable vertices and with at least one endpoint in a prescribed cover.
The construction is checked directly, without computing an optimum forest.
"""
from random import Random
from itertools import combinations
R=Random(20261230)

def anc(par,u,v):
    while v!=-1:
        if v==u:return True
        v=par[v]
    return False

def height(par):
    z=0
    for v in par:
        s=0
        while v!=-1:
            s+=1;v=par[v]
        z=max(z,s)
    return z

def lift(par,adj,X,h):
    n=len(par); I=set(range(n))-X
    T={}
    for v in sorted(I):
        T.setdefault(frozenset(adj[v]),[]).append(v)
    L={vs[0] for ns,vs in T.items() if len(ns)<h}
    J={v for ns,vs in T.items() if len(ns)>=h for v in vs}
    kept=X|J|L
    p={}
    for v in kept:
        u=par[v]
        while u!=-1 and u not in kept:u=par[u]
        p[v]=u
    Q=X|J
    anchor={}
    for u in Q:
        a=u;v=p[u]
        while v!=-1:
            if v in L and v in adj[u]:a=v
            v=p[v]
        anchor[u]=a
    chains={v:[] for v in kept}
    for u in sorted(Q):chains[anchor[u]].append(u)
    new={}
    for v,chain in chains.items():
        a=p[v]
        while a!=-1 and not chains[a]:a=p[a]
        prev=chains[a][-1] if a!=-1 else -1
        for u in chain:new[u]=prev;prev=u
    # Check filled cliques and original retained edges.
    def comparable(u,v):return anc(new,u,v) or anc(new,v,u)
    for u in Q:
        for v in adj[u]&Q:assert comparable(u,v)
    for v in L:
        assert len(chains[v])<h
        for u,w in combinations(adj[v],2):assert comparable(u,w)
    for ns,vs in T.items():
        if len(ns)>=h:continue
        deep=next((u for u in ns if all(anc(new,w,u) for w in ns)), -1)
        assert deep!=-1 or not ns
        for v in vs:new[v]=deep
    assert set(new)==set(range(n))
    for u in adj:
        for v in adj[u]:assert comparable(u,v)
    assert height(new)<=max(1,h-1)*height(p)+1
    return len(L),len(J)

count=0; lows=0; highs=0; edges=0
for n in range(1,31):
    for z in range(100):
        par=[-1 if i==0 or R.randrange(4)==0 else R.randrange(i) for i in range(n)]
        X={i for i in range(n) if R.randrange(2)}
        adj={i:set() for i in range(n)}
        for u,v in combinations(range(n),2):
            if (u in X or v in X) and (anc(par,u,v) or anc(par,v,u)) and R.randrange(3):
                adj[u].add(v);adj[v].add(u);edges+=1
        h=R.randrange(2,6)
        l,j=lift(par,adj,X,h);lows+=l;highs+=j;count+=1
print({'forests':count,'low_type_reps':lows,'high_vertices':highs,'edges':edges,'status':'all exact'})
