#!/usr/bin/env python3
"""Verify rank restrictions for the four t-caps in the saturated three-spoke core."""
from itertools import combinations

A = [f"A{i}" for i in range(1, 5)]
B = [f"B{i}" for i in range(1, 5)]
X = [f"X{i}" for i in range(1, 4)]
Y = [f"Y{i}" for i in range(1, 4)]
cyclic = A + X + B + Y
idx = {v:i for i,v in enumerate(cyclic)}
spokes = tuple(zip(X,Y))

def meets_or_crosses(e,f):
    if set(e)&set(f): return True
    i,j = sorted(idx[x] for x in e)
    k,l = (idx[x] for x in f)
    return (i<k<j) != (i<l<j)

def can_be_at_least_d(e):
    return all(meets_or_crosses(e,f) for f in spokes)

for bank,expected in [(A,{"X3","Y1"}),(B,{"X1","Y3"})]:
    for v in bank:
        assert {w for w in X+Y if can_be_at_least_d((v,w))}==expected
caps=[(["Y2","Y3"]+A+["X1"],{"X1","Y3"}),
      (["Y3"]+A+["X1","X2"],{"X1","Y3"}),
      (["X2","X3"]+B+["Y1"],{"X3","Y1"}),
      (["X3"]+B+["Y1","Y2"],{"X3","Y1"})]
for cap,u in caps:
    # Every hull pair of length >=d must meet or cross all spokes.
    assert [e for e in combinations(cap,2) if can_be_at_least_d(e)]==[(cap[0],cap[-1])]
    # These remaining mixed pairs are known from 803 to have length t<d.
    assert {v[0] for v in (cap[0],cap[-1])}=={'X','Y'}
    assert abs(int(cap[0][1:])-int(cap[-1][1:]))==1
    assert len(cap)==7
    i,j=sorted(cap.index(v) for v in u)
    assert j-i==5
print("All four seven-vertex caps have no possible d-or-larger pair; both far mixed chords span five.")
