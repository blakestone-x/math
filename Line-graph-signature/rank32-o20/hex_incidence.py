#!/usr/bin/env python3
"""Certificate of an over-three-mark hexagon from ordinary graph incidences only."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

assert __debug__
N=20
V=frozenset(range(N))
assert len(sys.argv) in (1,2)
scope=Path(sys.argv[1] if len(sys.argv)==2 else 'scope.txt')
assert sha256(scope.read_bytes()).hexdigest()=='16501751d96d0f86104dfaaab21ce92d30673bcb4497ef498d5f2b6e82f1f738'

def from_root(A,I,k):
    found=set()
    def visit(path):
        a,b=path[0],path[-1]
        if len(path)==k:
            if a in A[b] and path[1]<b:
                mask=sum(1<<I[x,y] for x,y in zip(path,path[1:]+path[:1]))
                assert mask not in found
                found.add(mask)
            return
        for c in A[b]:
            if c>a and c not in path:
                visit(path+(c,))
    for a in sorted(V): visit((a,))
    return found

def from_edge(E,A,I,k):
    found=set()
    for least,(a,b) in enumerate(E):
        # The least edge is the closing edge; start a-to-b in the other
        # direction, using only edges whose indices exceed that edge.
        def path(v,seen,mask,left):
            if v==b:
                if left==0:
                    assert mask not in found
                    found.add(mask)
                return
            if left:
                for w in A[v]-seen:
                    j=I[v,w]
                    if j>least:path(w,seen|{w},mask|(1<<j),left-1)
        path(a,{a},1<<least,k-1)
    return found

def reach(A,V,start,cut=None):
    seen={start}
    todo=[start]
    while todo:
        a=todo.pop()
        for b in A[a]&V-seen:
            if cut==frozenset((a,b)):
                continue
            seen.add(b);todo.append(b)
    return seen

minslack=100
allsides=0
lines=scope.read_text().splitlines()
assert len(lines)==32
for i,l in enumerate(lines):
    _,sid,*raw=l.split()
    assert int(sid)==i and len(raw)==30
    E=tuple(tuple(map(int,q.split('-'))) for q in raw)
    assert E==tuple(sorted(set(E))) and all(0<=a<b<N for a,b in E)
    A=[set() for _ in V];I={}
    for j,(a,b) in enumerate(E):
        A[a].add(b);A[b].add(a);I[a,b]=I[b,a]=j
    assert all(len(q)==3 for q in A)
    assert reach(A,V,0)==V
    assert all(reach(A,V,0,frozenset(e))==V for e in E)
    H=set()
    for k in range(3,7):
        one=from_root(A,I,k)
        two=from_edge(E,A,I,k)
        assert one==two and bool(one)==(k==6)
        if k==6:H=one
    f=Counter()
    for row in sorted(H):
        C={v for j,e in enumerate(E) if row>>j&1 for v in e}
        assert len(C)==6 and sum(len(A[v]&C) for v in C)==12
        P=[]
        for v in C:
            port=A[v]-C
            assert len(port)==1
            P.extend(port)
        assert len(set(P))==6 and reach(A,V-C,P[0])==V-C
        for j in range(30):
            if row>>j&1:f[j]+=1
    assert sum(f.values())==6*len(H)
    cap=sum(sorted((f[j] for j in range(30)),reverse=True)[:9])
    slack=3*len(H)-cap
    assert slack>0
    print(i,len(H),cap,3*len(H),slack)
    minslack=min(minslack,slack)
    allsides+=len(H)
assert minslack==2
print('seeds',len(lines),'hexagons',allsides,'minimum-slack',minslack)
