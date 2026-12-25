from itertools import product
from collections import defaultdict
from random import Random

def brute(n,T,edges,weights):
    best=sum(weights)
    for mask in range(1<<n):
        cost=sum(weights[v] for v in range(n) if mask>>v&1)
        if cost>=best:continue
        A={v for v in range(n) if mask>>v&1}
        for t in range(1,T+1):
            while True:
                hit=set()
                for u in A:
                    N={v for (a,b),times in edges.items() if t in times
                       for v in ([b] if a==u else [a] if b==u else [])}
                    D=N-A
                    if len(D)==1:hit.update(D)
                if not hit:break
                A|=hit
        if len(A)==n:best=cost
    return best

def dp(n,T,edges,weights,parent,hubmode):
    children=[[] for _ in range(n)]
    for u in range(1,n):children[parent[u]].append(u)
    def put(D,key,c):D[key]=min(c,D.get(key,10**9))
    def insert(P,x):
        for i in range(len(P)):
            yield P[:i]+(tuple(sorted(P[i]+(x,))),)+P[i+1:]
        for i in range(len(P)+1):
            yield P[:i]+((x,),)+P[i:]
    def idx(P,x):return next(i for i,c in enumerate(P) if x in c)
    def intro(B,D,u):
        j=sum(v<u for v in B);out={}
        # I token (u,0), F token (u,1) within their snapshot partition.
        for (state,ordr),cost in D.items():
            for a in range(T+1):
                for mask in range(1<<T):
                    if any(mask>>(t-1)&1 and a>t for t in range(1,T+1)):continue
                    ops=[ordr]
                    for t in range(1,T+1):
                        for kind in ([0] if a==t else [])+([1] if mask>>(t-1)&1 else []):
                            ops=[O[:t-1]+(P,)+O[t:] for O in ops for P in insert(O[t-1],(u,kind))]
                    for O in ops:
                        if a>0 and mask>>(a-1)&1 and idx(O[a-1],(u,0))>=idx(O[a-1],(u,1)):continue
                        key=(state[:j]+((a,mask,(0,)*T,0),)+state[j:],O)
                        put(out,key,cost)
        return B[:j]+(u,)+B[j:],out
    def edge(B,D,u,v,active):
        i,j=B.index(u),B.index(v);out={}
        for (state,O),cost in D.items():
            a,m,h,b=state[i];aa,mm,hh,bb=state[j]
            opts=[(h,hh,b,bb)]
            for t in sorted(active):
                new=[];fu=(m>>(t-1))&1;fv=(mm>>(t-1))&1;P=O[t-1]
                for wu,wv in product(range(fu+1),range(fv+1)):
                    def legal(source,target,ta,f,w):
                        if not f:return not w
                        if w:return ta==t and idx(P,(target,0))==idx(P,(source,1))
                        return ta<t or (ta==t and idx(P,(target,0))<idx(P,(source,1)))
                    if not legal(u,v,aa,fu,wu) or not legal(v,u,a,fv,wv):continue
                    for H,HH,Bb,BB in opts:
                        if H[t-1]+wu>1 or HH[t-1]+wv>1:continue
                        new.append((H[:t-1]+(H[t-1]+wu,)+H[t:],HH[:t-1]+(HH[t-1]+wv,)+HH[t:],Bb|wv,BB|wu))
                opts=new
                if not opts:break
            for H,HH,Bb,BB in opts:
                x=list(state);x[i]=(a,m,H,Bb);x[j]=(aa,mm,HH,BB)
                put(out,(tuple(x),O),cost)
        return B,out
    def forget(B,D,u):
        j=B.index(u);out={}
        for (state,O),cost in D.items():
            a,m,h,b=state[j]
            if (a and not b) or any(h[t-1]!=(m>>(t-1)&1) for t in range(1,T+1)):continue
            P=tuple(tuple(c2 for c in P1 if (c2:=tuple(x for x in c if x[0]!=u))) for P1 in O)
            put(out,(state[:j]+state[j+1:],P),cost+(weights[u] if a==0 else 0))
        return B[:j]+B[j+1:],out
    def join(B,D,E):
        group=defaultdict(list)
        for (s,O),c in E.items():group[(tuple(z[:2] for z in s),O)].append((s,c))
        out={}
        for (s,O),c in D.items():
            for s2,c2 in group[(tuple(z[:2] for z in s),O)]:
                new=[];ok=True
                for (a,m,h,b),(_,_,hh,bb) in zip(s,s2):
                    h3=tuple(x+y for x,y in zip(h,hh))
                    if any(z>1 for z in h3):ok=False;break
                    new.append((a,m,h3,b|bb))
                if ok:put(out,(tuple(new),O),c+c2)
        return out
    introduced=set()
    def rec(v):
        wanted={v}
        if v:wanted.add(parent[v])
        if hubmode:wanted.add(0)
        B=();D={((),((),)*T):0}
        for u in sorted(wanted):B,D=intro(B,D,u)
        for c in children[v]:
            BC,DC=rec(c);BC,DC=forget(BC,DC,c)
            for u in sorted(wanted-set(BC)):BC,DC=intro(BC,DC,u)
            assert BC==B
            D=join(B,D,DC)
        if v:
            for u in {parent[v]}|({0} if hubmode else set()):
                e=tuple(sorted((u,v)))
                if e in edges:
                    assert e not in introduced;introduced.add(e)
                    B,D=edge(B,D,u,v,edges[e])
        return B,D
    B,D=rec(0);B,D=forget(B,D,0)
    assert not B and introduced==set(edges)
    return D[((),((),)*T)]

rng=Random(2026122502);cases=0
for T,hubmode,reps,nmax in [(0,False,5,7),(1,False,70,9),(1,True,30,7),(2,False,20,5),(2,True,3,4)]:
    for _ in range(reps):
        n=rng.randint(1,nmax);parent=[None]+[rng.randrange(i) for i in range(1,n)]
        poss={tuple(sorted((i,parent[i]))) for i in range(1,n)}
        if hubmode:poss|={(0,i) for i in range(1,n)}
        edges={}
        for e in sorted(poss):
            ts={t for t in range(1,T+1) if rng.random()<.65}
            if ts:edges[e]=ts
        for weights in ([1]*n,[rng.randrange(5) for _ in range(n)]):
            got=dp(n,T,edges,weights,parent,hubmode);want=brute(n,T,edges,weights)
            assert got==want,(n,T,edges,weights,parent,hubmode,got,want)
            cases+=1
print("PASS",cases,"weighted/unweighted full closure actual ordered-event DP vs brute greedy closure")
