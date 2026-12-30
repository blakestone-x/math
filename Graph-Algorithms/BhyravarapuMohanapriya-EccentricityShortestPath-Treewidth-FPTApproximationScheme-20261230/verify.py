"""Exact diagnostics for the two-sided rounded profiles and geodesic DAG."""
from fractions import Fraction as F
from itertools import combinations
import random, math
INF=None
def mn(xs):
    ys=[x for x in xs if x is not None]
    return min(ys) if ys else None
def add(*xs):
    return None if None in xs else sum(xs)
def ge(a,b):
    return a is None or b is not None and a>=b
def le(a,b):
    return a is not None and a<=b
def graph_dist(n,edges):
    d=[[F(0) if i==j else None for j in range(n)] for i in range(n)]
    for (u,v),w in edges.items():d[u][v]=d[v][u]=w
    for z in range(n):
        for u in range(n):
            for v in range(n):d[u][v]=mn((d[u][v],add(d[u][z],d[z][v])))
    return d
def tree_sample(rng,n=8,m=7):
    par=[-1]+[(i-1)//2 for i in range(1,m)]
    adj=[set() for _ in par]
    for i in range(1,m):adj[i].add(par[i]);adj[par[i]].add(i)
    bags=[set() for _ in par]
    # Connected occurrence subtrees; one global separator vertex and others sparse.
    for b in bags:b.add(0)
    for v in range(1,n):
        root=rng.randrange(m);occ={root}
        for _ in range(rng.randrange(4)):
            bd=set.union(*(adj[x] for x in occ))-occ
            if not bd:break
            occ.add(rng.choice(sorted(bd)))
        for b in occ:bags[b].add(v)
    # Star backbone ensures graph connected; vary shortcuts and edge lengths.
    edges={(0,v):F(rng.randrange(1,12),rng.randrange(1,5)) for v in range(1,n)}
    for u,v in combinations(range(1,n),2):
        if any(u in b and v in b for b in bags) and rng.random()<.55:
            edges[u,v]=F(rng.randrange(1,12),rng.randrange(1,5))
    return par,bags,edges
def verify_profiles(par,bags,d,q,eps,P,check_exact=False):
    n=len(d);m=len(par);children=[[] for _ in par];dep=[0]*m
    for c in range(1,m):children[par[c]].append(c);dep[c]=dep[par[c]]+1
    H=max(dep);height=[0]*m
    owners=[next(t for t in range(m) if x in bags[t]) for x in range(n)]
    local=[{x for x in P if owners[x]==t} for t in range(m)]
    sub=[set(L) for L in local]
    for t in reversed(range(m)):
        for c in children[t]:sub[t]|=sub[c];height[t]=max(height[t],height[c]+1)
    sep=[set()]+[bags[c]&bags[par[c]] for c in range(1,m)]
    T=(1+eps)*q;gamma=eps*q/(2*H+3)
    def R(x):
        if check_exact or x is None:return x
        if q==0:return F(0) if x==0 else None
        y=gamma*math.ceil(x/gamma)
        return y if y<=T else None
    I=[{} for _ in par];O=[{} for _ in par]
    for a in reversed(range(m)):
        for x in bags[a]:
            I[a][x]=R(mn([d[x][v] for v in local[a]]+[add(d[x][z],I[c][z]) for c in children[a] for z in sep[c]]))
    O[0]={x:None for x in bags[0]}
    for a in range(m):
        for c in children[a]:
            for x in bags[c]:
                O[c][x]=R(mn(add(d[x][z],mn([O[a][z]]+[d[z][v] for v in local[a]]+[add(d[z][z1],I[b][z1]) for b in children[a] if b!=c for z1 in sep[b]])) for z in sep[c]))
    checks=0
    for a in range(m):
        for x in bags[a]:
            ri=mn(d[x][v] for v in sub[a]);ro=mn(d[x][v] for v in P-sub[a])
            if check_exact:
                assert I[a][x]==ri and O[a][x]==ro
            else:
                assert ge(I[a][x],ri) and ge(O[a][x],ro)
                if le(ri,q):assert le(I[a][x],ri+(height[a]+1)*gamma)
                if le(ro,q):assert le(O[a][x],ro+(H+dep[a]+1)*gamma)
            checks+=2
    if check_exact:return checks,False,False
    ecc=max((mn(d[x][v] for v in P) for x in range(n)),default=None) if P else None
    accepted=all(le(mn([I[owners[x]][x],O[owners[x]][x]]),T) for x in range(n))
    assert (not accepted or le(ecc,T)) and (not le(ecc,q) or accepted)
    return checks,accepted,le(ecc,q)
def verify_dag(n,edges,d,s,t):
    usable=[]
    for (u,v),l in edges.items():
        for a,b in [(u,v),(v,u)]:
            if d[s][a]+l==d[s][b] and d[s][a]+l+d[b][t]==d[s][t]:usable.append((a,b))
    # All DAG paths computed independently by recursion; compare every degree-valid arc subset.
    paths=set()
    def walk(v,seq):
        if v==t:paths.add(frozenset(seq));return
        for a,b in usable:
            if a==v:walk(b,seq+[(a,b)])
    walk(s,[])
    if len(usable)>15:return 0,len(paths)
    yes=set()
    for mask in range(1<<len(usable)):
        es=[e for i,e in enumerate(usable) if mask>>i&1]
        ins=[0]*n;outs=[0]*n
        for a,b in es:ins[b]+=1;outs[a]+=1
        if (ins[s],outs[s])==(0,1) and (ins[t],outs[t])==(1,0) and all((ins[v],outs[v]) in [(0,0),(1,1)] for v in range(n) if v not in (s,t)):
            yes.add(frozenset(es))
    assert yes==paths
    return 1<<len(usable),len(paths)
def main():
    rng=random.Random(20261230);checks=accepts=completes=masks=dagsets=dagpaths=0
    for trial in range(140):
        n=rng.randrange(4,9);m=rng.randrange(3,10)
        par,bags,edges=tree_sample(rng,n,m)
        d=graph_dist(n,edges)
        for mask in range(1<<n):
            P={i for i in range(n) if mask>>i&1};masks+=1
            checks+=verify_profiles(par,bags,d,F(1),F(1),P,True)[0]
            if P:
                q0=max(min(d[x][v] for v in P) for x in range(n))
                qs=[F(0),q0,q0*F(8,9),q0*F(11,10)]
            else:qs=[F(0),F(1)]
            for q in qs:
                eps=rng.choice([F(1,100),F(1,5),F(1,2),F(1)])
                c,a,b=verify_profiles(par,bags,d,q,eps,P)
                checks+=c;accepts+=a;completes+=b
        for s,t in combinations(range(n),2):
            a,b=verify_dag(n,edges,d,s,t);dagsets+=a;dagpaths+=b
    print("weighted connected instances:",140)
    print("selected vertex masks:",masks)
    print("exact and rounded bag-coordinate checks:",checks)
    print("accepted rounded coverage tests:",accepts,"exact radius<=q tests:",completes)
    print("degree-rule arc-subset tests:",dagsets,"geodesic paths:",dagpaths)
if __name__=="__main__":main()
