"""Exact objection replay. Generate octahedral orbits and count affine sections."""
from itertools import permutations, combinations_with_replacement, product, combinations
from collections import Counter
from math import isqrt
if not __debug__: raise SystemExit('assertions required')
def dot(p,q):return p[0]*q[0]+p[1]*q[1]+p[2]*q[2]
def add(p,q):return tuple(x+y for x,y in zip(p,q))
def neg(p):return tuple(-x for x in p)
def typ(p):return tuple(sorted(map(abs,p)))
def orbit(p):
    return {tuple(i*j for i,j in zip(q,s)) for q in permutations(p) for s in product((-1,1), repeat=3)}
S=(32,33,441,2466,2467)
groups={t:set() for t in S}
for p in combinations_with_replacement(range(isqrt(max(S))+1),3):
    m=dot(p,p)
    if m in groups: groups[m].update(orbit(p))
P,D,A,Q,B=map(groups.get,S)
assert sum(S)%2==1
assert [len(a) for a in groups.values()]==[12,48,270,720,168]
# A chord of the upper sphere centered at p comprises precisely the endpoints
# y in that sphere with p.y=p.p. Reflection through p is automatically integral.
def chords(lower,upper):
    return {p:c for p in lower if (c:={y for y in upper if dot(p,y)==dot(p,p)})}
# A decomposition of z into x in a subset of shell a and y in the full shell b
# corresponds to the affine section of the first set by 2z.x=z.z+a-b.
def count(z,left,a,b):
    target=dot(z,z)+a-b
    return sum(2*dot(z,x)==target for x in left)
AQ=chords(A,Q)
AB=chords(A,B)
R=set(AQ)|set(AB)
assert set(AQ)==orbit((0,0,21))|orbit((7,14,14))
assert set(AB)==orbit((0,0,21))|orbit((6,9,18))
assert all(count(add(a,p),R,441,32)==1 for a,p in product(R,P))
assert not chords(D,A) and not chords(D,B) and not chords(P,B)
DQ=chords(D,Q)
H=set().union(*DQ.values())
assert H==set().union(*(orbit(t) for t in ((9,9,48),(13,19,44),(21,27,36),(28,29,29))))
assert all(count(add(p,y),P,32,2466)==1 for p,y in product(P,H))
print('branch I, A and Q endpoints',len(R),len(H),'unique cross sums',len(R)*len(P),len(H)*len(P))
QB=chords(Q,B)
assert set(QB)==orbit((0,21,45))
directions=orbit((0,0,1))
for p in QB:
    assert QB[p]=={add(p,e) for e in directions if dot(p,e)==0}
    assert len(QB[p])==2
for e in sorted(directions):
    X=chords([e],B)[e]
    assert len(X)==8 and count(add(e,e),B,2467,2467)==8
    mixed=[add(x,y) for x,y in combinations(X,2) if add(x,y)!=add(e,e)]
    assert len(mixed)==len(set(mixed))==24
    assert all(count(z,B,2467,2467)==2 for z in mixed)
    assert all(count(add(x,p),P,32,2467)==1 for x,p in product(X,P))
    for x in X:
        assert Counter((dot(e,d),m) for d in D if (m:=count(add(x,d),D,33,2467))!=1)==Counter({(-1,2):4,(4,2):2})
    good={d for d in D if all(count(add(x,d),D,33,2467)==1 for x in X)}
    assert good=={d for d in D if dot(d,e) not in (-1,4)}
    assert D==good|set(map(neg,good))
    print('branch II axis',e,'unique unordered mixed',len(mixed),'good signed D',len(good),'good lines',len(D)//2)
print('PASS all six directions, unrestricted signed shells')
