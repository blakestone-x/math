"""Exact finite diagnostic for the reciprocal-arc edge-count gadget."""
from itertools import product, combinations
from random import Random
from collections import Counter
rng = Random(618391)
def E(u,v):
    return frozenset((u,v))
def check(q, B, pats):
    labels=[(i,s) for i in range(q) for s in range(2)]
    D=q
    T={}
    own={}
    vs={}
    for a in labels:
        i,s=a
        vs[a]=[]
        for P in pats[i]:
            v=('v',i,s,P)
            vs[a].append(v); own[v]=a
            T[v]={(j,t) for j in P for t in range(2)}
    z=[('z',j) for j in range(D)]
    C={a:set(vs[a])|{v for v in own if a in T[v]}|set(z)|{('g',a)} for a in labels}
    F=[{z[j],('h',j)}|{v for v in own if j<D-len(T[v])//2} for j in range(D)]
    host={E(u,v) for u,v in combinations(own,2)}
    host|={E(v,w) for v in own for w in z}
    host|={E(v,('g',a)) for a in labels for v in vs[a]}
    host|={E(z[j],('h',j)) for j in range(D)}
    def centers(S):
        return {v for v in S if all(E(v,w) in host for w in S-{v})}
    for a in labels: assert centers(C[a])==set(vs[a])
    E0=set()
    for j,S in enumerate(F):
        assert z[j] in centers(S)
        for v in centers(S):
            assert {E(v,w) for w in S-{v}}=={E(z[j],w) for w in S-{z[j]}}
        E0|={E(z[j],v) for v in S-{z[j]}}
    ell=len(E0)+sum(len(C[a])-1 for a in labels)-len(labels)*D
    # Independently solve the original grouped edge-CSP.
    sat=any(all((j in P[i])==(i in P[j]) for i,j in B)
            for P in product(*pats))
    found=False; tried=0
    for chosen in product(*(vs[a] for a in labels)):
        U=E0.copy()
        for a,v in zip(labels,chosen):
            U|={E(v,w) for w in C[a]-{v}}
        assert U<=host
        A={(a,b) for a,v in zip(labels,chosen) for b in T[v]}
        asymmetric=sum((b,a) not in A for a,b in A)
        assert 2*(len(U)-ell)==asymmetric
        found|=len(U)<=ell
        tried+=1
    assert found==sat
    return tried,sat
stats=Counter()
for q in (1,2,3,4):
    allB=list(combinations(range(q),2))
    for _ in range(75):
        B=[(i,j) for i,j in allB if rng.randrange(2)]
        pats=[]
        for i in range(q):
            nei=[j for j in range(q) if tuple(sorted((i,j))) in B]
            P=[tuple(j for j,b in zip(nei,bits) if b) for bits in product(range(2), repeat=len(nei))]
            # Keep small nonempty exact pattern lists.
            pats.append(rng.sample(P,rng.randint(1,min(3,len(P)))))
        tried,sat=check(q,B,pats)
        stats['instances']+=1; stats['center_choices']+=tried; stats['yes']+=sat
print(dict(stats), 'all exact')
