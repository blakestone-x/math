"""The inactive noncenter and at least nine marks, no site-layout tests."""
from itertools import combinations
from collections import Counter
import sys

H=range(9)
C=range(8)
J0={(0,7)}|{(i,i+1) for i in range(7)}
edges=list(combinations(H,2))
inside=set(combinations(C,2))
def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E))

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len(N[i])>=2 or len(N[j])>=2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for markset in (a for k in (9,10) for a in combinations(cand,k)):
        if not all(diagonal(e,f,G,1) for e,f in combinations(markset,2)):continue
        M=set(markset)
        for i in H:
            hits={sum(e)-i for e in M if i in e}
            L=sorted(hits|N[i],key=lambda j:(j-i)%9)
            if any(j!=8 and j in hits for j in L[1:-1]):break
            if i==8 and len(hits)>=2 and tuple(sorted(hits)) not in J0:break
        else:yield M

def decode(s,v):
    return {tuple(sorted([v[int(i)],v[int(j)]])) for i,j in zip(s[::2],s[1::2])}
def classify(G,M,N):
    hits={sum(e)-8 for e in M if 8 in e}
    assert hits in ({3},{4},{3,4})
    U=M&inside
    if len(G)==7:
        path=[min(i for i in C if len(N[i])==1)]
        while N[path[-1]]-set(path):
            j,=N[path[-1]]-set(path)
            path.append(j)
        assert len(path)==8 and U==decode("03142536470617",path)
        return "P8",path
    for s in (1,-1):
        for b in C:
            v=[(b+s*i)%8 for i in C]
            if G==decode("030414152637",v) and U==decode("05131625273647",v):
                return "P6",v
            d=decode("04152637",v)
            u=decode("03051416252747",v)
            e=decode("36",v)
            if G==d and U==u|e:return "chain1",v
            if U!=u or G not in (d,d|e):continue
            assert hits=={3,4} and len(M)==9
            i,= [i for i in C if {v[i],v[(i+1)%8]}==hits]
            assert {v[(i+4)%8],v[(i+5)%8]}=={7,0}
            return ("chain0" if G==d else "chain2"),v
    raise AssertionError((G,M))

ct=Counter()
for G,N in graphs((),sorted(inside)):
    ct["graphs"]+=1
    for M in marks(G,N):
        name,v=classify(G,M,N)
        ct[len(M),name]+=1
        if "--ledger" in sys.argv:
            print(show(G),show(M),name,''.join(map(str,v)))
print("graphs",ct.pop("graphs"))
print("labels",sum(ct.values()),sorted(ct.items()))
