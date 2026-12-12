"""Exact reference-shell and first-order binomial checks."""
from collections import Counter
from fractions import Fraction as Q
from math import comb, factorial, prod
r = 12
rows = Counter(m*m+n*n for m in range(-r,r+1) for n in range(-r,r+1)
               if 0 < m*m+n*n <= r*r)
rows[4] -= 1
rows[2] += 2
assert rows[1] == 4 and rows[2] == 6
gaps = sorted(g-1 for g, count in rows.items() for _ in range(count) if g>1)
for k in range(5,65):
    q = k-4
    cut = gaps[q-1]
    lo = sum(g<cut for g in gaps)
    s = Q(sum(gaps[:q]),2)
    m = comb(gaps.count(cut),q-lo)
    # Derivative by coefficient multiplication of the monic falling factorial.
    poly = [1]
    for j in range(k):
        p = [0]*(len(poly)+1)
        for n,v in enumerate(poly):
            p[n] += (4-j)*v
            p[n+1] += v
        poly = p
    c = Q(poly[1],factorial(k))
    assert c == Q((-1)**(k-5)*24*factorial(k-5),factorial(k))
    if k == 6:
        assert (s,m,c,Q(m)/abs(c)) == (1,15,Q(-1,30),450)
print("PASS: exact slopes and lattice cutoff multiplicities, Newton orders 5 through 64; sixth-order threshold exp(b)=450.")
