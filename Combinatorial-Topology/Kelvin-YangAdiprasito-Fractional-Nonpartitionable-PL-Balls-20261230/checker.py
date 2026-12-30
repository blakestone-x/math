#!/usr/bin/env python3
"""Exact integer certificate for Yang B_25,84; no third-party dependencies."""
from itertools import combinations
from collections import Counter

QORDER=[tuple(map(int,s)) for s in '1249 1269 1569 1589 1489 1458 1457 4578 1256 0125 0256 0123 1234 1347'.split()]
AORDER=[tuple(map(int,s)) for s in '026 023 234 347 478'.split()]
MAPS=[
 (0,1,2,3,4,5,6,7,8,9), (0,10,2,3,4,11,6,7,8,12),
 (9,13,8,5,7,14,4,1,3,15), (9,16,6,5,0,17,2,1,3,18),
 (12,19,8,11,7,20,4,10,3,21), (12,22,6,11,0,23,2,10,3,24)]
SIDE={(4,5):1,(4,8,9):1,(1,4,8,9):-1,(1,4,5,8):-1,
      (5,7):1,(4,5,7):-1,(1,8):1,(5,8,9):1,(5,7,8):1,
      (1,5,8,9):-1,(4,5,7,8):-1}
TAU=[7,1,4,3,2,5,8,0,6,9]

def subsets(F):
    return {r for k in range(len(F)+1) for r in combinations(F,k)}
def faces(fs):
    return set().union(*(subsets(f) for f in fs))
def pm(fs,m):
    return {tuple(sorted(m[v] for v in f)) for f in fs}
def ridge_counts(fs):
    return Counter(t for f in fs for t in combinations(f,len(f)-1))
def bd(fs):
    return {r for r,c in ridge_counts(fs).items() if c==1}
def shell_check(order):
    seen=set()
    for F in order:
        new=subsets(F)-seen
        mins=[r for r in new if not any(set(s)<set(r) for s in new)]
        assert len(mins)==1
        assert new=={s for s in subsets(F) if set(mins[0])<=set(s)}
        seen|=subsets(F)
    assert max(ridge_counts(order).values())<=2 and bd(order)

shell_check(QORDER);shell_check(AORDER)
G=set()
for i,m in enumerate(MAPS):
    Z=pm(QORDER,m);a=pm(AORDER,m)
    if i:
        av=set().union(*map(set,a))
        assert faces(G)&faces(Z)==faces(a)
        assert a<=bd(G) and a<=bd(Z)
        assert {f for f in faces(Z) if set(f)<=av}==faces(a)
    G|=Z
assert Counter(map(len,faces(G)))=={0:1,1:25,2:131,3:191,4:84}

w=Counter({(2,):1,(3,):1,(4,):1})
for m in MAPS[2:]:
    w[(m[5],)]+=1
    for f,c in SIDE.items():
        for g in (f,tuple(sorted(TAU[v] for v in f))):
            w[tuple(sorted(m[v] for v in g))]-=c
w={f:c for f,c in w.items() if c}
assert set(w)<=faces(G)
assert Counter(w.values())=={1:47,-1:48}
assert sum(w.values())==-1
counts=Counter()
for F in sorted(G):
    for R in subsets(F):
        v=sum(w.get(s,0) for s in subsets(F) if set(R)<=set(s))
        assert v>=0,(F,R,v)
        counts[v]+=1
assert counts=={0:982,1:338,2:22,3:2}
print('exact shelling checks Q/A:',len(QORDER),len(AORDER))
print('exact induced-boundary-disk gluing checks:', len(MAPS)-1)
print('f-vector:',tuple(Counter(map(len,faces(G)))[k] for k in range(5)))
print('weights:',len(w),'nonzero, positive',sum(v==1 for v in w.values()),'negative',sum(v==-1 for v in w.values()),'total',sum(w.values()))
print('interval sums:', dict(sorted(counts.items())), 'total',sum(counts.values()))
