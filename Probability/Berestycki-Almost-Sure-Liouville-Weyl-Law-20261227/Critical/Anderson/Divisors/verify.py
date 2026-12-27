"""Exact arithmetic for the resonance and independence counts in the paper."""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd
from sympy import Matrix


def equal_squares(n, p, upper=False):
    values = range(1 + (n // 2 if upper else 0), n + 1)
    table = defaultdict(list)
    for t in combinations(values, p):
        table[sum(i * i for i in t)].append(t)
    return [(x, y) for bucket in table.values()
            for x, y in combinations(bucket, 2) if set(x).isdisjoint(y)]


def four_by_factorization(n):
    # i^2 - j^2 = l^2 - h^2 with i>j, l>h. All four labels distinct.
    # Each resonance has four orientations with both differences positive.
    total = 0
    for a in range(1, n):
        for b in range(1, n):
            g = gcd(a, b)
            u, v = a // g, b // g
            for t in range(1, min((2*n-a)//v, (2*n-b)//u) + 1):
                x, y = t*v, t*u
                if (x - a) % 2 or (y - b) % 2 or x <= a or y <= b:
                    continue
                if len({x+a, x-a, y+b, y-b}) == 4:
                    total += 1
    assert total % 4 == 0
    return total // 4


def rank_pattern(n):
    counts = Counter()
    rows = []
    for p in (2, 3):
        for a, b in equal_squares(n, p):
            rows.append(tuple(int(i in a) - int(i in b) for i in range(1, n+1)))
    rows.sort(key=lambda r: -sum(map(abs, r)))
    for family in combinations(rows, 3):
        pivots = Matrix(family).T.rref()[1]
        disjoint = all(not any(x*y for x, y in zip(family[i], family[j]))
                       for i, j in combinations(pivots, 2))
        if disjoint:
            assert len(pivots) == 3
        counts[len(pivots)] += 1
    return sorted(counts.items())


for n in (12, 24, 48, 96, 192, 384):
    pairs = equal_squares(n, 2)
    assert len(pairs) == four_by_factorization(n)
    print("order 2, N", n, "full", len(pairs),
          "upper half", len(equal_squares(n, 2, True)))
for n in (12, 24, 48):
    print("order 3, N", n, "full", len(equal_squares(n, 3)),
          "upper half", len(equal_squares(n, 3, True)))
print("triple ranks at N=12", rank_pattern(12))
