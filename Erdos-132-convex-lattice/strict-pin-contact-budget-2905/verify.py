"""Finite controls for the strict pin-contact count. Angles use degrees."""
from fractions import Fraction as F
from itertools import combinations

assert __debug__
assert F(707,500)**2 < 2 and F(109,59)**2 < 2 + F(707,500)
assert 4*F(59,50)-3 == F(43,25)
assert F(43,25)**2 < 3 and 4 < 3*F(59,50)**2

# Six full-contact positions in axial coordinates.
v = ((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
def plus(x,y):
    return (x[0]+y[0], x[1]+y[1])
def twice(x):
    return plus(x,x)
def relative(x,y):
    return (x[0]-y[0], x[1]-y[1])
# A full flank would make the indicated B-contact a midpoint.
for s in (1,-1):
    assert plus(v[0],plus(v[2*s],v[s])) == twice(v[s])
# Already occupied pin rays at the rear pin.
assert {relative(x,v[3]) for x in ((0,0),v[2],v[4])} == {v[0],v[1],v[5]}

# The supported rays must fit inside an open semicircle. A first ray of
# the lifted span is among the rays, so use integral cyclic differences.
counts = {}
for k in range(2,7):
    for a in combinations(range(6),k):
        span = min(max((x-y)%6 for x in a) for y in a)
        if span < 3:
            counts[k,span] = counts.get((k,span),0)+1
assert counts == {(2,1):6,(2,2):6,(3,2):6}

# When the B-rays at the first full pin are 0 and 60, the common
# normal arc constrains additional normals to (-90,150).
def fits(t):
    return any(max(-90,t+w-30)<min(150,t+w+30) for w in (-360,0,360))
assert [t for t in (120,180,240) if fits(t)] == [120]

omega = {(d,k):8-d-2*k for k in range(4) for d in range(7-k)}
assert {a for a in omega if omega[a]<0} == {(3,3)}
assert {a for a in omega if omega[a]==0} == {(2,3),(4,2)}
# A receiving flank is not full and has at least one adjacent nonpayer
# (the rear pin); use the looser count for k=1 as in the proof.
for (d,k),budget in omega.items():
    if k in (1,2) and d >= 2 and d+k < 6:
        assert 2*budget >= d - int(k==2)
    if k == 0:
        assert budget >= 2
print('upper scale, full-contact geometry and open angle cells: exact')
print('full supported patterns by (count, span/60):', sorted(counts.items()))
print('pin types:', len(omega), 'negative 1, zero 2; receipt and rear bounds: exact')
