from collections import deque
from itertools import combinations
import random
rng=random.Random(20261230)

def build(n,edges):
    g=[set() for _ in range(n)]
    for u,v,l in edges:
        for t in range(l-1):
            w=len(g); g.append(set());g[u].add(w);g[w].add(u);u=w
        g[u].add(v);g[v].add(u)
    return g

def bfs(g,a):
    d=[None]*len(g); prev=[None]*len(g);d[a]=0;q=deque([a])
    while q:
        u=q.popleft()
        for v in g[u]:
            if d[v] is None:d[v]=d[u]+1;prev[v]=u;q.append(v)
    return d,prev

def girth(g):
    s=10**6
    for a in range(len(g)):
        d,p=bfs(g,a)
        for u in range(len(g)):
            for v in g[u]:
                if u<v and p[u]!=v and p[v]!=u:s=min(s,d[u]+d[v]+1)
    return s

def path(d,p,a,b):
    e=set();u=b
    while u!=a:
        v=p[u];e.add(tuple(sorted((u,v))));u=v
    return e

def acyclic(e):
    vertices={x for edge in e for x in edge}
    return not e or len(e)==len(vertices)-1 # unions connected

def connected(g,vs):
    if not vs:return True
    a=next(iter(vs));seen={a};q=[a]
    for u in q:
        for v in g[u]&vs:
            if v not in seen:seen.add(v);q.append(v)
    return seen==vs

cases=checks=cliques=triples=weighted_large=uniform=0
for n in range(3,9):
  for fixture in range(100):
    edges=[(i,rng.randrange(i),rng.randrange(1,6)) for i in range(1,n)]
    present={tuple(sorted(e[:2])) for e in edges}
    for i,j in combinations(range(n),2):
        if (i,j) not in present and rng.random()<.28:edges.append((i,j,rng.randrange(1,6)))
    if fixture%10==0:edges=[(i,(i+1)%n,4) for i in range(n)]
    g=build(n,edges);s=girth(g);dp=[bfs(g,a) for a in range(len(g))]
    for f in range(12):
        k=min(7,len(g)); A=rng.sample(range(len(g)),k)
        if f%3==0:
            cap=min(8,(s-1)//6);r=rng.randrange(cap+1);rs=[r]*k;uniform+=1
        elif f%3==1:
            cap=min(8,(s-1)//4);rs=[rng.randrange(cap+1) for _ in A]
        else:
            cap=min(12,(s-1)//2);rs=[rng.randrange(cap+1) for _ in A]
        D=lambda i,j:dp[A[i]][0][A[j]]
        if any(D(i,j)<=rs[i]+rs[j] and 2*(rs[i]+rs[j])>=s for i,j in combinations(range(k),2)):continue
        if s<10**6 and any(4*r>=s for r in rs):weighted_large+=1
        balls=[{v for v,d in enumerate(dp[a][0]) if d<=r} for a,r in zip(A,rs)]
        P={(i,j):path(*dp[A[i]],A[i],A[j]) for i,j in combinations(range(k),2) if D(i,j)<=rs[i]+rs[j]}
        for mask in range(1,1<<k):
            ids=[i for i in range(k) if mask>>i&1]; pairs=list(combinations(ids,2)); C=set.intersection(*(balls[i] for i in ids)); checks+=1
            clique=all(e in P for e in pairs)
            alltri=anch=clique
            if clique:
                cliques+=1
                for i,j,l in combinations(ids,3):
                    test=acyclic(P[i,j]|P[j,l]|P[i,l]); triples+=1
                    alltri &= test
                    if i==ids[0]:anch &= test
            assert bool(C)==alltri==anch
            if C:
                gg=[set() for _ in g]
                for u in C:
                    for v in g[u]&C:
                        if all(min(dp[A[i]][0][u],dp[A[i]][0][v])<rs[i] for i in ids):gg[u].add(v)
                assert connected(gg,C)
                assert sum(len(gg[v]&C) for v in C)//2==len(C)-1
        cases+=1
print(dict(cases=cases,checks=checks,cliques=cliques,triples=triples,large_radius_cases=weighted_large,uniform_attempts=uniform))
