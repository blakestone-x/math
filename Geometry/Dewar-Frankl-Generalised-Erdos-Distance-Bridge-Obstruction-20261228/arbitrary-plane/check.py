"""Finite checks for planar distance tuples. Run with Python 3.10+.

Only integer arithmetic and the standard library are used. The printed values
are minima over the pins, or over distinct ordered endpoint pairs for ears.
These counts use injective placements. Independent collision checks use all
placements, including repeated nonadjacent vertices, unless noted below.
Finite identities check parts of the argument, not asymptotic estimates.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import gcd


def dist(a, b):
    return (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2


def line(x, y):
    """Primitive unoriented direction vector from x to y."""
    a, b = y[0] - x[0], y[1] - x[1]
    h = gcd(a, b)
    if (a, b) < (0, 0):
        h = -h
    return (a // h, b // h)


def energy(c):
    return sum(t * t for t in c.values())


def rotations(points):
    """Check signed triangle energy and the rich-line counting injection."""
    for p in points:
        others = [x for x in points if x != p]
        nline = Counter(line(p, x) for x in others)
        for cutoff in (3, len(points)):
            keep = [x for x in others if 1 + nline[line(p, x)] <= cutoff]
            oriented, lengths, matches = Counter(), Counter(), Counter()
            images = defaultdict(set)
            for x, y in product(keep, repeat=2):
                d, e = dist(p, x), dist(p, y)
                a, b = x[0] - p[0], x[1] - p[1]
                c, f = y[0] - p[0], y[1] - p[1]
                dot, det = a * c + b * f, a * f - b * c
                lengths[d, e, dist(x, y)] += 1
                # d,e,dot,det determine both lengths and signed area.
                oriented[d, e, dot, det] += 1
                if d != e:
                    continue
                h = gcd(dot, det, d)
                g = dot // h, det // h, d // h  # exact cosine and sine
                matches[g] += 1
                if x != y:
                    bisector = line((0, 0), (c - a, f - b))
                    # Directions of normals and of lines are interchangeable.
                    images[g].add((line(p, x), bisector))
            assert energy(oriented) == energy(matches)
            assert energy(oriented) <= energy(lengths) <= 2 * energy(oriented)
            for g, pairs in images.items():
                assert len(pairs) == len({a for a, _ in pairs})
                assert len(pairs) == len({b for _, b in pairs})
                assert matches[g] <= (cutoff - 1) * len(pairs)


def fold(points):
    """A neighbor on (x,gx) is determined by a bisector or the full plane."""
    for a, b in permutations(points, 2):
        # Reflect in the bisector of a,b. Keep the common denominator h.
        u, v = b[0] - a[0], b[1] - a[1]
        h = u * u + v * v

        def reflect(x):
            s = (a[0] + b[0] - 2*x[0])*u + (a[1] + b[1] - 2*x[1])*v
            return h*x[0] + s*u, h*x[1] + s*v

        scaled = {x: (h*x[0], h*x[1]) for x in points}
        reflected = {x: reflect(x) for x in points}
        assert reflected[a] == scaled[b] and reflected[b] == scaled[a]
        for p, q, x in product(points, repeat=3):
            adjacent = h*h*dist(p, x) == dist(scaled[q], reflected[x])
            on_locus = dist(scaled[x], scaled[p]) == dist(scaled[x], reflected[q])
            assert adjacent == on_locus


def check(points):
    n = len(points)
    assert len(set(points)) == n
    ids = range(n)
    d = [[dist(x, y) for y in points] for x in points]
    rotations(points)
    fold(points)

    # For every pair of pins, compare the collision count from length
    # histograms to walks in the equal-distance graph on ordered pairs.
    pairs = list(product(ids, repeat=2))
    nbr = [[j for j, (b, y) in enumerate(pairs) if d[a][b] == d[x][y]]
           for a, x in pairs]
    cycles, ears, bowties = [], [], []
    for p in ids:
        row = [int(a == p == b) for a, b in pairs]
        for k in range(1, 6):
            row = [sum(row[j] for j in neighbors) for neighbors in nbr]
            if k == 1:
                continue
            hist = [Counter() for _ in ids]
            injective = [set() for _ in ids]
            for tail in product(ids, repeat=k):
                vertices = (p,) + tail
                label = tuple(d[a][b] for a, b in zip(vertices, tail))
                q = tail[-1]
                hist[q][label] += 1
                if len(set(vertices)) == k + (p != q):
                    injective[q].add(label)
            for q in ids:
                assert row[q*n+q] == energy(hist[q])
                if p != q:
                    ears.append((k, len(injective[q])))
            if k >= 3:
                cycles.append((k, len(injective[p])))
            if k == 3:
                # Two triangles meeting only at the pin. Before imposing
                # injectivity their image is a Cartesian product.
                all_bow = Counter()
                inj_bow = set()
                for a, b, c, e in product(ids, repeat=4):
                    left = (d[p][a], d[a][b], d[b][p])
                    right = (d[p][c], d[c][e], d[e][p])
                    all_bow[left, right] += 1
                    if len({p, a, b, c, e}) == 5:
                        inj_bow.add((left, right))
                assert len(all_bow) == len(hist[p]) ** 2
                assert energy(all_bow) == row[p*n+p] ** 2
                assert len(inj_bow) <= len(injective[p]) ** 2
                bowties.append(len(inj_bow))
    minima = [min(v for j, v in cycles if j == k) for k in (3, 4, 5)]
    minima += [min(bowties)]
    minima += [min(v for j, v in ears if j == k) for k in (2, 3, 4, 5)]
    assert all(v > 0 for v in minima)
    return minima


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O to enable verification.")
    cases = {
        'line': [(x, 0) for x in range(9)],
        'grid': list(product(range(3), repeat=2)),
        'circle+pin': [(0, 0)] + [(a*x, b*y) for x, y in ((3, 4), (4, 3))
                                 for a, b in product((-1, 1), repeat=2)],
        'cross': [(x, 0) for x in range(-2, 3)] + [(0, y) for y in (-2, -1, 1, 2)],
        'irregular': [(1, 0), (3, 1), (5, 4), (1, 4), (0, 2),
                      (2, 2), (-3, 7), (9, -2), (-1, -5)],
    }
    print('case         n     C3     C4     C5    bow     E2     E3     E4     E5')
    for name, pts in cases.items():
        values = check(pts)
        print(f'{name:12} {len(pts)}', *(f'{v:6}' for v in values))
    print('All exact finite checks passed.')
