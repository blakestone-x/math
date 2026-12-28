"""Finite diagnostics for expanding-triangles.md. Standard library, Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd
from random import Random


def sub(u, v):
    return tuple(a - b for a, b in zip(u, v))


def norm2(u, k=1):
    # Coordinates (a,b) denote (a,sqrt(k)*b) in the Euclidean plane.
    return u[0] ** 2 + k * u[1] ** 2


def witnesses(points, k=1):
    result = defaultdict(set)
    for i, x in enumerate(points):
        by_radius = defaultdict(list)
        for j, y in enumerate(points):
            by_radius[norm2(sub(y, x), k)].append(j)
        for group in by_radius.values():
            for e in combinations(group, 2):
                result[e].add(i)
    return result


def rank_check(points, edges, k, target_nullity, seed):
    """A modular minor lower bound and the matching real kernel upper bound on rank."""
    n = len(points)
    p = 1_000_003
    assert all(p % d for d in range(2, 1001))
    basis = {}

    def add(row):
        row = {j: v % p for j, v in row.items() if v % p}
        while row:
            j = min(row)
            if j not in basis:
                inv = pow(row[j], -1, p)
                basis[j] = {a: v * inv % p for a, v in row.items()}
                return
            factor = row[j]
            for a, v in basis[j].items():
                c = (row.get(a, 0) - factor * v) % p
                if c:
                    row[a] = c
                else:
                    row.pop(a, None)

    by_pin = defaultdict(list)
    parity = target_nullity == 8
    classes = Counter(sum(y) % 2 if parity else 0 for y in points)
    assert 4 * len(classes) == target_nullity and min(classes.values()) >= 2
    # The three constants and true lift on each class are independent solutions.
    # The lift's second variable is in the same sqrt(k) convention as the point.
    for (y, z), pins in edges.items():
        if parity:
            assert (sum(points[y]) - sum(points[z])) % 2 == 0
        for x in sorted(pins):
            a, b = points[x]
            coeff = (-2 * a, -2 * k * b, 1)
            lift_y = (*points[y], norm2(points[y], k))
            lift_z = (*points[z], norm2(points[z], k))
            assert sum(u * v for u, v in zip(coeff, sub(lift_y, lift_z))) == 0
            by_pin[x].append({3 * t + j: sign * v
                              for t, sign in ((y, 1), (z, -1))
                              for j, v in enumerate(coeff)})
    order = list(range(n))
    Random(seed).shuffle(order)
    chosen = []
    for x in order:
        for row in by_pin[x]:
            add(row)
        chosen.append(x)
        if len(basis) == 3 * n - target_nullity:
            break
    r = len(basis)
    assert r == 3 * n - target_nullity and len(chosen) < n
    for x in chosen:
        for j in range(3):
            add({3 * x + j: 1})
    assert len(basis) == 3 * n
    print("  pins in seeded prefix", len(chosen), "row rank", r,
          "with fixed lifts", len(basis))


def gap_check(edges, triangles, h, denominator):
    """Verify (4) at gamma = 1/denominator using fraction-free elimination."""
    # Before scaling, w_T=1, H=sum h_e. The matrix H*denominator*L
    # minus H*diag(h) plus h h^T must be positive on f modulo constants.
    # Ground the last vertex. Positive leading minors suffice.
    index = {e: i for i, e in enumerate(edges)}
    total = sum(h.values())
    a = [[h[e] * h[f] - (total * h[e] if e == f else 0)
          for f in edges] for e in edges]
    for t in triangles:
        for e, f in combinations(combinations(t, 2), 2):
            i, j = index[e], index[f]
            for x, y in [(i, j), (j, i)]:
                a[x][x] += total * denominator
                a[x][y] -= total * denominator
    assert all(sum(row) == 0 for row in a)
    previous = 1
    size = len(edges) - 1
    for i in range(size):
        pivot = a[i][i]
        assert pivot > 0
        for j in range(i + 1, size):
            for l in range(j, size):
                v, rem = divmod(pivot * a[j][l] - a[i][j] * a[i][l], previous)
                assert rem == 0
                a[j][l] = v
        previous = pivot


def triangular_lattice():
    # Divide both Euclidean coordinates by 8 for the normalization in §2.
    points = [(2 * a + b, b) for a, b in product(range(-2, 3), repeat=2)
              if abs(a + b) <= 2]
    n = len(points)
    assert max(norm2(sub(x, y), 3) for x, y in product(points, repeat=2)) == 8**2
    all_edges = witnesses(points, 3)
    edges = {e: xs for e, xs in all_edges.items() if len(xs) >= 2}
    triangles = [t for t in combinations(range(n), 3)
                 if all(e in edges for e in combinations(t, 2))]
    no_pin = sum(not set.intersection(*(edges[e] for e in combinations(t, 2)))
                 for t in triangles)
    assert (n, len(edges), len(triangles), no_pin) == (19, 123, 357, 105)
    h = Counter(e for t in triangles for e in combinations(t, 2))
    d = Counter(y for t in triangles for y in t)
    assert set(h) == set(edges) and set(d) == set(range(n))
    gap_check(edges, triangles, h, 10)

    def lifted_side(e):
        u, v = (points[i] for i in e)
        return (Q(norm2(sub(u, v), 3), 8**2)
                + Q((norm2(u, 3) - norm2(v, 3))**2, 8**4))

    def altitude2(t):
        a, b, c = sorted(lifted_side(e) for e in combinations(t, 2))
        return (a * b - (a + b - c)**2 / 4) / c

    alpha2 = min(map(altitude2, triangles))
    load = Counter()
    beta2 = Q(1)
    for e, xs in edges.items():
        for x in sorted(xs):
            for y in e:
                load[x, y] += Q(h[e], len(xs))
        # Pairwise variance identity for uniform pins on the side.
        beta2 = min(beta2, Q(sum(norm2(sub(points[i], points[j]), 3)
                                  for i, j in combinations(sorted(xs), 2)),
                              8**2 * len(xs)**2))
    # Divide all weights by L, the maximum unscaled pin/target load.
    L = max(load.values())
    sigma = min(d.values()) / (n * L)
    assert 0 < min(alpha2, beta2, sigma) <= max(alpha2, beta2, sigma) <= 1
    print("Triangular lattice sites", n, "sides", len(edges),
          "triangles", len(triangles), "without common pin", no_pin)
    print("  sigma", sigma, "alpha^2", alpha2, "beta^2", beta2, "gamma 1/10")
    rank_check(points, edges, 3, 4, 604)


def square():
    grid = list(product(range(9), repeat=2))
    deleted = {(0, 8), (3, 3), (4, 1), (7, 6), (6, 2)}
    for removed in (set(), deleted):
        points = [y for y in grid if y not in removed]
        edges = witnesses(points)
        opposite = {i for i, x in enumerate(points) if min(x) > 4}
        assert all(not (pins & opposite) for e, pins in edges.items() if 0 in e)
        assert points.index((1, 0)) in edges[0, points.index((2, 0))]
        print("Square sites", len(points), "opposite quadrant", len(opposite))
        rank_check(points, edges, 1, 8, 20261228)


def lattice_intervals():
    # M=401, center at (0,0), integer coordinates from -200 to 200.
    M = 401
    K = 6
    central = list(product(range(-4, 5), repeat=2))
    pairs = {}
    for y, z in combinations(central, 2):
        if (sum(y) - sum(z)) % 2:
            continue
        d = sub(y, z)
        g = gcd(*d)
        u = (d[0] // g, d[1] // g)
        v = (-u[1], u[0])
        # Twice a pin is y+z-h*Ju. Both signed intervals are tested.
        intervals = [[], []]
        for h in range(-M // 2, M // 2 + 1):
            if not M**2 <= 16 * h**2 * norm2(u) <= 4 * M**2:
                continue
            numerator = tuple(a + b - h*t for a, b, t in zip(y, z, v))
            if any(a % 2 for a in numerator):
                continue
            x = tuple(a // 2 for a in numerator)
            assert max(map(abs, x)) <= M // 2
            assert norm2(sub(x, y)) == norm2(sub(x, z))
            intervals[h > 0].append((x, h))
        assert min(map(len, intervals)) >= 2
        if g <= K and norm2(d) >= 4**2:
            pairs[y, z] = (g, u, intervals)

    # Remove one entire interval. Verify charging failed axes to deleted pairs.
    removed = {x for x, _ in pairs[(-3, 0), (3, 0)][2][0]}
    charges, choices = {}, defaultdict(dict)
    lost = 0
    for (y, z), (g, u, intervals) in pairs.items():
        for interval in intervals:
            if all(x in removed for x, _ in interval):
                lost += 1
                key = tuple(sorted(x for x, _ in interval)[:2])
                axis = (u, sum(a * (b+c) for a, b, c in zip(u, y, z)))
                assert charges.setdefault(key, axis) == axis
                break
        # Include nearby pins too, to exercise loads larger than one.
        near = []
        for h in range(-10, 11):
            a = y[0] + z[0] + h*u[1]
            b = y[1] + z[1] - h*u[0]
            if a % 2 == b % 2 == 0:
                x = (a//2, b//2)
                assert norm2(sub(x, y)) == norm2(sub(x, z))
                near.append((x, h))
        for interval in intervals + [near]:
            for x, h in interval:
                for b, c in ((y, z), (z, y)):
                    # Reversing y,z changes the signs of u and h.
                    j = h if b == y else -h
                    p, q = (2 * t for t in sub(b, x))
                    den = g*g + j*j
                    assert (g*p + j*q, g*q - j*p) == tuple(den*a//g for a in sub(b, c))
                    assert choices[x, b].setdefault((g, j), c) == c
    assert 0 < len(charges) < lost < len(pairs)
    assert max(map(len, choices.values())) > 1
    print("Central sides", len(pairs), "deleted witnesses", len(removed),
          "lost sides", lost, "charged axes", len(charges),
          "maximum tested load", max(map(len, choices.values())))

    # Both coordinate residues give many independent pins on a smaller grid.
    grid = set(product(range(-12, 13), repeat=2)) - {(0, 0), (4, -2), (-1, 2)}
    smallest = len(central)
    for y in sorted(grid):
        mids = []
        for z in central:
            if y == z or z not in grid or any(d % 2 for d in sub(y, z)):
                continue
            x = tuple((a+b)//2 for a, b in zip(y, z))
            if x in grid:
                assert norm2(sub(x, y)) == norm2(sub(x, z))
                mids.append(x)
        a, b = sub(mids[1], mids[0])
        assert any(a*d != b*c for c, d in (sub(x, mids[0]) for x in mids[2:]))
        smallest = min(smallest, len(mids))
    print("Midpoints on punctured 25 by 25 square, minimum", smallest,
          "noncollinear at every target")


if __name__ == "__main__":
    triangular_lattice()
    square()
    lattice_intervals()
