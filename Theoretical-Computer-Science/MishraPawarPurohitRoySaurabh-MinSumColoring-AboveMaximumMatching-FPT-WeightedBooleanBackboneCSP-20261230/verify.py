"""Finite diagnostics for matching-block excess and recursive exception capture."""
from itertools import product,combinations
from random import Random

def max_matching(n,edges):
    E=set(edges)
    def rec(S):
        if not S:return []
        v=min(S);T=S-{v};best=rec(T)
        for u in T:
            if tuple(sorted((u,v))) in E:
                a=[(v,u)]+rec(T-{u})
                if len(a)>len(best):best=a
        return best
    return rec(set(range(n)))

def min_sum(n,edges):
    # Independent partition enumeration; order color classes by decreasing size.
    E=set(edges);blocks=[];best=n*(n+1)//2
    def rec(i):
        nonlocal best
        if i==n:
            size=sorted(map(len,blocks),reverse=True)
            best=min(best,sum((j+1)*s for j,s in enumerate(size)));return
        for B in blocks:
            if all((j,i) not in E for j in B):
                B.append(i);rec(i+1);B.pop()
        blocks.append([i]);rec(i+1);blocks.pop()
    rec(0);return best

def block_decision(n,edges,M,K):
    E=set(edges);used={v for uv in M for v in uv}
    blocks=list(M)+[(v,) for v in range(n) if v not in used]
    labels=[]
    for B in blocks:
        opts=[]
        for a in product(range(1,K+3),repeat=len(B)):
            if len(B)==2 and a[0]==a[1]:continue
            w=sum(a)-(3 if len(B)==2 else 1)
            if w<=K:opts.append((a,w))
        labels.append(opts)
    # Test parity-relation claim on every actual crossing block pair.
    for i,B in enumerate(blocks):
        for j,C in enumerate(blocks[:i]):
            cross=[(a,b) for a in range(len(B)) for b in range(len(C)) if tuple(sorted((B[a],C[b]))) in E]
            if not cross:continue
            r=set()
            for a,b in product(range(2),repeat=2):
                x=(a+1,2-a) if len(B)==2 else (a+1,)
                y=(b+1,2-b) if len(C)==2 else (b+1,)
                if all(x[u]!=y[v] for u,v in cross):r.add((a,b))
            assert r in [set(),{(0,0),(1,1)},{(0,1),(1,0)}]
    col={}
    def rec(i,rem):
        if i==len(blocks):return True
        for a,w in labels[i]:
            if w>rem:continue
            if any(tuple(sorted((u,v))) in E and c==d for u,c in zip(blocks[i],a) for v,d in col.items()):continue
            col.update(zip(blocks[i],a))
            ans=rec(i+1,rem-w)
            for v in blocks[i]:del col[v]
            if ans:return True
        return False
    return rec(0,K)

def induced_components(V,edges):
    adj={v:set() for v in V}
    for u,v in edges:
        if u in V and v in V:adj[u].add(v);adj[v].add(u)
    out=[];remaining=set(V)
    while remaining:
        v=min(remaining);P={v};Q=[v]
        for u in Q:
            for w in adj[u]-P:P.add(w);Q.append(w)
        remaining-=P;out.append(P)
    return out

def feasible(V,L,cost,rel,K):
    ordered=sorted(V);out=[]
    for seq in product(*(L[v] for v in ordered)):
        a=dict(zip(ordered,seq));w=sum(cost[v][a[v]] for v in ordered)
        if w<=K and all((a[u],a[v]) in R for (u,v),R in rel.items() if u in V and v in V):
            out.append((a,w,frozenset(v for v in V if a[v]>=2)))
    return out

def capture(V,L,cost,rel,K,d):
    # For tiny graphs use the exact union of all minimal A-B separators
    # instead of the cited FPT torso-superset algorithm.
    if K==0:return set()
    A={v for v in V if 1 not in L[v]};B={v for v in V if 0 not in L[v]}
    def separates(Z):
        return all(not(P&A and P&B) for P in induced_components(V-Z,rel))
    if separates(set()):return set()
    C0=set()
    for k in range(1,min(K,len(V))+1):
        for S in map(set,combinations(sorted(V),k)):
            if separates(S) and not any(separates(S-{v}) for v in S):C0|=S
    if not C0:return set()
    C=set(C0)
    for P in induced_components(V-C0,rel):
        N=sorted({u for u in C0 for v in P if (min(u,v),max(u,v)) in rel})
        for a in product(range(d),repeat=len(N)):
            theta=dict(zip(N,a));L2={}
            for v in P:
                L2[v]=[l for l in L[v] if all(((theta[u],l) if u<v else (l,theta[u])) in rel[min(u,v),max(u,v)] for u in N if (min(u,v),max(u,v)) in rel)]
            for k in range(K):C|=capture(P,L2,cost,rel,k,d)
    return C

if __name__=='__main__':
    count=dec=0
    for n in range(1,6):
        allE=list(combinations(range(n),2))
        for mask in range(1<<len(allE)):
            E=[e for j,e in enumerate(allE) if mask>>j&1]
            M=max_matching(n,E);opt=min_sum(n,E);count+=1
            for k in range(4):
                assert block_decision(n,E,M,k)==(opt<=n+len(M)+k),(n,E,M,k,opt)
                dec+=1
    print('labelled graph block encodings',count,'budget comparisons',dec)
    rng=Random(20261230);yes=0;minimal=0;exceptions=0
    for _ in range(500):
        n=rng.randrange(1,8);V=set(range(n));d=4;K=rng.randrange(4)
        L={v:[a for a in range(d) if rng.random()<.75] for v in V}
        cost={v:[0,0,rng.randrange(1,4),rng.randrange(1,4)] for v in V}
        rel={}
        for u,v in combinations(V,2):
            if rng.random()<.4:
                rel[u,v]={(0,0),(1,1)}|{(a,b) for a,b in product(range(d),repeat=2) if max(a,b)>=2 and rng.random()<.65}
        sol=feasible(V,L,cost,rel,K)
        Ssets={s for _,_,s in sol};mins=[s for s in Ssets if not any(t<s for t in Ssets)]
        C=capture(V,L,cost,rel,K,d)
        assert all(s<=C for s in mins)
        assert bool(sol)==any(s<=C for _,_,s in sol)
        yes+=bool(sol);minimal+=len(mins);exceptions+=sum(map(len,mins))
    print('weighted equality-backbone recursion',500,'yes',yes,'minimal sets',minimal,'exception vertices',exceptions)
    print('finite capture uses exact union of minimal separators, not a replacement for cited FPT torso construction')
