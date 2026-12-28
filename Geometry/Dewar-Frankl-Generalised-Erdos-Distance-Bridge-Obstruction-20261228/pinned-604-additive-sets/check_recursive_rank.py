"""Exact finite checks for separate pin columns and two-direction recovery.

Python 3.10+. These checks do not test asymptotic estimates.
"""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd


def rank(rows):
    basis = {}
    for original in rows:
        v = list(map(Q, original))
        for i in range(len(v)):
            if not v[i]:
                continue
            if i not in basis:
                basis[i] = tuple(t / v[i] for t in v)
                break
            c = v[i]
            v = [t - c * b for t, b in zip(v, basis[i])]
    return len(basis)


def subtract(a, b):
    return a[0] - b[0], a[1] - b[1]


def direction(d):
    g = gcd(*d)
    if d < (0, 0):
        g = -g
    return d[0] // g, d[1] // g


def dist2(x, y):
    a, b = subtract(x, y)
    return a * a + b * b


def triples(pool, targets, forbidden):
    # Lexicographic cycles suffice for the two-partner count.
    out = []
    for x in pool:
        circles = defaultdict(list)
        for y in targets:
            if x != y:
                circles[dist2(x, y)].append(y)
        for circle in circles.values():
            if len(circle) >= 3:
                for i, y in enumerate(circle):
                    for z in (circle[i - 1], circle[(i + 1) % len(circle)]):
                        if direction(subtract(z, y)) != forbidden.get(x):
                            out.append((x, y, z))
    chosen = set(out)
    assert len(chosen) == len(out)
    assert all((x, z, y) in chosen for x, y, z in out)
    assert max(Counter((x, y) for x, y, _ in out).values()) <= 2
    return out


def check_columns(pool, targets, rows):
    # Build the matrix before scaling and compute its exact projected nullity.
    nt, np = 2 * len(targets), 2 * len(pool)
    arr = []
    for x, y, z in rows:
        assert dist2(x, y) == dist2(x, z)
        v = [0] * (nt + np)
        for offset, coeff in ((2 * targets.index(y), subtract(y, x)),
                              (2 * targets.index(z), subtract(x, z)),
                              (nt + 2 * pool.index(x), subtract(z, y))):
            v[offset:offset + 2] = coeff
        arr.append(v)
    kept = []
    dims = []
    for j in range(nt, nt + np, 2):
        pairs = [row[j:j + 2] for row in arr]
        dim = rank(pairs)
        dims.append(dim)
        if dim == 2:
            kept.extend([j, j + 1])
        elif dim == 1:
            kept.append(j if any(a for a, _ in pairs) else j + 1)
    trimmed = [row[:nt] + [row[j] for j in kept] for row in arr]
    assert rank(trimmed) == rank(arr)
    assert rank([row[nt:] for row in trimmed]) == sum(dims)
    # Eliminating the pin columns directly gives the same projected dimension.
    refs = defaultdict(list)
    for row in arr:
        nz = [j for j in range(nt, nt + np, 2) if any(row[j:j + 2])]
        assert len(nz) == 1
        refs[nz[0]].append(row)
    projected_rows = []
    for j, block in refs.items():
        for col in (j, j + 1):
            piv = next((row for row in block if row[col]), None)
            if piv is not None:
                block.remove(piv)
                block = [[a * piv[col] - row[col] * b for a, b in zip(row, piv)]
                         for row in block]
        assert all(not any(row[nt:]) for row in block)
        projected_rows.extend(row[:nt] for row in block)
    projected = nt - rank(projected_rows)
    assert projected == nt + len(kept) - rank(trimmed)
    return tuple(dims.count(i) for i in range(3)), projected


def check_geometry():
    sites = list(product(range(4), repeat=2))
    chosen = sites[::2] + sites[1::4]
    full = triples(sites, sites, {})
    internal = [(x, y, z) for x, y, z in full if y in chosen and z in chosen]
    holds = Counter((y, direction(subtract(x, y))) for x, y, z in internal)
    assert max(holds.values()) <= len(chosen) - 1
    first = {}
    for x, y, z in internal:
        first.setdefault(x, direction(subtract(z, y)))
    # Keep one direction at each chosen pin, including some outside the targets.
    one = [(x, y, z) for x, y, z in internal if direction(subtract(z, y)) == first[x]]
    dims, d = check_columns(sites, chosen, one)
    assert dims[1] == len(first) and set(first) - set(chosen)
    print("first pass", len(one), "rows, pin ranks", dims, "target nullity", d)
    second = triples(list(first), sites, first)
    for x, y, z in second:
        assert rank([first[x], subtract(z, y)]) == 2
    assert set(first) == {x for x, _, _ in second}
    print("second pass", len(second), "rows, recovered", len(first))
    print("both directions", check_columns(sites, sites, one + second))


def transpose(a):
    return list(zip(*a))


def multiply(a, b):
    cols = transpose(b)
    return [[sum(x * y for x, y in zip(row, col)) for col in cols] for row in a]


def trace(a):
    return sum(row[i] for i, row in enumerate(a))


def check_moments():
    # Differences on each of two components, tensored with the identity.
    n = 9
    p = [[Q(0)] * n for _ in range(n)]
    rows = []
    for group in (range(4), range(4, 9)):
        for a, b in combinations(group, 2):
            p[a][b] = p[b][a] = Q(1, len(group) - 1)
            for j in range(2):
                row = [0] * (2 * n)
                row[2 * a + j], row[2 * b + j] = 1, -1
                rows.append(row)
    r = 2 * n - rank(rows)
    assert r == 4
    assert all(sum(row) == 1 for row in p)
    # Scaling by reciprocal square roots of degrees gives off-diagonal
    # Gram blocks -p[a][b] I. Work with rational entries directly.
    gram = multiply(transpose(rows), rows)
    for i, row in enumerate(gram):
        for j, entry in enumerate(row):
            assert Q(entry, row[i]) == (i == j) - (i % 2 == j % 2) * p[i // 2][j // 2]
    f = p
    for j in range(1, 7):
        even = multiply(f, f)
        moment = trace(even)
        assert moment >= Q(r, 2)
        v = max(f, key=lambda col: sum(x * x for x in col))
        assert sum(x * x for x in v) >= moment / n
        vals = sorted(set(x * x for x in v if x))
        mass = area = last = 0
        for threshold in vals:
            verts = [i for i, x in enumerate(v) if x * x >= threshold]
            area += (threshold - last) * len(verts)
            mass += (threshold - last) * sum(p[a][b] for a, b in product(verts, repeat=2))
            last = threshold
        assert area == sum(x * x for x in v)
        lo = hi = energy = 0
        for a, b in product(range(n), repeat=2):
            u, w = v[a], v[b]
            lo += p[a][b] * min(u * u, w * w)
            hi += p[a][b] * max(u * u, w * w)
            energy += p[a][b] * u * w
        assert mass == lo and energy * energy <= lo * hi and hi <= 2 * area
        f = multiply(f, p)
    print("moment orders 2 through 12, final trace", moment, "nullity", r)


if __name__ == "__main__":
    check_geometry()
    check_moments()
