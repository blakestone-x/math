#!/usr/bin/env python3
# Exact diagnostic of minimal-cut induced-kernel fibers. Uses exhaustive labels and connectivity.
from itertools import combinations, product
import random

def comps(V,E):
    V=set(V); ans=[]
    while V:
        C={min(V)}; todo=list(C); V-=C
        while todo:
            u=todo.pop()
            D={v for v in V if tuple(sorted((u,v))) in E}
            V-=D; C|=D; todo+=list(D)
        ans.append(tuple(sorted(C)))
    return ans

def cuts(V,E,d):
    V=tuple(sorted(V)); E=set(E); out=set()
    if len(comps(V,E))>1:return {frozenset()}
    if len(V)<2:return out
    for a in range(1,1<<(len(V)-1)):
        L={v:((a>>i)&1) for i,v in enumerate(V)}
        F=frozenset((u,v) for u,v in E if L[u]!=L[v]); deg={v:0 for v in V}
        for u,v in F:deg[u]+=1;deg[v]+=1
        if max(deg.values())<=d and (not F or (len(comps([v for v in V if L[v]==0],E))==1 and len(comps([v for v in V if L[v]==1],E))==1)):out.add(F)
    return out

def local(C,S,L,E,d,free=False,unique=False):
    C=tuple(C); S=tuple(S)
    opts=[]
    if len(C)>2*d:
        masks=[0,(1<<len(C))-1] if not unique else [0]
    else:
        masks=range(1<<len(C)) if not unique else range(0,1<<len(C),2)
    for m in masks:
        B={v:(m>>i)&1 for i,v in enumerate(C)}; col=L|B
        V=set(C)|set(S); F=frozenset(e for e in E if set(e)<=V and set(e)&set(C) and col[e[0]]!=col[e[1]])
        D={v:0 for v in V}
        for u,v in F:D[u]+=1;D[v]+=1
        if any(D[v]>d for v in C) or (free and any(D[x] for x in S)):continue
        opts.append((B,F,tuple(D[x] for x in S)))
    return opts

def kernel(n,E,S,d):
    V=tuple(range(n)); S=tuple(S); E=set(E); C=comps(set(V)-set(S),E); marked=set(); C0=None; F0=None
    for Q in C:assert len(Q)*(len(Q)-1)//2==sum(e[0] in Q and e[1] in Q for e in E)
    attached={Q:{x for x in S if any(tuple(sorted((x,a))) in E for a in Q)} for Q in C}
    for x,y in combinations(S,2):
        marked.update([Q for Q in C if len(Q)>2*d and {x,y}<=attached[Q]][:2*d+1])
        marked.update([Q for Q in C if {x,y}<=attached[Q]][:2*d+1])
    for r in range(1,min(len(S),d+2)+1):
        for W in combinations(S,r):
            for a in product(range(2),repeat=r):
                L=dict(zip(W,a)); marked.update([Q for Q in C if len(Q)<=2*d and not local(Q,W,L,E,d,free=True)][:d*r+1])
    marked.update([Q for Q in C if not attached[Q]][:2])
    if S and len(comps(V,E))==1:
        L={x:0 for x in S}
        for Q in C:
            for B,F,cons in local(Q,S,L,E,d):
                if F and all(a<=d for a in cons) and len(comps([x for x in V if B.get(x,0)==0],E))==1 and len(comps([x for x in V if B.get(x,0)==1],E))==1:
                    C0=Q; F0=F;marked.add(Q);break
            if C0 is not None:break
    H=set(S)
    for Q in marked:
        if len(Q)<=2*d:H.update(Q);continue
        keep=set()
        for x in S:keep.update([a for a in Q if tuple(sorted((a,x))) in E][:d+1])
        keep.update([a for a in Q if a not in keep][:max(0,2*d+1-len(keep))]);H.update(keep)
    HE={e for e in E if set(e)<=H}
    if F0 is not None:assert F0<=HE
    return tuple(sorted(H)),HE,C,marked,F0

