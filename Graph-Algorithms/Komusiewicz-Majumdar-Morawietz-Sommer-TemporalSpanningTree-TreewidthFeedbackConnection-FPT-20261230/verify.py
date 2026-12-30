from itertools import combinations
from random import Random
from collections import deque
from math import factorial

rng=Random(39572)
def paths(G,x,r,forbid=frozenset()):
    if x in forbid:return
    if x==r:yield (x,);return
    def rec(P):
        for y in G[P[-1]]:
            if y in P or y in forbid:continue
            Q=P+(y,)
            if y==r:yield Q
            else:yield from rec(Q)
    yield from rec((x,))

def greedy(P,G,strict):
    t=-10**9
    for u,v in zip(P,P[1:]):
        A=[a for a in G[u][v] if (a>t if strict else a>=t)]
        if not A:return False
        t=min(A)
    return True

def brute_domain(G,x,r,t,contact,strict,ban):
    def ok(P):
        es=[G[u][v] for u,v in zip(P,P[1:])]
        a=-10**9;b=10**9
        for E in es:
            A=[z for z in E if (z<t if strict else z<=t) and (z>a if strict else z>=a)]
            B=[z for z in E if ((z>t if contact else z>=t) if strict else z>=t) and (z<b if strict else z<=b)]
            if not A or not B:return False
            a=min(A);b=max(B)
        return True
    return {P for P in paths(G,x,r,ban) if ok(P)}

def enum_domain(G,x,r,t,contact,strict,ban):
    def transition(u,v,a,b):
        for aa in G[u][v]:
            if not ((aa<t if strict else aa<=t) and (aa>a if strict else aa>=a)):continue
            for bb in G[u][v]:
                if not (((bb>t if contact else bb>=t) if strict else bb>=t) and (bb<b if strict else bb<=b)):continue
                yield (v,aa,bb)
    def ext(P):
        if r in P[:-1]:return False
        states={(P[0],-10**9,10**9)}
        for u,v in zip(P,P[1:]):
            states={z for _,a,b in states for z in transition(u,v,a,b)}
        taboo=set(P[:-1])|set(ban)
        seen=set(states);queue=deque(states)
        while queue:
            u,a,b=queue.popleft()
            if u==r:return True
            for v in G[u]:
                if v in taboo:continue
                for s in transition(u,v,a,b):
                    if s not in seen:seen.add(s);queue.append(s)
        return False
    out=set()
    def dfs(P):
        if not ext(P):return
        if P[-1]==r:out.add(P);return
        for v in G[P[-1]]:
            if v not in P and v not in ban:dfs(P+(v,))
    dfs((x,));return out

def make(n,edges,G):
    H=[{} for _ in range(n)]
    for u,v in edges:H[u][v]=H[v][u]=G[u][v]
    return H

def spanning(H):
    reached={0};queue=[0]
    for u in queue:
        for v in H[u]:
            if v not in reached:reached.add(v);queue.append(v)
    return len(reached)==len(H)

def brute(G,weights,strict):
    n=len(G);ed=list(weights)
    best=None
    for E in combinations(ed,n-1):
        H=make(n,E,G)
        if not spanning(H):continue
        good=True
        for a in range(n):
            for b in range(a+1,n):
                P=next(paths(H,a,b))
                if not greedy(P,H,strict) or not greedy(P[::-1],H,strict):good=False;break
            if not good:break
        if good:
            w=sum(weights[e] for e in E)
            best=w if best is None else min(w,best)
    return best

def cyclefree(H,strict):
    n=len(H)
    def rec(P,ts):
        for v in H[P[-1]]:
            if v==P[0] and len(P)>=3:
                if any(a>ts if strict else a>=ts for a in H[P[-1]][v]):return False
            if v in P:continue
            A=[a for a in H[P[-1]][v] if (a>ts if strict else a>=ts)]
            if A and not rec(P+(v,),min(A)):return False
        return True
    return all(rec((u,),-10**9) for u in range(n))

def fcn(G,ed,strict):
    for k in range(len(ed)+1):
        for F in combinations(ed,k):
            H=make(len(G),set(ed)-set(F),G)
            if cyclefree(H,strict):return k

def solve(G,weights,strict,k):
    n=len(G);times=sorted({t for E in G for ts in E.values() for t in ts})
    pivots=[((r,),t,0) for r in range(n) for t in times]
    pivots += [((u,v),t,weights[u,v]) for u,v in weights for t in G[u][v]]
    best=None;domains=0
    bnd=sum(2**j*factorial(k)//factorial(k-j) for j in range(k+1))
    for roots,t,pivcost in pivots:
        c=len(roots)==2
        D=[]
        for x in range(n):
            if x in roots:DD={(x,)}
            else:
                DD=set()
                for r in roots:
                    ban=set(roots)-{r}
                    a=enum_domain(G,x,r,t,c,strict,ban)
                    b=brute_domain(G,x,r,t,c,strict,ban)
                    assert a==b,(x,r,t,a,b)
                    assert len(a)<=bnd,(k,len(a),bnd)
                    DD |= a;domains+=1
            D.append(DD)
        if not all(D):continue
        order=sorted(range(n),key=lambda x:len(D[x]))
        chosen={}
        def rec(i,cost):
            nonlocal best
            if i==n:best=cost if best is None else min(best,cost);return
            u=order[i]
            for P in D[u]:
                if len(P)>1 and P[1] in chosen and chosen[P[1]]!=P[1:]:continue
                if any(len(Q)>1 and Q[1]==u and P!=Q[1:] for Q in chosen.values()):continue
                chosen[u]=P
                rec(i+1,cost+(weights[tuple(sorted(P[:2]))] if len(P)>1 else 0))
                del chosen[u]
        rec(0,pivcost)
    return best,domains

checks=0;doms=0
for n in range(2,7):
    for z in range(24):
        G=[{} for _ in range(n)];weights={}
        allE=list(combinations(range(n),2));rng.shuffle(allE)
        for u,v in allE[:rng.randrange(n-1,min(len(allE),n+3)+1)]:
            G[u][v]=G[v][u]=tuple(sorted(rng.sample(range(1,7),rng.randrange(1,4))))
            weights[u,v]=rng.randrange(-8,9)
        for strict in (False,True):
            k=fcn(G,list(weights),strict)
            a=brute(G,weights,strict)
            b,num=solve(G,weights,strict,k)
            assert a==b,(G,weights,strict,k,a,b)
            checks+=1;doms+=num
print(f'{checks} strict/nonstrict exact signed-weight optima; {doms} prefix-product domains matched independent simple-path enumeration and unknown-F cardinality bounds')
