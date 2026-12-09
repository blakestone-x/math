#!/usr/bin/env python3
"""Exact finite ledgers for the degree-four diameter-star reduction."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product

# Each tuple is an integer sample of one ordered positive-gap chamber,
# up to reversal of the four anchors. The prose proves chamber coverage.
SAMPLES = {
    3: [(1, 1, 1)],
    4: [(2, 1, 2), (1, 2, 1), (1, 1, 2)],
    5: [(2, 2, 1), (2, 2, 3), (1, 1, 3), (1, 2, 3), (2, 1, 3)],
    6: [(2, 4, 5), (1, 2, 4), (4, 2, 5), (2, 1, 4), (1, 4, 2)],
}


def difference_order(gaps):
    x, y, z = gaps
    terms = {"x": x, "y": y, "z": z, "x+y": x+y, "y+z": y+z, "x+y+z": x+y+z}
    return tuple(tuple(a for a, v in terms.items() if v == t)
                 for t in sorted(set(terms.values())))


def verify_angular():
    for d, gaps in SAMPLES.items():
        orders = set()
        for g in gaps:
            order = difference_order(g)
            assert len(order) == d
            assert order not in orders
            orders.add(order)
            print("chamber", d, g, order)
    assert [len(SAMPLES[d]) for d in (3, 4, 5, 6)] == [1, 3, 5, 5]


def trunk_cover(n, support):
    """An optimal cover may contain every vertex supporting a leaf."""
    left = [i for i in range(n) if i not in support]
    edges = [(i, (i+1) % n) for i in left if (i+1) % n in left]
    cost = min(len(c) for k in range(len(left)+1) for c in combinations(left, k)
               if all(a in c or b in c for a, b in edges))
    return len(support) + cost


def verify_trunks():
    got = Counter()
    for n in (5, 7, 9):
        for leaf in product(range(3), repeat=n-1):
            leaf = (2,) + leaf
            m = n + sum(leaf)
            if m > 10:
                continue
            if trunk_cover(n, {i for i in range(n) if leaf[i]}) < 4:
                continue
            got[n, m, tuple(sorted(leaf, reverse=True))] += 1
    expected = {
        (5, 9, (2, 1, 1, 0, 0)): 3,
        (5, 10, (2, 1, 1, 1, 0)): 4,
        (5, 10, (2, 2, 1, 0, 0)): 6,
        (7, 9, (2, 0, 0, 0, 0, 0, 0)): 1,
        (7, 10, (2, 1, 0, 0, 0, 0, 0)): 6,
    }
    assert got == expected
    for k, v in sorted(got.items()):
        print("trunk", *k, v)


def endpoint(contact):
    """Increasing slots; if contact, append the unit after the other three."""
    k = 4 - contact
    for x in combinations(range(6), k):
        yield False, 0, 6
    for x in combinations(range(6), k-1):
        for j in range(k):
            lo = x[j-1] + 1 if j else 0
            hi = x[j] if j < k-1 else 6
            yield True, lo, hi


def verify_coupled_shapes():
    assert [len(list(endpoint(c))) for c in (0, 1)] == [95, 65]
    expected = [(225, 2400, 2200), (300, 2275, 1500),
                (300, 2275, 1500), (400, 1800, 975)]
    counts = []
    for a, b in product(range(2), repeat=2):
        co = Counter(x+y for x, lo, hi in endpoint(a) for y, low, high in endpoint(b)
                     if max(lo, low) <= min(hi, high))
        ar = tuple(co[k] for k in range(3))
        counts.append(ar)
        print("paired contacts", a, b, ar, sum(ar))
    assert counts == expected
    assert sum(sum(x) for x in counts) == 16150


def verify_axis_constants():
    assert Fraction(22, 7) / 9 < Fraction(7, 20)
    assert Fraction(7, 20) / (1 - Fraction(7, 20)**2 / 2) < Fraction(3, 8)
    assert Fraction(14, 9)**2 > 2  # sin(pi/8) > 1/3
    assert Fraction(26, 15)**2 > 3
    assert 1 - Fraction(7, 40)**2 / 2 > Fraction(9, 10)
    assert Fraction(22, 7) / 10 < Fraction(1, 3)
    assert Fraction(22, 7) / 30 < Fraction(1, 6)
    print("axial inequalities checked")


verify_angular()
verify_trunks()
verify_coupled_shapes()
verify_axis_constants()
