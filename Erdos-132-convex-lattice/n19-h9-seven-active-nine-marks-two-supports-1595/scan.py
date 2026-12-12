"""Exactly seven diameter endpoints on a strict nonagon; nine or more marks."""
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
    if len(A)==7 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in range(9,len(cand)+1):
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)

def decode(s,v):
    return {tuple(sorted([v[int(i)],v[int(j)]])) for i,j in zip(s[::2],s[1::2])}

def classify(G,A,M):
    U={e for e in M if set(e)<=A}
    inactive=set(H)-A
    cross=tuple(sorted(inactive)) in M
    if len(U)<6:
        assert len(M)==9 and len(U) in (4,5)
        assert cross==(len(U)==4)
        for i in inactive:
            assert len({sum(e)-i for e in M if i in e}&A)==2
        return "residual"+str(len(U)),sorted(A),[]
    cycle=sorted(A)
    if len(U)==7:
        assert G=={tuple(sorted((cycle[i],cycle[(i+3)%7]))) for i in range(7)}
        assert U=={tuple(sorted((cycle[i],cycle[(i+2)%7]))) for i in range(7)}
        assert len(M)==9
        return "C7",cycle,[]
    assert len(U)==6 and not cross and len(M) in (9,10)
    patterns=[("03041526","020514162536"),("0304141526","020513162536"),
              ("030414152526","020513162436")]
    for mode,(g,u) in enumerate(patterns):
        for s in (1,-1):
            for k in range(7):
                v=[cycle[(k+s*i)%7] for i in range(7)]
                if G!=decode(g,v) or U!=decode(u,v):continue
                hits=[]
                for t in sorted(inactive):
                    pair={sum(e)-t for e in M if t in e}
                    if len(pair)!=2:continue
                    i,=[i for i in range(7) if pair=={v[i],v[(i+1)%7]}]
                    assert i in (set(range(mode,3))|set(range(4+mode,7)))
                    m=i+4 if i<3 else i-4
                    assert (s*(t-v[m]))%9<(s*(v[(m+1)%7]-v[m]))%9
                    assert {tuple(sorted((v[i],v[m]))),
                            tuple(sorted((v[(i+1)%7],v[(m+1)%7])))}<=G
                    assert {tuple(sorted((v[i],v[(m+1)%7]))),
                            tuple(sorted((v[(i+1)%7],v[m])))}<=U
                    hits.append((t,i,m))
                assert len(hits)==len(M)-8
                return "mode"+str(mode),v,hits
    raise AssertionError((G,M))

ct=Counter()
gc=0
for G,A in graphs(set(),edges):
    gc+=1
    for M in marks(G):
        name,v,hits=classify(G,A,M)
        ct[len(M),name]+=1
        if "--ledger" in sys.argv:
            print(show(G),show(M),name,''.join(map(str,v)),hits)
print("graphs",gc)
print("labels",sum(ct.values()),sorted(ct.items()))
