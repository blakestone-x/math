"""Exact small product-slice / residual integral-quota repair diagnostic.

Not an implementation of the full parameterized approximation scheme. Enumerates
rational vertices of a simplex-product LP for small two-vertex components,
checks the fractional-block bound, repairs lists+quotas by integral flow, and
compares the objective with exact exhaustive assignments.
"""
from fractions import Fraction as F
from itertools import product, combinations
from collections import deque
from random import Random
import json


def rank_rows(rows, rhs):
    """Independent rows of an augmented matrix; all fixtures are feasible."""
    basis = []
    selected = []
    for i, (row, b) in enumerate(zip(rows, rhs)):
        a = list(map(F, row)) + [F(b)]
        for j, v in basis:
            if a[j]:
                c = a[j]
                a = [u-c*z for u,z in zip(a,v)]
        j = next((j for j in range(len(row)) if a[j]), None)
        if j is None:
            assert not a[-1]
            continue
        c = a[j]; a = [u/c for u in a]
        basis.append((j,a)); selected.append(i)
    return [rows[i] for i in selected], [rhs[i] for i in selected]


def solve_square(A,b):
    n=len(b); a=[list(map(F,row))+[F(c)] for row,c in zip(A,b)]
    for j in range(n):
        p=next((i for i in range(j,n) if a[i][j]),None)
        if p is None:return None
        a[j],a[p]=a[p],a[j]
        z=a[j][j]; a[j]=[v/z for v in a[j]]
        for i in range(n):
            if i!=j and a[i][j]:
                z=a[i][j]; a[i]=[u-z*v for u,v in zip(a[i],a[j])]
    return [row[-1] for row in a]


def transport(vertices, groups, allowed, quotas):
    """Integral augmenting paths, all source-to-variable capacities one."""
    S=('s',); T=('t',); edges={S:{},T:{}}
    def add(u,v,c):
        edges.setdefault(u,{}); edges.setdefault(v,{})
        edges[u][v]=c; edges[v].setdefault(u,0)
    for v in vertices:
        u=('v',v);add(S,u,1)
        for i in allowed[v]: add(u,('b',groups[v],i),1)
    for (a,i),b in quotas.items(): assert b>=0;add(('b',a,i),T,b)
    count=0
    while True:
        par={S:None};q=deque([S])
        while q and T not in par:
            u=q.popleft()
            for v,c in edges[u].items():
                if c and v not in par: par[v]=u;q.append(v)
        if T not in par: break
        v=T
        while v!=S:
            u=par[v];edges[u][v]-=1;edges[v][u]+=1;v=u
        count+=1
    assert count==len(vertices)
    x={}
    for v in vertices:
        u=('v',v); poss=[i for i in allowed[v] if edges.get(('b',groups[v],i),{}).get(u,0)]
        assert len(poss)==1;x[v]=poss[0]
    return x


def check(groups, allowed, quotas, rewards):
    N=len(groups); blocks=[tuple(range(i,i+2)) for i in range(0,N,2)]
    g=max(groups)+1; k=2
    labels=[(c,a) for c,vs in enumerate(blocks) for a in product(*(allowed[v] for v in vs))]
    rows=[]; rhs=[]
    for c in range(len(blocks)):
        rows.append([int(z==c) for z,a in labels]);rhs.append(1)
    for gg in range(g):
        for i in range(k):
            rows.append([sum(groups[v]==gg and l==i for v,l in zip(blocks[c],a)) for c,a in labels])
            rhs.append(quotas[gg,i])
    rows,rhs=rank_rows(rows,rhs); rank=len(rows)
    best=None; verts=0; examined=0
    for basis in combinations(range(len(labels)),rank):
        examined+=1
        a=solve_square([[r[j] for j in basis] for r in rows],rhs)
        if a is None or any(x<0 for x in a):continue
        verts+=1
        value=sum(x*rewards[labels[j]] for x,j in zip(a,basis))
        if best is None or value>best[0]:
            best=(value,[(labels[j],x) for x,j in zip(a,basis) if x])
    assert best is not None
    value,support=best
    for c in range(len(blocks)):
        assert sum(x for (z,a),x in support if z==c)==1
    for key,b in quotas.items():
        gg,i=key
        assert sum(x*sum(groups[v]==gg and l==i for v,l in zip(blocks[c],a)) for (c,a),x in support)==b
    fixed={}; fractional=[]; cutoff=F(0)
    for c,vs in enumerate(blocks):
        opts=[(a,x) for (z,a),x in support if z==c]
        if len(opts)==1:
            assert opts[0][1]==1;fixed.update(zip(vs,opts[0][0]))
        else:
            fractional.append(c);cutoff+=max(rewards[c,a] for z,a in labels if z==c)
    assert len(fractional)<=g*k
    rem=dict(quotas)
    for v,l in fixed.items():rem[groups[v],l]-=1
    repaired=transport([v for v in range(N) if v not in fixed],groups,allowed,rem)
    x=fixed|repaired
    assert len(x)==N
    assert all(x[v] in allowed[v] for v in x)
    assert all(sum(groups[v]==gg and x[v]==i for v in x)==b for (gg,i),b in quotas.items())
    out=sum(rewards[c,tuple(x[v] for v in vs)] for c,vs in enumerate(blocks))
    assert out>=value-cutoff
    brute=max(sum(rewards[c,tuple(a[v] for v in vs)] for c,vs in enumerate(blocks))
              for a in product(*allowed)
              if all(sum(groups[v]==gg and a[v]==i for v in range(N))==b for (gg,i),b in quotas.items()))
    assert value>=brute>=out
    return examined,verts,len(fractional),value>brute


def main():
    rng=Random(20270101)
    inputs=[]
    # Odd exact global count forces a fractional optimum in this LP.
    g=[0]*6; allowed=[(0,1)]*6;q={(0,0):3,(0,1):3}
    rewards={(c,a):int(a[0]==a[1])*5 for c in range(3) for a in product((0,1),repeat=2)}
    inputs.append((g,allowed,q,rewards))
    for _ in range(35):
        g=[i%2 for i in range(6)]
        rng.shuffle(g)
        witness=[rng.randrange(2) for _ in g]
        allowed=[(0,1) if rng.randrange(3) else (witness[i],) for i in range(6)]
        q={(gg,i):sum(g[v]==gg and witness[v]==i for v in range(6)) for gg in range(2) for i in range(2)}
        rewards={(c,a):rng.randrange(16) for c in range(3) for a in product(allowed[2*c],allowed[2*c+1])}
        inputs.append((g,allowed,q,rewards))
    result=[check(*a) for a in inputs]
    print(json.dumps({'fixtures':len(result),'rational_bases_examined':sum(r[0] for r in result),
                      'feasible_bases':sum(r[1] for r in result),
                      'fractional_optima':sum(r[2]>0 for r in result),
                      'strict_lp_gaps':sum(r[3] for r in result),
                      'all_exact_checks':'PASS'},indent=2))
if __name__=='__main__':main()
