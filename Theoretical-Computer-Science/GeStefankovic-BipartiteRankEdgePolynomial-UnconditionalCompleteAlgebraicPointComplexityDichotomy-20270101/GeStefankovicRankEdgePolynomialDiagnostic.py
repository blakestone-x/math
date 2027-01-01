#!/usr/bin/env python3
"""Exact finite diagnostics for the bipartite rank-edge polynomial.
Not a proof of the interpolation/hardness theorem.
"""
from itertools import product, combinations
from fractions import Fraction as Q

def rank(cols):
    pivots={}
    for c in cols:
        while c:
            bit=c.bit_length()-1
            if bit not in pivots:
                pivots[bit]=c
                break
            c ^= pivots[bit]
    return len(pivots)

def selections(cols):
    # A column is a tuple of admissible row coordinates.
    opts=[]
    for col in cols:
        opts.append([(sum(1<<col[j] for j in range(len(col)) if m>>j&1),
                      m.bit_count()) for m in range(1<<len(col))])
    for states in product(*opts):
        yield [m for m,_ in states],sum(e for _,e in states)

def pair(n,cols,root,t,mu):
    X=Y=0
    for ms,e in selections(cols):
        r=rank(ms)
        pure=(rank(ms+[1<<root])==r+1)
        f=mu**e*t**(n-r-int(pure))
        Y+=f
        if pure: X+=f
    return X,Y

def extend(n,cols,root,k):
    return n+1,cols+[(root,n)]*k,n

def rank_normalized(n,cols,t,mu):
    return sum(t**(n-rank(ms))*mu**e for ms,e in selections(cols))

def ghost_component(n,edges,a,mu,rv):
    total=0
    for states in product(range(4),repeat=len(edges)):
        par=list(range(n))
        def find(i):
            while par[i]!=i:
                i=par[i]
            return i
        for (u,v),s in zip(edges,states):
            if s==3: par[find(u)]=find(v)
        pins=set()
        for (u,v),s in zip(edges,states):
            if s==1: pins.add(find(u))
            if s==2: pins.add(find(v))
        mult={}
        for i in range(n):
            j=find(i)
            mult[j]=mult.get(j,1)*rv[i]
        p=mu**sum(s.bit_count() for s in states)
        for j,z in mult.items(): p*=z+(0 if j in pins else a)
        total+=p
    return total

def ghost_colors(n,edges,a,mu,rv):
    total=0
    for sig in product(range(a+1),repeat=n):
        w=1
        for i,s in enumerate(sig):
            if s==0: w*=rv[i]
        for u,v in edges:
            x,y=sig[u],sig[v]
            w*=1+mu*(int(x==0)+int(y==0))+mu**2*int(x==y)
        total+=w
    return total

def all_edges(n): return list(combinations(range(n),2))
def edge_subsets(n):
    ee=all_edges(n)
    for m in range(1<<len(ee)):
        yield [e for j,e in enumerate(ee) if m>>j&1]

def random_cluster(n,edges,a,v):
    total=0
    for states in product((0,1),repeat=len(edges)):
        par=list(range(n))
        def find(i):
            while par[i]!=i: i=par[i]
            return i
        for (i,j),on in zip(edges,states):
            if on: par[find(i)]=find(j)
        total+=a**len(set(find(i) for i in range(n)))*v**sum(states)
    return total

pcheck=0
for t,mu in product((-2,1,2,3,4),(-2,-1,1,2)):
    zeta,beta,a=1+mu,1+mu*mu,t-1
    for n,cols,root in [(1,[],0),(1,[(0,)],0),(2,[(0,1),(1,)],0),(2,[(0,1),(0,1)],1)]:
        X,Y=pair(n,cols,root,t,mu)
        for k in (1,2):
            nn,cc,rr=extend(n,cols,root,k)
            assert pair(nn,cc,rr,t,mu)==(zeta**k*Y+(a+beta**k-1)*X,zeta**(2*k)*Y+a*zeta**k*X)
            pcheck+=1
print("rooted GF2 pair extensions",pcheck)

gcheck=0
for n in (1,2,3):
  for edges in edge_subsets(n):
    for t,mu in product((2,3,4),(-2,-1,1,2)):
        zeta=1+mu
        ks=tuple(i%2 for i in range(n))
        cols=edges+[(i,) for i,k in enumerate(ks) for _ in range(k)]
        rv=[zeta**k for k in ks]
        assert rank_normalized(n,cols,t,mu)==ghost_component(n,edges,t-1,mu,rv)==ghost_colors(n,edges,t-1,mu,rv)
        gcheck+=1
print("rank/component/ghost-color identities",gcheck)

