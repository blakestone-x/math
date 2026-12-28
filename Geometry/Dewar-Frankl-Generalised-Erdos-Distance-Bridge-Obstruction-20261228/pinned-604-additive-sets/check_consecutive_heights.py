"""Exact finite checks for consecutive-heights.md. Python 3.10+."""

from collections import Counter, defaultdict, deque
from fractions import Fraction as Q
from functools import cmp_to_key
from itertools import combinations, product
from math import lcm


# Gaussian rationals are pairs. The initial sites use integer coordinates.
ZERO, ONE = (0, 0), (1, 0)


def plus(a, b):
    return a[0] + b[0], a[1] + b[1]


def minus(a, b):
    return a[0] - b[0], a[1] - b[1]


def times(a, b):
    return a[0]*b[0] - a[1]*b[1], a[0]*b[1] + a[1]*b[0]


def norm(a):
    return a[0]**2 + a[1]**2


def conj(a):
    return a[0], -a[1]


def inverse(a):
    return Q(a[0], norm(a)), Q(-a[1], norm(a))


def ratio(a, b):
    return times(a, inverse(b))


def order(a, b):
    def half(z):
        return int(z[1] < 0 or (not z[1] and z[0] < 0))
    if half(a) != half(b):
        return half(a) - half(b)
    return a[1]*b[0] - a[0]*b[1]


def arcs(points):
    for x in points:
        circles = defaultdict(list)
        for y in points:
            if y != x:
                circles[norm(minus(y, x))].append(minus(y, x))
        for group in circles.values():
            if len(group) < 2:
                continue
            group.sort(key=cmp_to_key(order))
            for a, b in zip(group, group[1:] + group[:1]):
                yield x, plus(x, a), plus(x, b), ratio(b, a)


def coefficients(points, piece):
    raw = list(arcs(points))
    count = Counter((y, z) for x, y, z, u in raw)
    graph, triples = defaultdict(list), []
    for x, y, z, u in raw:
        if count[y, z] < 2:
            continue
        triples.append((x, y, z, u))
        b = minus(ONE, u)
        for a, c, factor in [(x, z, b), (y, z, u), (x, y, ratio(b, u))]:
            graph[piece[a]].append((piece[c], factor))
            graph[piece[c]].append((piece[a], inverse(factor)))
    root = piece[points[0]]
    scale, queue = {root: ONE}, deque([root])
    while queue:
        i = queue.popleft()
        for j, value in graph[i]:
            if j not in scale:
                scale[j] = times(scale[i], value)
                queue.append(j)
    assert set(scale) == set(piece.values())
    v = {x: scale[piece[x]] for x in points}
    rows = []
    for x, y, z, u in triples:
        a = times(u, ratio(v[y], v[z]))
        b = times(minus(ONE, u), ratio(v[x], v[z]))
        for l, r, s in [(ONE, ONE, ONE), (x, y, z)]:
            assert ratio(s, v[z]) == plus(times(a, ratio(r, v[y])),
                                          times(b, ratio(l, v[x])))
        rows.append((x, y, z, u, a, b))
    return v, rows


def echelon(rows, ids):
    basis = {}
    for x, y, z, _, a, b in rows:
        row = {}
        for t, c in [(z, ONE), (x, minus(ZERO, b)), (y, minus(ZERO, a))]:
            i = ids[t]
            row[i] = plus(row.get(i, ZERO), c)
        row = {i: c for i, c in row.items() if c != ZERO}
        while row:
            p = min(row)
            if p not in basis:
                basis[p] = {i: ratio(c, row[p]) for i, c in row.items()}
                break
            lead = row[p]
            for i, c in basis[p].items():
                r = minus(row.get(i, ZERO), times(lead, c))
                if r == ZERO:
                    row.pop(i, None)
                else:
                    row[i] = r
    return basis


def project(rows, ids):
    """Represent quotient images of unit vectors in the free columns."""
    pivots, labels = echelon(rows, ids), set(ids.values())
    free = sorted(labels - pivots.keys())
    images = {}
    for i in sorted(labels, reverse=True):
        if i in free:
            images[i] = [ONE if i == j else ZERO for j in free]
            continue
        out = [ZERO] * len(free)
        for j, c in pivots[i].items():
            if j != i:
                out = [minus(a, times(c, b)) for a, b in zip(out, images[j])]
        images[i] = out
    return free, {x: images[i] for x, i in ids.items()}


def determinant(a, b):
    return minus(times(a[0], b[1]), times(a[1], b[0]))


def geometry(side):
    points = list(product(range(side), repeat=2))
    piece = {a: 2*(a[0] % 2) + a[1] % 2 for a in points}
    v, rows = coefficients(points, piece)
    fp, hp = project(rows, piece)
    fs, hs = project(rows, {p: i for i, p in enumerate(points)})
    print("side", side, "arcs on repeated bases", len(rows),
          "piece/site dimensions", len(fp), len(fs))
    assert (len(fp), len(fs)) == (1, 2)
    p, q = points[0], points[2]
    assert piece[p] == piece[q]
    for x in points:
        assert ratio(hp[x][0], hp[p][0]) == ratio(v[p], v[x])
        d = ratio(determinant(hs[p], hs[x]), determinant(hs[p], hs[q]))
        assert times(d, ratio(v[x], v[q])) == ratio(minus(x, p), minus(q, p))
    groups = defaultdict(list)
    for x, y, z, u, a, b in rows:
        groups[y, z].append((x, u, ratio(a, b)))
    total = 0
    for group in groups.values():
        for (x, u, r), (w, t, s) in combinations(group, 2):
            lam = times(ratio(r, s), ratio(hp[w][0], hp[x][0]))
            assert lam[1] != 0
            rp = ratio(minus(conj(lam), ONE), minus(lam, conj(lam)))
            assert ratio(rp, plus(ONE, rp)) == t
            r0 = times(lam, rp)
            assert ratio(r0, plus(ONE, r0)) == u
            total += 1
    print("normalized sites", len(points), "pin pairs on common chords", total)


def simultaneous():
    # Q^* generated by 2 and 3. The log vectors over all places are the
    # image of the exponent vectors under a fixed injective linear map.
    def area(c, d):
        return c[0]*d[1] - c[1]*d[0]

    def evaluate(c):
        return Q(2) ** c[0] * Q(3) ** c[1]

    vectors = [(a, b) for a, b in product(range(-5, 6), repeat=2)
               if abs(a-b) <= 4 and abs(a+b) <= 7]
    p, q = max(combinations(vectors, 2), key=lambda pair: abs(area(*pair)))
    det = area(p, q)
    assert det
    for z in vectors:
        a, b = Q(area(z, q), det), Q(area(p, z), det)
        assert max(abs(a), abs(b)) <= 1
        assert tuple(a*x + b*y for x, y in zip(p, q)) == z
    # exp(h_*) for a finite set of positive rationals.
    values = list(map(evaluate, vectors))
    joint = max([1] + values) * lcm(*(a.denominator for a in values))
    hp, hq = [max(x.numerator, x.denominator) for x in map(evaluate, [p, q])]
    assert joint <= (hp * hq) ** 2
    print("rational scalars", len(values), "basis", p, q,
          "exp(joint height)", joint)


if __name__ == "__main__":
    geometry(5)
    simultaneous()
