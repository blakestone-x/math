#!/usr/bin/env python3
"""Exact class-subgroup tiling enumeration for A5, PSL2(7), A6, PSL2(11).
All overgroups of each representative centralizer are generated exhaustively.
"""
from itertools import permutations, product
from array import array
from collections import deque, Counter
from time import perf_counter

def alternating(n):
    P=[p for p in permutations(range(n)) if sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))%2==0]
    e=tuple(range(n)); idx={p:i for i,p in enumerate(P)}
    tab=[array('H',[idx[tuple(a[b[i]] for i in range(n))] for b in P]) for a in P]
    return tab,idx[e]

def psl_prime(p):
    def canon(a):
        return min(a,tuple((-x)%p for x in a))
    G=sorted(set(canon((a,b,c,d)) for a,b,c,d in product(range(p),repeat=4) if (a*d-b*c)%p==1))
    idx={g:i for i,g in enumerate(G)}
    def mul(x,y):
        a,b,c,d=x;e,f,g,h=y
        return canon(((a*e+b*g)%p,(a*f+b*h)%p,(c*e+d*g)%p,(c*f+d*h)%p))
    tab=[array('H',[idx[mul(x,y)] for y in G]) for x in G]
    return tab,idx[canon((1,0,0,1))]

EXPECTED={
    "A5": {2:{12:1},3:{},5:{10:1}},
    "PSL2(7)": {2:{},3:{24:2},4:{8:1,24:2},7:{21:1}},
    "A6": {2:{},3:{36:1},4:{},5:{60:2}},
    "PSL2(11)": {2:{},3:{},5:{60:2},6:{},11:{55:1}},
}

def analyze(name,tab,e):
    n=len(tab); allg=set(range(n)); inv=[next(j for j in range(n) if tab[i][j]==e) for i in range(n)]
    def gen(gens):
        have={e}; todo=[e]
        while todo:
            a=todo.pop()
            for g in gens:
                b=tab[a][g]
                if b not in have:have.add(b);todo.append(b)
        return frozenset(have)
    def gset(H):
        have=frozenset([e]); gs=[]
        for x in H:
            if x not in have:
                gs.append(x);have=gen(gs)
        assert have==H
        return tuple(gs)
    def order(x):
        k=1;a=x
        while a!=e:k+=1;a=tab[a][x]
        return k
    def overgroups(C):
        C=frozenset(C); seen={C}; q=deque([(C,gset(C))])
        while q:
            H,gens=q.popleft()
            yield H
            if len(H)==n:continue
            rem=set(allg-H)
            while rem:
                g=min(rem)
                K=gen(gens+(g,))
                if K not in seen:
                    seen.add(K);q.append((K,gens+(g,)))
                # Every member of gH yields the same generated overgroup.
                rem.difference_update(tab[g][h] for h in H)
    def tile(X,H):
        if len(X)*len(H)%n:return False
        r=len(X)*len(H)//n
        rem=set(allg)
        while rem:
            g=next(iter(rem)); coset={tab[g][h] for h in H}
            if len(coset&X)!=r:return False
            rem.difference_update(coset)
        return True
    def htype(H):
        return '/'.join(f"{k}:{v}" for k,v in sorted(Counter(order(x) for x in H).items()))
    todo=set(allg); print(name,n,flush=True)
    while todo:
        x=min(todo);X={tab[tab[g][x]][inv[g]] for g in allg};todo.difference_update(X)
        C={g for g in allg if tab[g][x]==tab[x][g]}
        assert len(X)*len(C)==n
        if x==e:continue
        nH=0; hits=Counter(); candidates=Counter()
        for H in overgroups(C):
            nH+=1; candidates[len(H)]+=1
            if len(H)<n and tile(X,H):
                hits[(len(H),len(H)//len(C),htype(H))]+=1
        actual=Counter()
        for (size,r,hist),count in hits.items():actual[size]+=count
        assert dict(actual)==EXPECTED[name][order(x)], (name,order(x),actual)
        # For each listed size, *every* candidate containing C has passed.
        assert all(candidates[size]==count for size,count in actual.items())
        print("order",order(x),"class",len(X),"C",len(C),"overgroups",nH,
              "candidate_sizes",dict(sorted(candidates.items())),
              "tiling_H_(size,r,order_hist):count",dict(hits),flush=True)

if __name__=="__main__":
    for name,model in [("A5",lambda:alternating(5)),("PSL2(7)",lambda:psl_prime(7)),("A6",lambda:alternating(6)),("PSL2(11)",lambda:psl_prime(11))]:
        t=perf_counter();analyze(name,*model());print("elapsed",round(perf_counter()-t,3),flush=True)
    print("ALL EXACT CLASSIFICATION ASSERTIONS PASSED.")
