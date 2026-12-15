#!/usr/bin/env python3
"""Check exact scalar, original-role and pair-budget implications."""

from fractions import Fraction as F
from itertools import product

# pi < 22/7 and sin(x)<x yield the displayed induced-matching bound.
assert F(11,49)**2 == F(121,2401) < F(1,19)
assert F(9,8)*F(1,19) == F(9,152)
assert 4*(1-F(9,152)) == F(143,38)
assert (F(143,38)-2)**2 > 3 and F(143,38)>2
assert ((2-F(1,19))**2-2)**2 > 3 and (2-F(1,19))**2>2

# There are three induced disjoint path edges, with no other
# path edge among their endpoints.
retained = {frozenset((i,i+1)) for i in range(7)}
used = set().union(*(set((i,i+1)) for i in (0,3,6)))
assert {e for e in retained if e <= used} == \
       {frozenset((i,i+1)) for i in (0,3,6)}

# Literal arm positions (VP1, UQr, UPr, VQ1). Neither terminal
# diameter can have its own paired arms both present. At most
# one crossed leg can then have both its needed arms.
arms = 0
for u,v,x,y in product((0,1),repeat=4):
    if (u and v) or (x and y):
        continue
    arms += 1
    missing = 4-u-v-x-y
    assert missing >= 2
    assert (u and x)+(v and y) <= 1
    assert 1+missing+(4-missing) == 5

residual = set()
for n,q,j,b,w,i in product((25,26),(1,2,3),range(5),range(6),range(9),range(5)):
    h = 8-q
    v = h-q
    outside = n-22
    if j>min(v,outside-i) or j+q-1-i-b-w<1 or w<2*q:
        continue
    assert q in (1,2)
    assert i == 0
    assert v > b  # at least one fully marked vacancy
    if q == 2:
        assert (n,j,b,w)==(26,4,0,4)
    else:
        assert j>=3 and b<=1
    cap = 5*q+2+2*b+3*outside
    assert cap <= n
    residual.add((n,h,q,j,b,w,i,cap))

assert residual == {
    (25,7,1,3,0,2,0,16), (26,6,2,4,0,4,0,24),
    (26,7,1,3,0,2,0,19), (26,7,1,4,0,2,0,19),
    (26,7,1,4,0,3,0,19), (26,7,1,4,1,2,0,21)
}
print("induced matching and strict rational switch comparisons checked")
print("permitted actual terminal-arm patterns:", arms)
print("q=3 original rich-unit rows: 0")
print("remaining (n,h,q,j,b,w,i,d-cap) rows:", sorted(residual))
