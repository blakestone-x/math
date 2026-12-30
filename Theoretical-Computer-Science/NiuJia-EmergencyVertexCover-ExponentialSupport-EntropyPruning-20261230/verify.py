#!/usr/bin/env python3
# Independent finite diagnostics of the exact recursive replacement and phase accounting.
from fractions import Fraction as F
from itertools import combinations
import random, math
RNG=random.Random(301226)

def distances(V,E):
    V=tuple(V); d={a:{b:(F(0) if a==b else None) for b in V} for a in V}
    for (a,b),w in E.items():d[a][b]=d[b][a]=w
    for x in V:
        for a in V:
            if d[a][x] is None:continue
            for b in V:
                if d[x][b] is None:continue
                q=d[a][x]+d[x][b]
                if d[a][b] is None or q<d[a][b]:d[a][b]=q
    assert all(d[a][b] is not None for a in V for b in V)
    return d

def responses(V,E):
    d=distances(V,E)
    return {v:{(a,b):min(d[v][a],d[v][b])+w for (a,b),w in E.items()} for v in V}

def components(V,E):
    seen=set(); ans=[]
    for v in V:
        if v in seen:continue
        C={v};todo=[v];seen.add(v)
        while todo:
            a=todo.pop()
            for x,y in E:
                b=y if x==a else x if y==a else None
                if b is not None and b not in seen:seen.add(b);C.add(b);todo.append(b)
        ans.append((sorted(C),{e:w for e,w in E.items() if set(e)<=C}))
    return ans

def one(V,E):
    c=responses(V,E)
    v=min(V,key=lambda x:(max(c[x].values()),x))
    return {v:max(c[v].values())}

stats=[0,0,0,0,0,0] # internal, balanced, small tail, terminal, deferred, phases

def compress(V,E,p,eps):
    if not E:return {}
    S=sum(p.values());assert S>0
    if eps>=F(1,3):
        q=one(V,E);assert sum(q.values())<=F(4,3)*S;return q
    delta=eps/2;eta=eps/4;tau=F(1,2**math.ceil(F(24,1)/delta));out={};deferred=[];stats[5]+=1
    def add(v,w):out[v]=max(out.get(v,0),w)
    def phase(V,E,p):
        if not E:return
        R=sum(p.values());c=responses(V,E)
        assert all(any(p[v]>=c[v][e] for v in V) for e in E)
        u=max(V,key=lambda v:(p[v],-v));P=p[u]
        if R<tau*S:
            stats[4]+=1;deferred.append((V,E,p));return
        if P<=delta*R:
            stats[3]+=1;q=one(V,E);assert sum(q.values())<=R+P/2
            for v,w in q.items():add(v,w)
            return
        stats[0]+=1
        rem={e:w for e,w in E.items() if any(v!=u and p[v]>=c[v][e] for v in V)}
        rows=[]
        for W,EE in components(V,rem):
            if not EE:continue
            pp={v:(0 if v==u else p[v]) for v in W};Q=sum(pp.values());cc=responses(W,EE)
            assert Q>0 and all(any(pp[v]>=cc[v][e] for v in W) for e in EE)
            assert all(c[u][e]<=P+2*Q for e in EE)
            rows.append((Q,W,EE,pp))
        rows.sort(key=lambda a:a[0],reverse=True)
        while rows and sum(a[0] for a in rows)<2*rows[0][0] and rows[0][0]>eta*P:
            Q,W,EE,pp=rows.pop(0);phase(W,EE,pp)
        M=rows[0][0] if rows else F(0)
        if M and sum(a[0] for a in rows)>=2*M:stats[1]+=1
        elif M:stats[2]+=1
        add(u,P+2*M)
    phase(V,E,p)
    assert sum(sum(pp.values()) for _,_,pp in deferred)<=S/4
    for W,EE,pp in deferred:
        for v,w in compress(W,EE,pp,2*eps).items():add(v,w)
    c=responses(V,E);assert all(any(w>=c[v][e] for v,w in out.items()) for e in E)
    assert sum(out.values())<=(1+eps)*S
    return out

N=500;reductions=0
for _ in range(N):
    n=RNG.randrange(2,13);V=list(range(n)); E={}
    for i in range(1,n):E[(RNG.randrange(i),i)]=F(RNG.randrange(1,30),RNG.randrange(1,8))
    for a,b in combinations(V,2):
        if (a,b) not in E and RNG.randrange(5)==0:E[a,b]=F(RNG.randrange(1,30),RNG.randrange(1,8))
    c=responses(V,E);p={v:F(RNG.randrange(0,40),RNG.randrange(1,8)) for v in V}
    for e,w in E.items():
        if not any(p[v]>=c[v][e] for v in V):p[e[0]]=max(p[e[0]],w)
    eps=RNG.choice([F(1,10),F(1,6),F(1,4),F(3,10)])
    q=compress(V,E,p,eps);reductions+=sum(w>0 for w in q.values())<sum(w>0 for w in p.values())
print('exact weighted graph diagnostics:',N,'strict support reductions:',reductions)
print('internal, balanced-tail, small-tail, early-terminal, deferred, phases:',*stats)
# Abstract worst-chain check of threshold-frontier entropy accounting.
for eps in [F(1,4),F(1,8),F(1,16)]:
    delta=eps/2;tau=F(1,2**math.ceil(F(24,1)/delta));R=F(1);nodes=0;charge=F(0)
    while R>=tau:
        P=2*delta*R;charge+=P;R-=P;nodes+=1
    assert charge+R==1 and R<=F(1,4) and nodes<=1/(delta*tau)
    print('abstract deferred-frontier check:',str(eps),'internal nodes:',nodes)
# Uniform paths/cycles explicitly exercise the small-maximum terminal.
targets=0
before=stats[3]
for n in (10,12,16,20):
    for cyc in (False,True):
        V=list(range(n));E={(i,i+1):F(1) for i in range(n-1)}
        if cyc:E[(0,n-1)]=F(1)
        p={v:F(1) for v in V};q=compress(V,E,p,F(1,4));assert len(q)==1;targets+=1
print('targeted small-maximum terminals:',targets,'observed terminal nodes:',stats[3]-before)
