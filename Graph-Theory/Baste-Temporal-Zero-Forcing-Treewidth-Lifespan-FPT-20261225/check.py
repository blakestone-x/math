from itertools import product
from random import Random
from collections import defaultdict

def brute(n,T,edges,weights):
    best=sum(weights)
    for mask in range(1<<n):
        c=sum(weights[v] for v in range(n) if mask>>v&1)
        if c>=best: continue
        A={v for v in range(n) if mask>>v&1}
        for t in range(1,T+1):
            hit=set()
            for u in A:
                nbr={v for (a,b),times in edges.items() if t in times
                     for v in ([b] if a==u else [a] if b==u else [])}
                cand=nbr-A
                if len(cand)==1: hit.update(cand)
            A|=hit
        if len(A)==n:best=c
    return best

def dp(n,T,edges,weights,parent,hubmode):
    caps={u:tuple(range(min(2,sum(u in e and t in et for e,et in edges.items()))+1)
                  for t in range(1,T+1)) for u in range(n)}
    guesses={u:list(product(range(T+1),product(*caps[u]))) for u in range(n)}
    children=[[] for _ in range(n)]
    for u in range(1,n):children[parent[u]].append(u)
    def put(tab,key,c):tab[key]=min(tab.get(key,10**9),c)
    def intro(B,D,u):
        j=sum(x<u for x in B);out={}
        for key,cost in D.items():
            for a,g in guesses[u]:
                put(out,key[:j]+((a,g,(0,)*T,0),)+key[j:],cost)
        return B[:j]+(u,)+B[j:],out
    def edge(B,D,u,v,active):
        i,j=B.index(u),B.index(v);out={}
        for key,cost in D.items():
            a,g,h,b=key[i];aa,gg,hh,bb=key[j]
            h=tuple(min(2,z+(t in active and aa>=t)) for t,z in enumerate(h,1))
            hh=tuple(min(2,z+(t in active and a>=t)) for t,z in enumerate(hh,1))
            if any(z>q for z,q in zip(h,g)) or any(z>q for z,q in zip(hh,gg)):continue
            b=b or (a>0 and aa<a and a in active and gg[a-1]==1)
            bb=bb or (aa>0 and a<aa and aa in active and g[aa-1]==1)
            new=list(key);new[i]=(a,g,h,int(b));new[j]=(aa,gg,hh,int(bb))
            put(out,tuple(new),cost)
        return B,out
    def forget(B,D,u):
        j=B.index(u);out={}
        for key,cost in D.items():
            a,g,h,b=key[j]
            if g==h and (a==0 or b):put(out,key[:j]+key[j+1:],cost+(weights[u] if a==0 else 0))
        return B[:j]+B[j+1:],out
    def join(B,D,E):
        groups=defaultdict(list)
        for key,cost in E.items():groups[tuple(s[:2] for s in key)].append((key,cost))
        out={}
        for key,cost in D.items():
            for k2,c2 in groups[tuple(s[:2] for s in key)]:
                new=[];valid=True
                for (a,g,h,b),(_,_,hh,bb) in zip(key,k2):
                    h3=tuple(min(2,z+zz) for z,zz in zip(h,hh))
                    if any(z>q for z,q in zip(h3,g)):valid=False;break
                    new.append((a,g,h3,b|bb))
                if valid:put(out,tuple(new),cost+c2)
        return out
    introduced=set()
    def rec(v):
        wanted={v}
        if v: wanted.add(parent[v])
        if hubmode:wanted.add(0)
        B=();D={():0}
        for u in sorted(wanted):B,D=intro(B,D,u)
        for c in children[v]:
            BC,DC=rec(c); BC,DC=forget(BC,DC,c)
            for u in sorted(wanted-set(BC)):BC,DC=intro(BC,DC,u)
            assert B==BC
            D=join(B,D,DC)
        if v:
            for u in {parent[v]}|({0} if hubmode else set()):
                e=tuple(sorted((u,v)))
                if e in edges:
                    assert e not in introduced
                    introduced.add(e);B,D=edge(B,D,u,v,edges[e])
        return B,D
    B,D=rec(0);B,D=forget(B,D,0)
    assert not B and introduced==set(edges)
    return D[()]

rng=Random(20261225);cases=0
for T,hubmode,reps,nmax in [(1,False,120,10),(1,True,120,8),(2,False,60,8),(2,True,12,5),(3,False,15,5),(0,False,10,7)]:
    for _ in range(reps):
        n=rng.randint(1,nmax)
        parent=[None]+[rng.randrange(i) for i in range(1,n)]
        possible={tuple(sorted((i,parent[i]))) for i in range(1,n)}
        if hubmode:possible|={(0,i) for i in range(1,n)}
        edges={}
        for e in sorted(possible):
            ts={t for t in range(1,T+1) if rng.random()<.63}
            if ts:edges[e]=ts
        for weights in ([1]*n,[rng.randrange(5) for _ in range(n)]):
            got=dp(n,T,edges,weights,parent,hubmode)
            want=brute(n,T,edges,weights)
            assert got==want,(n,T,edges,weights,parent,hubmode,got,want)
            cases+=1
print("PASS",cases,"independently simulated weighted/unweighted cases, actual introduce/edge/forget/join DP")
