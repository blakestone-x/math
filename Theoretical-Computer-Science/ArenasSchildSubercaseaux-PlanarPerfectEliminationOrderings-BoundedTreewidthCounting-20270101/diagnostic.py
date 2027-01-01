# Exact diagnostic: introduce/forget/join order-state DP versus brute permutations.
from collections import defaultdict
from itertools import permutations,combinations
from math import comb,prod
import random

def dp_graph(n,edges,L,R,C,sep,blocks,joinmode):
    def edge(a,b):return tuple(sorted((a,b))) in edges
    def good_bag(o):
        for i,v in enumerate(o):
            if v in C:
                late=[u for u in o[i+1:] if edge(v,u)]
                if any(not edge(a,b) for a,b in combinations(late,2)):return False
        return True
    def introduce(T,u):
        W=defaultdict(int)
        for (o,g,l,r),cnt in T.items():
            for j in range(len(o)+1):
                oo=o[:j]+(u,)+o[j:]
                if not good_bag(oo) or any(v in C and v in r and edge(v,u) for v in o[:j]):continue
                for f in range(g[j]+1):
                    gg=g[:j]+(f,g[j]-f)+g[j+1:];W[oo,gg,l,r]+=cnt
        return W
    def forget(T,u):
        W=defaultdict(int)
        for (o,g,l,r),cnt in T.items():
            j=o.index(u)
            if u in L and u not in l and not any(edge(v,u) for v in o[:j]):continue
            if u in R and u not in r and not any(edge(v,u) for v in o[j+1:]):continue
            ll=(l-{u})|{v for v in o[j+1:] if edge(v,u)}
            rr=(r-{u})|{v for v in o[:j] if edge(v,u)}
            W[o[:j]+o[j+1:],g[:j]+(g[j]+g[j+1]+1,)+g[j+2:],frozenset(ll),frozenset(rr)]+=cnt
        return W
    def join(A,B):
        W=defaultdict(int)
        for (o,g,l,r),a in A.items():
            for (oo,gg,ll,rr),b in B.items():
                if o!=oo or r&rr&C:continue
                zz=tuple(x+y for x,y in zip(g,gg))
                W[o,zz,l|ll,r|rr]+=a*b*prod(comb(z,x) for z,x in zip(zz,g))
        return W
    def base():return {((),(0,),frozenset(),frozenset()):1}
    def intro(T,V):
        for u in V:T=introduce(T,u)
        return T
    def fgt(T,V):
        for u in V:T=forget(T,u)
        return T
    if joinmode:
        T=None
        for block in blocks:
            D=fgt(intro(base(),sep+block),block)
            T=D if T is None else join(T,D)
    else:
        T=intro(base(),sep)
        for block in blocks:T=fgt(intro(T,block),block)
    return sum(fgt(T,sep).values())

def brute(n,E,L,R,C):
    def edge(a,b):return tuple(sorted((a,b))) in E
    ans=0
    for order in permutations(range(n)):
        ok=True
        for i,v in enumerate(order):
            earlier=[u for u in order[:i] if edge(v,u)]
            later=[u for u in order[i+1:] if edge(v,u)]
            if (v in L and not earlier or v in R and not later or
                v in C and any(not edge(a,b) for a,b in combinations(later,2))):
                ok=False;break
        ans+=ok
    return ans

rng=random.Random(20270101);checks=0
for trial in range(36):
    n=rng.randrange(4,8);b=rng.randrange(0,min(3,n-2)+1)
    sep=tuple(range(b));split=(b+n)//2
    blocks=[tuple(range(b,split)),tuple(range(split,n))]
    choices=set(tuple(sorted(p)) for block in blocks for p in combinations(sep+block,2))
    E={e for e in sorted(choices) if rng.random()<.45}
    for L,R,C in [(set(),set(),set(range(n))),
                  (set(range(1,n)),set(),set()),
                  (set(range(1,n)),set(range(n-1)),set()),
                  ({i for i in range(n) if rng.random()<.5},
                   {i for i in range(n) if rng.random()<.5},
                   {i for i in range(n) if rng.random()<.5})]:
        ans=brute(n,E,L,R,C)
        for joinmode in [False,True]:
            val=dp_graph(n,E,L,R,C,sep,blocks,joinmode)
            assert val==ans,(E,L,R,C,sep,blocks,joinmode,val,ans)
            checks+=1
print({'graphs':36,'constraints_each':4,'decompositions_each':2,'checks':checks,'result':'PASS'})
