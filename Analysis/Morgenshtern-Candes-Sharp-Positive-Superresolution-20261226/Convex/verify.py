"""Auxiliary finite tests for Sections 4 and 5. Only Python 3 stdlib."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import comb


def skew(universe, bound_a, bound_i):
    # Bit masks. I is feasible if it hits all earlier A.
    low = [a for a in range(2**universe) if a.bit_count() <= bound_a]
    high = [i for i in range(2**universe) if i.bit_count() <= bound_i]
    masks = [sum(1 << k for k, i in enumerate(high) if (i & a) != 0) for a in low]

    @lru_cache(None)
    def longest(alive):
        # An A may be selected iff some feasible I misses it.
        return max((1 + longest(alive & m) for m in masks if alive & ~m), default=0)

    return longest((1 << len(high)) - 1)


for a, i in product(range(3), repeat=2):
    # The manuscript only needs finiteness. The sharper finite skew
    # set-pair bound serves here as an independent test.
    m = skew(5, a, i)
    assert m == comb(a + i, a)
    print("5 sites, |A| <=", a, "|I| <=", i, "longest", m)

grid = [Q(j, 16) for j in range(17)]
n = 0
for c in grid:
    for d in grid:
        if d > c:
            continue
        for w, cap in product(grid, repeat=2):
            lhs = w * (1 - c + d) + min(w, cap) * c
            assert lhs <= w + min(w, cap) * d
            n += 1
print("Hessian budget tests", n)

n = 0
for j, J in product(range(1, 8), repeat=2):
    for gaps in product(range(3), repeat=j):
        total = sum(gaps)
        if not total:
            continue
        c = [1 - Q(sum(gaps[:i]), total) for i in range(j + J)]
        d = [c[i] - sum(c[i+1:i+J+1]) / J for i in range(j)]
        assert all(0 <= x <= y for x, y in zip(d, c))
        assert sum(d) <= J
        n += 1
print("later projection telescoping tests", n)
