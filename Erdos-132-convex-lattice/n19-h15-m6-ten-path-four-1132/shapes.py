"""Independent active-order/gap census for ten endpoints of max degree two."""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from pathlib import Path
import json

def edge(a,b,n): return tuple(sorted((a%n,b%n)))
def canon(U,n):
    return min(tuple(sorted(edge(a+s*x,a+s*y,n) for x,y in U))
               for a in range(n) for s in (-1,1))

n=10
edges=list(combinations(range(n),2))
def compatible(e,f):
    a,b=e; c,d=f
    return bool(set(e)&set(f)) or ((a<c<b)!=(a<d<b))
def components(U):
    G={v:set() for v in range(n)}
    for a,b in U:G[a].add(b);G[b].add(a)
    V=set(G);K=[]
    while V:
        q=[V.pop()]; S=set(q)
        for v in q:
            w=G[v]&V; q.extend(w);V-=w;S|=w
        if sum(len(G[v]) for v in S)!=2*(len(S)-1):return None
        K.append(len(S))
    return tuple(sorted(K))
S={}
def go(prefix,avail,d):
    if len(prefix)==6:
        if all(d):
            C=canon(prefix,n)
            typ=components(C)
            assert typ is not None
            S[C]=typ
        return
    for j,e in enumerate(avail):
        if len(prefix)+len(avail)-j<6:break
        a,b=e
        if d[a]==2 or d[b]==2:continue
        d[a]+=1;d[b]+=1
        if d.count(0)<=2*(5-len(prefix)):
            go(prefix+[e],[f for f in avail[j+1:] if compatible(e,f)],d)
        d[a]-=1;d[b]-=1
go([],edges,[0]*n)
print('Active cyclic skeletons:',Counter(S.values()),flush=True)
D={}
for U,typ in S.items():
    for gaps0 in combinations_with_replacement(range(n),5):
        gaps=Counter(gaps0)
        A=[0]
        for j in range(n-1):A.append(A[-1]+1+gaps[j])
        E=set(edge(A[a],A[b],15) for a,b in U)
        ok=True
        for a,b in E:
            if min(b-a,15-b+a)<5:ok=False;break
            if (a-b)%15==5:a,b=b,a
            if (b-a)%15==5 and (edge(a,b+1,15) not in E or edge(a-1,b,15) not in E):
                ok=False;break
        if ok:D[canon(E,15)]=typ
D={C:K for C,K in D.items() if K==(2,2,2,4)}
data=json.loads(Path('masks.json').read_text())
Z=set()
for row in data:
    U=row['U'];V=set(sum(U,[]))
    if len(V)==10 and max(sum(v in e for e in U) for v in V)==2:
        Z.add(canon(U,15))
assert Z==D.keys() and len(Z)==476
print('PASS admitted types:',Counter(D.values()))
