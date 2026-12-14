#!/usr/bin/env python3
"""2984: exact original pivot/hidden and strict-span scalar checks."""
from fractions import Fraction as Q
from itertools import combinations

assert 1 - Q(7, 144) > Q(97, 100)**2
assert (Q(7, 36)*2)/(4*Q(197, 100)*2) < Q(1, 40)
assert Q(40, 39)/6 < Q(43, 250) < Q(1, 5)
assert (Q(7, 6) + 3*Q(43, 250))**2 < 3
assert 2*Q(43, 250) < Q(16, 15)
assert Q(3, 40) < Q(1, 13)
assert Q(7, 36) < Q(9, 20)**2
print("strict span: source boxes, pin normal cap, and two-active-contact band passed")

def independent_subsets(k):
    universe = tuple(range(1, k+1))
    for j in range(k+1):
        for a in combinations(universe, j):
            if all(y-x >= 2 for x, y in zip(a, a[1:])):
                yield a

for t in (6, 7, 8):
    k=t-2
    inds=list(independent_subsets(k))
    cap=max(map(len, inds))
    blocked=min(k-len(a) for a in inds)
    assert cap == (k+1)//2 and blocked == k//2 and blocked >= 2
    # Two separately charged adjacent pivots need two true leaves apiece.
    # Only the pivots next to an original retained endpoint can keep one.
    required=min(4-int(p==1)-int(p+1==k) for p in range(1,k))
    assert required == 3 and cap-1 < required
    rows=set()
    for selected in inds:
        j=len(selected)
        for i in range(2, j+1):
            for u in range(j-i+1):
                for L in range(j-i-u+1):
                    rows.add((i,u,L,j))
    if t==6:
        assert rows == {(2,0,0,2)}
    else:
        assert rows == {(2,0,0,2),(2,0,0,3),(2,0,1,3),
                        (2,1,0,3),(3,0,0,3)}
        assert all(j==3 for i,u,L,j in rows if u+L)
    print(t, "pivot capacity", cap, "blocked minimum", blocked,
          "one-pin hidden maximum", cap-1, "two-charge hidden minimum", required)
    print("  multi-pin", sorted(rows))
print("original one-pin minimum upper bound: 22 - 1 + 3 - 2 = 22")