tcheck=0
for n in (1,2,3):
  for edges in edge_subsets(n):
    for a,mu in product((-3,-1,1,2,3),(-2,1,2)):
        zeta,beta=1+mu,1+mu*mu
        c=Q(mu**4-2*beta-a+2,zeta**2)
        paths=[p for j,(u,v) in enumerate(edges) for p in ((u,n+j),(n+j,v))]
        rv=[0]*n+[c]*len(edges)
        assert ghost_component(n+len(edges),paths,a,mu,rv)==mu**(4*len(edges))*random_cluster(n,edges,a,1)
        tcheck+=1
print("formal-a path-to-Tutte equations",tcheck)

bcheck=0
for n in (1,2,3):
  for edges in edge_subsets(n):
    for mu,w in product((-2,1,2),(1,3)):
        zeta,beta=1+mu,1+mu*mu
        A,B,C=w+1,w+beta,w+beta**2
        base=Q(B*B,A); b=Q(A*C,B*B)
        for k in (0,1,2):
            paths=[p for j,(u,v) in enumerate(edges*k) for p in ((u,n+j),(n+j,v))]
            nn=n+k*len(edges); deg=[0]*nn
            for u,v in paths: deg[u]+=1; deg[v]+=1
            rv=[Q(1,zeta)**d*(Q(B,A)**d if i<n else w) for i,d in enumerate(deg)]
            actual=ghost_colors(nn,paths,1,mu,rv)
            expected=base**(k*len(edges))*sum(b**(k*sum((mask>>u&1) and (mask>>v&1) for u,v in edges)) for mask in range(1<<n))
            assert actual==expected
            bcheck+=1
print("two-spin gauge and path thickening",bcheck)


# Symmetric block rank and exceptional point terminal separation.
def sym_rows(n,edges):
    rows=[0]*n
    for u,v in edges:
        rows[u]^=1<<v; rows[v]^=1<<u
    return rows

def null_basis(n,cols):
    basis=[]
    for x in range(1,1<<n):
        if all((x&c).bit_count()%2==0 for c in cols):
            if rank(basis+[x])>len(basis): basis.append(x)
    return basis

def restricted_rank(A,basis):
    rows=[]
    for x in basis:
        ax=0
        for i,row in enumerate(A):
            if x>>i&1: ax^=row
        rows.append(sum(((ax&y).bit_count()%2)<<j for j,y in enumerate(basis)))
    return rank(rows)

rcheck=0
for n in (1,2,3):
    for EA in edge_subsets(n):
        AA=sym_rows(n,EA)
        for w in range(4):
            for cols in product(range(1<<n),repeat=w):
                EE=EA+[(i,n+j) for j,c in enumerate(cols) for i in range(n) if c>>i&1]
                expected=2*rank(cols)+restricted_rank(AA,null_basis(n,cols))
                assert rank(sym_rows(n+w,EE))==expected
                rcheck+=1
print("alternating block rank identities",rcheck)

def symmetric_value(n,edges):
    # Value at lambda^2=1/2, mu=-1; compute at common integer scale 2^floor(n/2).
    shift=n//2; S=0
    for mask in range(1<<len(edges)):
        E=[e for j,e in enumerate(edges) if mask>>j&1]
        rk=rank(sym_rows(n,E))
        assert rk%2==0
        S+=(-1)**mask.bit_count()*(1<<(shift-rk//2))
    return Q(S,1<<shift)
def separate(n,edges,s,t):
    total=0
    for mask in range(1<<len(edges)):
        p=list(range(n))
        def find(i):
            while p[i]!=i: i=p[i]
            return i
        for j,(u,v) in enumerate(edges):
            if mask>>j&1: p[find(u)]=find(v)
        total+=find(s)!=find(t)
    return total
def source_to_rank(n,edges,s,t):
    m=len(edges)
    return n+m+n, [(u,n+j) for j,(u,v) in enumerate(edges)]+[(v,n+j) for j,(u,v) in enumerate(edges)]+[(u,n+m+u) for u in range(n)]+[(s,t)]
sepcheck=0
fixtures=[(n,edges) for n in (2,3) for edges in edge_subsets(n)]
fixtures += [(4,[]),(4,[(0,1),(1,2),(2,3)]),(4,[(0,1),(1,2),(2,3),(3,0)]),
             (4,[(0,1),(0,1),(1,2)]),(4,[(0,1),(0,2),(1,2)]),
             (4,list(combinations(range(4),2)))]
for n,edges in fixtures:
    terminals=list(combinations(range(n),2)) if len(edges)<6 else [(0,1)]
    for s,t in terminals:
        N,E=source_to_rank(n,edges,s,t)
        assert len(set(tuple(sorted(e)) for e in E))==len(E)
        actual=symmetric_value(N,E)
        expected=Q(separate(n,edges,s,t),2**(n-1))
        assert actual==expected
        sepcheck+=1
print("exceptional symmetric terminal-separation identities",sepcheck)
print("PASS")
