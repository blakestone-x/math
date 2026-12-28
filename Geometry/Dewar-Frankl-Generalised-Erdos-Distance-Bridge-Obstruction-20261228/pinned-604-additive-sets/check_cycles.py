"""Finite checks for cycles.md, with integer coordinates and exact arithmetic.

Run python3 -B check_cycles.py in the directory containing check_hinges.py.
No inference about asymptotic constants or the cited inputs is intended.
"""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import perm

from check_hinges import line, meet, sq, sub

if not __debug__:
    raise SystemExit("Assertions must be enabled")


def cross(a, b):
    return a[0] * b[1] - a[1] * b[0]


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def match_sets(points):
    """Group projective line intersections by motion, independently of cycles."""
    motions = defaultdict(set)
    for sign in (-1, 1):
        lines = {(x, y): line(x, y, sign) for x, y in product(points, repeat=2)}
        for u, v in combinations(lines, 2):
            p = meet(lines[u], lines[v])
            if p is not None:
                assert sq(u[0], v[0]) == sq(u[1], v[1]) > 0
                motions[sign, p].update((u, v))
    degree = Counter()
    graphs = defaultdict(list)
    for (sign, _), pairs in motions.items():
        assert len({x for x, _ in pairs}) == len({y for _, y in pairs}) == len(pairs)
        for u in pairs:
            for v in pairs:
                if u != v:
                    graphs[u, v].append((sign, pairs))
    for u, v in product(product(points, repeat=2), repeat=2):
        hit = sq(u[0], v[0]) == sq(u[1], v[1]) > 0
        assert len(graphs.get((u, v), ())) == 2 * hit
        degree[u] += hit
    return motions, graphs, degree


def classify(x, y, graphs, degree):
    """Noncongruent collision, with the maximal-degree starting position."""
    pairs = list(zip(x, y))
    k = max(range(len(pairs)), key=lambda i: degree[pairs[i]])
    pairs = pairs[k:] + pairs[:k]
    (a, b), (p, q), (r, s) = pairs[0], pairs[-2], pairs[-1]
    assert degree[p, q] <= degree[a, b]
    h1, h2 = sub(p, a), sub(q, b)
    z1, z2 = sub(r, a), sub(s, b)
    diff = dot(h1, h1) - dot(h2, h2)
    assert dot(z1, z1) == dot(z2, z2)
    # Clear Q(h) in the hyperplane B(z,w) = 1/2.
    assert 2 * (dot(z1, h1) - dot(z2, h2)) == diff
    if diff:
        return "unequal"
    compatible = [(sign, g) for sign, g in graphs[(a, b), (p, q)] if (r, s) in g]
    assert compatible
    for sign, g in compatible:
        i = 1 + max(j for j, u in enumerate(pairs) if u not in g)
        assert 2 <= i <= len(x) - 2
        # Pull y_(i-1) back by the isometry using the two directed arm frames.
        u, v = pairs[i - 1]
        source, image = pairs[i]
        assert all(cross(h1, sub(c, a)) == sign * cross(h2, sub(d, b))
                   for c, d in g)
        scale = dot(h1, h1)
        offset = sub(v, b)
        along = dot(offset, h2)
        across = sign * cross(h2, offset)
        pre = (scale * a[0] + along * h1[0] - across * h1[1],
               scale * a[1] + along * h1[1] + across * h1[0])
        assert pre != (scale * u[0], scale * u[1])
        assert sq(source, u) == sq(image, v)
        assert sq((scale * source[0], scale * source[1]), pre) == scale**2 * sq(source, u)
    return "equal"


def check_cycles(points, name):
    motions, graphs, degree = match_sets(points)
    distance = {(p, q): sq(p, q) for p, q in product(points, repeat=2)}
    for t in (3, 4, 5):
        records = defaultdict(lambda: defaultdict(list))
        collinear = Counter()
        for x in permutations(points, t):
            cycle = tuple(distance[x[i - 1], x[i]] for i in range(t))
            full = tuple(distance[u, v] for u, v in combinations(x, 2))
            records[cycle][full].append(x)
            if all(cross(sub(x[1], x[0]), sub(y, x[0])) == 0 for y in x[2:]):
                collinear[full] += 1

        energy = sum(sum(map(len, groups.values())) ** 2 for groups in records.values())
        congruent = sum(len(family)**2 for groups in records.values() for family in groups.values())
        twice = sum(size**2 for size in collinear.values())
        raw = sum(perm(len(g), t) for g in motions.values())
        assert raw == congruent + twice

        errors = Counter()
        for groups in records.values():
            for first, second in permutations(groups.values(), 2):
                for x, y in product(first, second):
                    errors[classify(x, y, graphs, degree)] += 1
        assert energy == raw - twice + sum(errors.values())
        assert t > 3 or not errors
        print(f"{name:8} {t} {energy:8} {raw:8} {twice:8} {errors['unequal']:8} {errors['equal']:8}")


def check_margins():
    for i in range(1, 101):
        beta = Fraction(i, 100)
        eta = min(beta / 2, Fraction(1, 5))
        assert beta > eta and 1 - 4 * eta >= eta and beta - eta >= eta
    for k in range(3, 101):
        new = Fraction(k, 2 * (k - 1))
        old = Fraction(1, 2) + Fraction(1, 3 * (k - 2))
        assert new - old == Fraction(k - 4, 6 * (k - 1) * (k - 2))
        assert (new > old) == (k >= 5)
        assert Fraction(k, 2) - (k - 1) * new == 0
    print("100 curve exponents and 98 bridge thresholds checked.")


if __name__ == "__main__":
    print("sample   t   energy  motions collinear unequal    equal")
    check_cycles(list(product(range(3), repeat=2)), "grid")
    check_cycles([(0, 0), (1, 2), (3, 2), (4, 0), (3, -2), (1, -2), (2, 0)], "hexagon")
    check_cycles([(i, 0) for i in range(6)] + [(1, 1), (3, 1)], "two rows")
    check_margins()
