"""At least eight diameter endpoints on a strict nonagon; nine or more marks."""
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
    if len(A)>=8 and tuple(sorted(G))==min(perm(G,v) for v in D9):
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
    if len(A)==9:
        assert G=={tuple(sorted((i,(i+4)%9))) for i in H}
        assert M=={tuple(sorted((i,(i+3)%9))) for i in H}
        return "C9",range(9)
    t,=set(H)-A
    hits={sum(e)-t for e in M if t in e}
    U={e for e in M if t not in e}
    cycle=[(t+1+i)%9 for i in range(8)]
    a,b=cycle[3:5]
    assert hits in ({a},{b},{a,b})
    if len(M)==10:assert hits=={a,b}
    if len(G)==7:
        N=[{sum(e)-i for e in G if i in e} for i in H]
        path=[min(i for i in A if len(N[i])==1)]
        while N[path[-1]]-set(path):
            j,=N[path[-1]]-set(path)
            path.append(j)
        assert len(path)==8 and U==decode("03142536470617",path)
        return "P8",path
    for s in (1,-1):
        for k in range(8):
            v=[cycle[(k+s*i)%8] for i in range(8)]
            if G==decode("030414152637",v) and U==decode("05131625273647",v):
                assert len(M)==9
                return "P6",v
            d=decode("04152637",v)
            u=decode("03051416252747",v)
            e=decode("36",v)
            if G==d and U==u|e:return "chain1",v
            if U!=u or G not in (d,d|e):continue
            assert hits=={a,b} and len(M)==9
            i,= [i for i in range(8) if {v[i],v[(i+1)%8]}==hits]
            assert {v[(i+4)%8],v[(i+5)%8]}=={cycle[7],cycle[0]}
            return ("chain0" if G==d else "chain2"),v
    raise AssertionError((G,M))

ct=Counter()
gc=Counter()
for G,A in graphs(set(),edges):
    gc[len(A)]+=1
    for M in marks(G):
        name,v=classify(G,A,M)
        ct[len(M),name]+=1
        if "--ledger" in sys.argv:
            print(show(G),show(M),name,''.join(map(str,v)))
print("graphs",sorted(gc.items()))
print("labels",sum(ct.values()),sorted(ct.items()))