def check(n,E,S,d):
    V=tuple(range(n)); E=set(E); S=tuple(S)
    H,HE,C,marked,F0=kernel(n,E,S,d); hs=cuts(H,HE,d); gs=cuts(V,E,d)
    if len(comps(V,E))>1:
        assert gs=={frozenset()} and hs==gs
        return 1,len(H)<n,0
    assert (len(comps(V,E))==1)==(len(comps(H,HE))==1)
    if F0 is not None:assert F0 in hs
    # Generate each fiber by exact label decoding and local DFS.
    seen=set(); extra=0
    def lifts(R,empty_filter):
        L={}
        for hcomp in comps(H,HE):
            L[hcomp[0]]=0; todo=[hcomp[0]]
            while todo:
                x=todo.pop()
                for y in hcomp:
                    e=tuple(sorted((x,y)))
                    if e in HE:
                        v=L[x]^(e in R)
                        if y in L:assert L[y]==v
                        else:L[y]=v;todo.append(y)
        c0=tuple(d-sum(x in e for e in R) for x in S)
        both=len({L[x] for x in S})==2
        if not both and R and S:
            # One side misses S, no unmarked component can enter it.
            assert R in gs
            return [R]
        for Q in marked:
            if len(Q)>2*d:
                a=L[next(x for x in Q if x in H)]
                for x in Q:L[x]=a
        subE={e for e in E if set(e)<=set(L)}
        assert frozenset(e for e in subE if L[e[0]]!=L[e[1]])==R
        rows=[]
        for Q in C:
            if Q in marked:continue
            unique=not any(tuple(sorted((x,y))) in E for x in Q for y in S)
            opt=local(Q,S,{x:L[x] for x in S},E,d,unique=unique)
            if both:
                opt=[(B,F,c) for B,F,c in opt if all(any(L[x]==lab and B[y]==lab and tuple(sorted((x,y))) in E for x in S for y in Q) for lab in set(B.values()))]
            assert any(all(a==0 for a in c) for B,F,c in opt)
            rows.append(opt)
        out=[]
        def walk(i,rem,F):
            if i==len(rows):
                if F or not empty_filter:out.append(F)
                return
            for B,J,c in rows[i]:
                if all(a<=b for a,b in zip(c,rem)):walk(i+1,tuple(b-a for a,b in zip(c,rem)),F|J)
        walk(0,c0,R)
        assert len(set(out))==len(out)
        return out
    for R in hs:
        fs=lifts(R,False)
        assert fs
        if R==F0:
            more=[]
            for Q in C:
                if Q in marked:continue
                for B,F,c in local(Q,S,{x:0 for x in S},E,d):
                    if F and all(a<=d for a in c) and len(comps([x for x in V if B.get(x,0)==0],E))==1 and len(comps([x for x in V if B.get(x,0)==1],E))==1:more.append(F)
            extra+=len(more);fs+=more
        assert len(set(fs))==len(fs)
        assert all(F in gs and F not in seen for F in fs)
        seen.update(fs)
    assert seen==gs,(n,E,S,d,H,hs,gs-seen,seen-gs)
    return len(gs),len(H)<n,extra

rng=random.Random(291230);count=sols=shrinks=extras=0
# All labelled graphs on at most five vertices, every valid cluster modulator.
for n in range(1,6):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        E={e for i,e in enumerate(pairs) if mask>>i&1}
        for a in range(1<<n):
            S=tuple(i for i in range(n) if a>>i&1)
            if any(len(Q)*(len(Q)-1)//2!=sum(e[0] in Q and e[1] in Q for e in E) for Q in comps(set(range(n))-set(S),E)):continue
            for d in (1,2):
                z,r,t=check(n,E,S,d);count+=1;sols+=z;shrinks+=r;extras+=t
print('exhaustive valid graph-modulator-d triples:',count,'solutions:',sols,'strict shrinks:',shrinks,'extra-fiber solutions:',extras,flush=True)
# Cluster-generated random instances with many repeated types and large cliques.
for trial in range(250):
    s=rng.randrange(1,4);S=tuple(range(s));n=s;E={e for e in combinations(S,2) if rng.randrange(3)==0}
    for u in range(rng.randrange(2,8)):
        sz=min(rng.randrange(1,5),15-n)
        if sz<=0:break
        C=tuple(range(n,n+sz));n+=sz;E.update(combinations(C,2))
        for x in S:
            for y in C:
                if rng.randrange(4)==0:E.add((x,y))
    d=rng.randrange(1,4);z,r,t=check(n,E,S,d);count+=1;sols+=z;shrinks+=r;extras+=t
print('total graph-modulator-d triples:',count,'solutions:',sols,'strict shrinks:',shrinks,'extra-fiber solutions:',extras,flush=True)
