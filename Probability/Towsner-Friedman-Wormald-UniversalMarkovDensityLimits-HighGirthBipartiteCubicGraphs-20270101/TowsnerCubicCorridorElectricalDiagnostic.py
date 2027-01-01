#!/usr/bin/env python3
"""Exact finite electrical/graph diagnostic; asymptotic theorems proved separately."""
from fractions import Fraction as F
from itertools import product
import json

def build(hs):
    adj, color, labels = [], [], []
    corridors = []
    def vertex(c, label=None):
        i=len(adj); adj.append(set()); color.append(c); labels.append(label); return i
    def edge(u,v):
        assert u!=v and v not in adj[u] and color[u]!=color[v]
        adj[u].add(v); adj[v].add(u)
    def remove(u,v):
        adj[u].remove(v); adj[v].remove(u)
    ports={}
    for i,n in enumerate((3,4,5)):
        left=[vertex(0,i) for _ in range(n)]
        right=[vertex(1,i) for _ in range(n)]
        for j in range(n):
            for k in range(3): edge(left[j],right[(j+k)%n])
        for k,j in enumerate(z for z in range(3) if z!=i):
            u,v=left[k],right[k]
            remove(u,v)
            a,b=vertex(1,i),vertex(0,i)
            edge(u,a);edge(a,b);edge(b,v)
            ports[i,j,0]=b;ports[i,j,1]=a
    for (i,j),h in zip(((0,1),(0,2),(1,2)),hs):
        for c in (0,1):
            start,end=ports[i,j,c],ports[j,i,1-c]
            prev=start; gs=[]
            for _ in range(h):
                L=[vertex(1-c) for _ in range(3)]
                R=[vertex(c) for _ in range(3)]
                for a,b in product(range(3),repeat=2):
                    if (a,b)!=(0,0):edge(L[a],R[b])
                edge(prev,L[0]);prev=R[0];gs.append((L,R))
            edge(prev,end)
            corridors.append((i,j,h,start,end,gs))
    assert all(len(nei)==3 for nei in adj)
    seen={0}; stack=[0]
    while stack:
        for v in adj[stack.pop()]:
            if v not in seen:seen.add(v);stack.append(v)
    assert len(seen)==len(adj)
    def harmonic(x):
        f=[None if i is None else F(x[i]) for i in labels]
        for i,j,h,start,end,gs in corridors:
            resistance=F(9*h,4)+1
            current=F(x[i]-x[j],1)/resistance
            V=F(x[i])
            for L,R in gs:
                U=V-current
                V=U-F(5,4)*current
                f[L[0]],f[R[0]]=U,V
                f[L[1]]=f[L[2]]=(2*U+3*V)/5
                f[R[1]]=f[R[2]]=(3*U+2*V)/5
            assert V-current==F(x[j])
        assert all(v is not None for v in f)
        for u in range(len(adj)):
            if labels[u] is None:
                assert 3*f[u]==sum(f[v] for v in adj[u])
        return f
    def energy(f,g):
        return sum((f[u]-f[v])*(g[u]-g[v]) for u in range(len(adj)) for v in adj[u] if u<v)
    fixtures=[(-2,1,3),(0,4,-1),(1,1,1),(0,0,1)]
    fs=[harmonic(x) for x in fixtures]
    checks=0
    for x,y,f,g in zip((x for x in fixtures for _ in fixtures),
                       (y for _ in fixtures for y in fixtures),
                       (f for f in fs for _ in fs),
                       (g for _ in fs for g in fs)):
        expected=sum(F(2,1)*(x[i]-x[j])*(y[i]-y[j])/(F(9*h,4)+1)
                     for (i,j),h in zip(((0,1),(0,2),(1,2)),hs))
        assert energy(f,g)==expected
        checks+=1
    return {"lengths":hs,"vertices":len(adj),"edges":sum(map(len,adj))//2,
            "connected_bipartite_cubic":True,"harmonic_bilinear_checks":checks}

out=[build(hs) for hs in product((1,2,4),repeat=3)]
print(json.dumps({"fixtures":len(out),"total_exact_bilinear_checks":sum(x["harmonic_bilinear_checks"] for x in out),
                  "rows":out},indent=2))

