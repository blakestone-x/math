from itertools import product
from itertools import combinations_with_replacement
from functools import lru_cache

def pop(x): return x.bit_count()

def test(n, edges, odd):
    allv=(1<<n)-1
    con={}
    for A in range(1,allv+1):
        inside=[(u,v) for u,v in edges if A>>u&1 and A>>v&1]
        S=A&-A; prev=-1
        while S!=prev:
            prev=S
            for u,v in inside:
                if (S>>u&1) or (S>>v&1): S|=(1<<u)|(1<<v)
        if S==A: con[A]=pop(odd&A)-len(inside)+pop(A)-1
    if any(x<0 for x in con.values()): return None
    def direct(T):
        def visit(i, parent, available):
            if i==len(edges): return True
            u,v=edges[i]
            a,b=parent[u],parent[v]
            if a!=b and visit(i+1, tuple(a if x==b else x for x in parent), available): return True
            for w in set((u,v)):
                bit=1<<w
                if available&bit and visit(i+1,parent,available^bit): return True
            return False
        return visit(0,tuple(range(n)),odd&~T)
    sets=[T for T in range(allv+1) if T&~odd==0]
    feasible=[]
    for T in sets:
        pred=all(pop(T&A)<=d for A,d in con.items())
        assert pred==direct(T),(n,edges,odd,T)
        if pred: feasible.append(T)
    for D in sets:
        @lru_cache(None)
        def rank_reduction(A):
            return min([0]+[d-pop(D&B)+rank_reduction(A^B) for B,d in con.items() if B&A==B])
        rank=max(pop(T) for T in feasible if T&D==T)
        assert rank==pop(D)+rank_reduction(allv),(n,edges,odd,D)
    return len(sets),len(feasible)

for n in (1,2,3):
    poss=list(combinations_with_replacement(range(n),2))
    graphs=inputs=accepted=checks=independent=0
    for mult in product(range(3),repeat=len(poss)):
        E=[uv for uv,k in zip(poss,mult) for _ in range(k)]
        graphs+=1
        for odd in range(1<<n):
            inputs+=1
            q=test(n,E,odd)
            if q is not None:
                accepted+=1; checks+=q[0]; independent+=q[1]
    print(n,graphs,inputs,accepted,checks,independent)

