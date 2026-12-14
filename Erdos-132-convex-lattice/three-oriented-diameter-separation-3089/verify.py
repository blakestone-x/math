"""Supplementary exact guards for the two-path obstruction."""
from fractions import Fraction as Q
from itertools import combinations

# D <= sec(pi/8) < 13/12; p=w^2+sqrt(3)w; p < 25/144.
a,b,d = Q(12,7),Q(12,125),Q(13,12)
assert Q(141,100)**2 < 2 and (2+Q(141,100))/4 > 1/d**2
assert a*a < 3 and d*d-1 == Q(25,144) < b*b+a*b
assert 1+a/b+1/b**2 > 11**2
assert 16*(1+a/b) > (16*d)**2
assert 12+2 == 14 < 16
print("scale: D/w>11, 4*sqrt(p)/(D*w)>16")

# P5 on vertices 1,...,5 plus 6--7 and 8--9.  One unmatched active.
edges = [(i,i+1) for i in range(1,5)] + [(6,7),(8,9)]
for omit in range(1,10):
    triples = []
    for trip in combinations(edges,3):
        seats = {x for e in trip for x in e}
        if len(seats)!=6 or omit in seats:
            continue
        if all(e in trip or not set(e)<=seats for e in edges):
            triples.append(trip)
    assert triples
    print("unmatched",omit,"induced triples",len(triples))

# Partner paths; each chosen diameter needs crossing or same-path gap >=10.
for h in range(1,7):
    within = lambda i,j: (i<h)==(j<h)
    seats = [(i,j) for i,j in combinations(range(12),2)
             if not within(i,j) or j-i>=10]
    count = 0
    for trip in combinations(seats,3):
        if len({x for e in trip for x in e})!=6:
            continue
        assert not any(within(i,j) for i,j in trip)
        count+=1
    print("paths",h,12-h,"crossing triples",count)
