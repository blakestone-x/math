"""Exact checks for the lifted linear systems in effective-rank.md.

Python 3.10+, standard library. The examples test identities and recovery,
not the large-n hypotheses or the probabilistic existence argument.
"""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd


def dot(u, v):
    return sum(a * b for a, b in zip(u, v))


def sub(u, v):
    return tuple(a - b for a, b in zip(u, v))


def norm(u):
    return dot(u, u)


def primitive(u):
    d = gcd(*u)
    assert d
    if u < (0, 0):
        d = -d
    return tuple(a // d for a in u)


def site(i, j):
    # Rotate and scale the grid so that the line test has oblique axes.
    return 4 + 2 * i - j, -3 + i + 2 * j


def comparisons(pins, targets, forbidden):
    rows = []
    for x in pins:
        circles = defaultdict(list)
        for y in targets:
            if x != y:
                circles[norm(sub(x, y))].append(y)
        for pts in circles.values():
            if len(pts) < 3:
                continue
            for i, y in enumerate(pts):
                for z in (pts[i - 1], pts[(i + 1) % len(pts)]):
                    if primitive(sub(y, z)) != forbidden.get(x):
                        rows.append((x, y, z))
    pool = set(rows)
    assert len(pool) == len(rows)
    assert all((x, z, y) in pool for x, y, z in rows)
    assert max(Counter((x, y) for x, y, z in rows).values()) <= 2
    return rows


def insert(pivots, original):
    """Maintain independent equations using sparse rational elimination."""
    row = {j: Q(a) for j, a in original.items() if a}
    while row:
        j = min(row)
        c = row[j]
        if j not in pivots:
            pivots[j] = {k: a / c for k, a in row.items()}
            return
        for k, a in pivots[j].items():
            row[k] = row.get(k, 0) - c * a
            if not row[k]:
                del row[k]


def recover(targets, comparisons, lift, coeff, stop):
    """Sample whole groups of rows by pin, then solve using free entries."""
    d = len(lift(targets[0]))
    start = {y: d * j for j, y in enumerate(targets)}
    original = [a for y in targets for a in lift(y)]
    ncols = len(original)
    by_pin = defaultdict(list)
    for x, y, z in comparisons:
        a = coeff(x)
        row = {start[y] + j: c for j, c in enumerate(a)}
        row.update({start[z] + j: -c for j, c in enumerate(a)})
        assert sum(c * original[k] for k, c in row.items()) == 0
        by_pin[x].append(row)
    pivots, pins, dims = {}, [], [ncols]
    for x in sorted(by_pin, key=lambda b: -len(by_pin[b])):
        before = len(pivots)
        for row in by_pin[x]:
            insert(pivots, row)
        if len(pivots) > before:
            pins.append(x)
            dims.append(ncols - len(pivots))
        if dims[-1] <= stop:
            break
    assert 0 < len(pins) < len(by_pin)
    known = {j: Q(a) for j, a in enumerate(original) if j not in pivots}
    free_sites = {targets[j // d] for j in known}
    for j in sorted(pivots, reverse=True):
        known[j] = -sum(a * known[k] for k, a in pivots[j].items() if j != k)
    assert [known[j] for j in range(ncols)] == original
    print("lift", d, "rows", len(comparisons), "sampled pins", len(pins),
          "free sites", len(free_sites), "kernel sizes", dims)
    return {y: tuple(known[start[y] + j] for j in range(d)) for y in targets}


def ordinary(targets, rows):
    values = recover(targets, rows, lambda y: (*y, norm(y)),
                     lambda x: (-2 * x[0], -2 * x[1], 1), 12)
    lines = {}
    for x, y, z in rows:
        a, b, c = sub(values[y], values[z])
        assert 2 * dot(x, (a, b)) == c
        lines.setdefault(x, (2 * a, 2 * b, c))
    return lines


def two_passes(targets):
    first = comparisons(targets, targets, {})
    lines = ordinary(targets, first)
    blocked = {x: primitive((int(a), int(b))) for x, (a, b, _) in lines.items()}
    second = comparisons(lines, targets, blocked)
    new = ordinary(targets, second)
    assert len(new) == len(lines) == len(targets)
    for x, (d, e, f) in new.items():
        a, b, c = lines[x]
        det = a * e - b * d
        assert det
        assert ((c * e - b * f) / det, (a * f - c * d) / det) == x
    print("independent bisector intersections", len(new))


def line_pass(targets):
    pins = [site(i, 2) for i in range(5)]
    o, u = pins[0], sub(pins[2], pins[0])
    certs = Counter()
    for y, z in combinations(targets, 2):
        incident = [x for x in pins if norm(sub(x, y)) == norm(sub(x, z))]
        certs[len(incident)] += 1
        assert len(incident) <= 1 or incident == pins
        if len(incident) > 1:
            assert dot(u, sub(y, z)) == 0
    assert certs[len(pins)] > 0
    print("certificate pair counts by incident pins", sorted(certs.items()))
    normal = primitive((u[1], -u[0]))
    rows = comparisons(pins, targets, dict.fromkeys(pins, normal))
    values = recover(targets, rows,
                     lambda y: (2 * dot(u, sub(y, o)), norm(sub(y, o))),
                     lambda x: (-dot(u, sub(x, o)), norm(u)), 12)
    assert len(set(values.values())) < len(targets)
    for x, y, z in rows:
        a, b = sub(values[y], values[z])
        assert a
        t = Q(b, a)
        assert tuple(r + t * s for r, s in zip(o, u)) == x
    assert {x for x, y, z in rows} == set(pins)
    print("line recovery", len(pins), "pins with", len(set(values.values())),
          "distinct lifts of", len(targets), "targets")


def gram_check():
    # Two weighted copies of K4 joined by a light matching. The lift has
    # three independent coordinates, grouped into three synthetic pin lists.
    v = Q(173205, 100000)
    a = 2 * v / (v * v + 3)
    b = (v * v - 3) / (v * v + 3)
    assert 3 * a * a + b * b == 1
    tau = Q(1, 4_000_000)
    assert 0 < 2 * b * b < tau < 4 * a * a
    edges = [(i, j, a) for i, j in combinations(range(8), 2) if i // 4 == j // 4]
    edges.extend((i, i + 4, b) for i in range(4))
    rows = [[{3 * i + c: w, 3 * j + c: -w} for i, j, w in edges]
            for c in range(3)]
    assert max(Counter(j // 3 for row in rows[0] for j in row).values()) == 4
    gram = [[Q(0)] * 24 for _ in range(24)]
    for group in rows:
        for row in group:
            assert sum(w * w for w in row.values()) <= 2
            for i, x in row.items():
                for j, y in row.items():
                    gram[i][j] += x * y
    assert all(gram[j][j] == 1 for j in range(24))
    basis = []
    low = []
    for c, k in product(range(3), range(8)):
        f = [(-1) ** ((k & (j // 3)).bit_count()) if j % 3 == c else 0
             for j in range(24)]
        eig = (4 * a * a if k % 4 else 0) + (2 * b * b if k >= 4 else 0)
        assert [dot(row, f) for row in gram] == [eig * x for x in f]
        assert norm(f) == 8 and all(dot(f, g) == 0 for g in basis)
        basis.append(f)
        if eig <= tau:
            low.append(eig)
    assert len(low) == 6 and low.count(0) == 3
    assert sum(low) <= tau * len(low)
    print("normalized Gram, dimension", len(basis), "nullity", low.count(0),
          "small positive eigenvalue", 2 * b * b, "multiplicity", 3)
    # The kernel after sampling j coordinate groups is constant on
    # those coordinates and unrestricted on the others.
    pivots = {}
    for j, group in enumerate(rows):
        t = 24 - len(pivots)
        if t <= 2 * len(low):
            break
        full_trace = 8 * (3 - j)
        pin_trace = 8
        assert full_trace >= tau * (t - len(low))
        assert 3 * pin_trace >= full_trace
        for row in group:
            insert(pivots, row)
        gain = t - (24 - len(pivots))
        assert gain == 7 and gain >= Q(pin_trace, 8)
        print("sample", j + 1, "restricted trace", full_trace,
              "pin trace", pin_trace, "rank gain", gain)
    assert 24 - len(pivots) <= 2 * len(low)


if __name__ == "__main__":
    grid = [site(i, j) for i, j in product(range(6), repeat=2)]
    two_passes(grid)
    line_pass(grid)
    gram_check()
