"""All nine hull sites active; exactly eight marks."""
from itertools import combinations
from collections import Counter
import sys

H=range(9)
edges=list(combinations(H,2))
D9=[tuple((k+s*i)%9 for i in H) for k in H for s in (1,-1)]

def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E))
def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def graphs(G,tail):
    A={i for e in G for i in e}
    if len(A)==9 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in [8]:
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)

cnt=0
for G,A in graphs(set(),edges):
    for M in marks(G):
        cnt+=1
        assert max(sum(i in e for e in G) for i in H)==2
        assert any(len(set().union(*r))==8 for r in combinations(G,4))
        assert all(tuple(sorted((i,(i+1)%9))) not in G|M for i in H)
        print(show(G),show(M))
assert cnt==5

