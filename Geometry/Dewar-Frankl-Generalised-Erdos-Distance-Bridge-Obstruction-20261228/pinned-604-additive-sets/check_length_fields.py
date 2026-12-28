"""Exact tests for length-fields.md (Python 3.10+, no external packages).

Use K = Q(sqrt(2)), with its nontrivial conjugation. A planar label is
T = a + sqrt(2) b, S = a - sqrt(2) b. In this basis the six coordinates
of the lift can be taken to be (a,b,a.b,1) over Q, since S^2 - T^2 is
-4 sqrt(2) a.b. The transformed quadric is a.b - g h.
"""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import ceil


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def length(v):
    a, b = v[:2], v[2:]
    return dot(a, a) + 2 * dot(b, b), 2 * dot(a, b)


def area(v, w):
    a, b = v[:2], v[2:]
    c, d = w[:2], w[2:]
    return det(a, c) + 2 * det(b, d), det(a, d) + det(b, c)


def lift(x):
    return (*x, dot(x[:2], x[2:]), 1)


def polar(v, w):
    return (dot(v[:2], w[2:4]) + dot(v[2:4], w[:2])
            - v[4] * w[5] - v[5] * w[4])


def space(rows):
    """Canonical rational basis for a complex span of rational vectors."""
    a = [list(map(Q, r)) for r in rows]
    i = 0
    for j in range(len(a[0])):
        p = next((k for k in range(i, len(a)) if a[k][j]), None)
        if p is None:
            continue
        a[p], a[i] = a[i], a[p]
        a[i] = [x / a[i][j] for x in a[i]]
        for k in range(len(a)):
            if k != i and a[k][j]:
                a[k] = [x - a[k][j] * y for x, y in zip(a[k], a[i])]
        i += 1
    return tuple(tuple(r) for r in a[:i])


def kind(labels):
    rows = [lift(x) for x in labels]
    return len(space(rows)), len(space([[polar(v, w) for v in rows] for w in rows]))


def unit(t):
    return Q(1 - t*t, 1 + t*t), Q(2*t, 1 + t*t)


def circle(sign, rotate):
    # A rational unit circle multiplied by 1 +/- sqrt(2), optionally
    # rotated by cos=-1/3, sin=2 sqrt(2)/3 before the multiplication.
    out = []
    for t in range(6):
        x, y = unit(t)
        a, b = (x, y), (0, 0)
        if rotate:
            a, b = (-x / 3, -y / 3), (-2*y / 3, 2*x / 3)
        out.append(tuple(p + 2 * sign * q for p, q in zip(a, b))
                   + tuple(sign * p + q for p, q in zip(a, b)))
    return out


def check_geometric_families():
    curves = []
    projected = []
    for rot in (False, True):
        c, d = circle(1, rot), circle(-1, rot)
        curves.extend([c, d])
        for h in (c, d):
            assert kind(h) == (3, 3)
            assert all(kind(triple) == (3, 3) for triple in combinations(h, 3))
            # Projection T + 2S = 3a - sqrt(2) b.
            radius = {length((3*x, 3*y, -u, -v)) for x, y, u, v in h}
            assert len(radius) == 1
            projected.extend(radius)
        for x, y in product(c, d):
            assert polar(lift(x), lift(y)) == 0 and length(sub(x, y))[1] == 0
    original = [length(h[0]) for h in curves]
    assert len(set(original)) == 2 and len(set(projected)) == 4
    print("smooth planes", len(curves), "original conics", len(set(original)),
          "separated real conics", len(set(projected)))

    lines, duals = [], []
    for m in (1, 2):
        c = [(i, 0, Q(m, i), 0) for i in range(2, 8)]
        d = [(0, i, 0, -Q(m, i)) for i in range(2, 8)]
        assert kind(c) == kind(d) == (3, 3)
        assert all(not polar(lift(x), lift(y)) for x, y in product(c, d))
        lines.append(c)
        duals.append(d)
    assert kind(lines[0] + lines[1])[0] == 4
    assert all(polar(lift(x), lift(y)) for x, y in product(lines[0], duals[1]))
    print("collinear lifts span dimension 4, two disjoint dual sets of sizes",
          [len(h) for h in duals])

    # A totally isotropic plane, and a section that splits into two lines.
    rational = [(i, j, 0, 0) for i, j in product(range(3), range(2))]
    split = [(i, 0, 0, 0) for i in range(3)] + [(0, 0, i, 0) for i in range(3)]
    assert kind(rational) == (3, 0)
    assert kind(split) == (3, 2)
    print("singular sections of ranks 0 and 2 verified")
    return sum(curves, []) + lines[0] + duals[0] + rational


def check_graph(points):
    n = len(points)
    assert n == len(set(points))
    threshold = ceil(n ** 0.4)
    rows = list(map(lift, points))
    pairs = list(combinations(range(n), 2))
    adj = [set() for _ in rows]
    degrees = Counter()
    for i, j in pairs:
        r, s = length(sub(points[i], points[j]))
        assert r*r != 2*s*s
        assert 2 * polar(rows[i], rows[j]) == -s
        if not s:
            adj[i].add(j)
            adj[j].add(i)
        degrees[1 if not s else 2] += 1
    assert degrees[1] and degrees[2]
    print("labels", n, "threshold", threshold,
          "unordered squared lengths by degree", sorted(degrees.items()))
    left = [set(neighbors) for neighbors in adj]

    # For an agreeing pair the possible direct and reversing isometries
    # preserve, respectively negate, the oriented area after conjugation.
    classes = set()
    for i, j in pairs:
        if j not in adj[i]:
            continue
        both = adj[i] & adj[j]
        plus, minus = {i, j}, {i, j}
        for k in both:
            a, b = area(sub(points[j], points[i]), sub(points[k], points[i]))
            assert not a or not b
            if not b:
                plus.add(k)
            if not a:
                minus.add(k)
        for group in (plus, minus):
            assert all(y in adj[x] for x, y in combinations(sorted(group), 2))
            if len(group) >= threshold:
                classes.add(frozenset(group))
                for x in group:
                    left[x] -= group
    assert classes
    after_iso = sum(map(len, left)) // 2
    print("rich isometry classes", len(classes), "remaining edges", after_iso)

    # On three isotropic vectors the determinant of the Gram matrix
    # is twice the product of its three off-diagonal entries.
    planes = defaultdict(set)
    triples = list(combinations(range(n), 3))
    for i, j, k in triples:
        if i in adj[j] or j in adj[k] or i in adj[k]:
            continue
        h = space((rows[i], rows[j], rows[k]))
        assert len(h) == 3
        planes[h].update((i, j, k))
    products = []
    for h, labels in planes.items():
        if len(labels) < threshold:
            continue
        assert {j for j in range(n) if len(space([*h, rows[j]])) == 3} == labels
        dual = {j for j in range(n) if all(not polar(v, rows[j]) for v in h)}
        assert not labels & dual
        if len(dual) >= 3:
            dual_h = space([rows[j] for j in sorted(dual)])
            assert len(dual_h) == 3 and planes[dual_h] == dual
            assert {j for j in range(n)
                    if all(not polar(v, rows[j]) for v in dual_h)} == labels
        products.append(len(dual) * len(labels))
        for i, j in product(labels, dual):
            assert j in adj[i]
            left[i].discard(j)
            left[j].discard(i)
    assert len(products) >= 6 and sum(products) >= 6 * 36
    edges = sum(map(len, left)) // 2
    print("rich smooth planes", len(products), "sum of dual products", sum(products),
          "remaining edges", edges)

    counts = Counter()
    for i, j, k in triples:
        common = len(left[i] & left[j] & left[k])
        if not common:
            continue
        rank = len(space([rows[i], rows[j], rows[k]]))
        if rank == 3:
            assert common <= 2 * threshold
        else:
            assert rank == 2
            population = sum(len(space([rows[i], rows[j], r])) == 2 for r in rows)
            assert population < threshold
        counts[rank] += common
    assert 6 * sum(counts.values()) == sum(len(g)*(len(g)-1)*(len(g)-2) for g in left)
    print("residual ordered stars", 6 * sum(counts.values()))


def check_gram():
    # The supplied stars are disjoint from the anchors, with neither
    # the inter-anchor distances nor their Gram matrix used in the solve.
    anchors = [(-5, -4), (6, -3), (6, 5)]
    scale = 3
    base = [(0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (0, 2)]
    known = base + [(3, 1), (1, 2), (2, 3)]

    def dist(x, y):
        return scale * dot(sub(x, y), sub(x, y))

    def solve(matrix, rhs):
        reduced = space([list(a) + [b] for a, b in zip(matrix, rhs)])
        assert len(reduced) == len(rhs)
        assert all(row[i] == 1 for i, row in enumerate(reduced))
        return [row[-1] for row in reduced]

    z, matrix, rhs = {}, [], []
    for y in known:
        a, b, c = (dist(x, y) for x in anchors)
        u, v = z[y] = (a - b, a - c)
        if y in base:
            matrix.append([u*u, 2*u*v, v*v, u, v, 1])
            rhs.append(4*a)
    a, b, c, _, _, _ = solve(matrix, rhs)
    delta = a*c - b*b
    gram = ((c/delta, -b/delta), (-b/delta, a/delta))
    basis = [sub(x, anchors[0]) for x in anchors[1:]]
    assert gram == tuple(tuple(scale * dot(x, y) for x in basis) for y in basis)

    def apply(v):
        return tuple(dot(row, v) for row in gram)

    def quad(v):
        return dot(v, apply(v))

    coords = {}
    for y, (u, v) in z.items():
        r, s = u + gram[0][0], v + gram[1][1]
        coords[y] = ((a*r + b*s)/2, (b*r + c*s)/2)

    for x, targets in [((2, 1), [(2, 0), (1, 1), (3, 1)]),
                       ((2, 2), [(2, 1), (1, 2), (2, 3)])]:
        assert len({dist(x, y) for y in targets}) == 1
        y, *others = [coords[t] for t in targets]
        matrix = [[2*r for r in apply(sub(y, v))] for v in others]
        coords[x] = solve(matrix, [quad(y) - quad(v) for v in others])
    for x, y in combinations(coords, 2):
        assert quad(sub(coords[x], coords[y])) == dist(x, y)
    print("Gram interpolation from 6 targets and 2 rounds of circumcenters,",
          len(coords), "sites checked")


def check_five_targets():
    anchors = [(-3, -2), (4, 1), (-1, 5)]
    scale = Q(7, 3)

    def dist(p, q):
        return scale * dot(sub(p, q), sub(p, q))

    def solve(matrix, rhs):
        reduced = space([list(a) + [b] for a, b in zip(matrix, rhs)])
        assert [row[:-1] for row in reduced] == [
            tuple(int(i == j) for i in range(len(rhs))) for j in range(len(rhs))]
        return [row[-1] for row in reduced]

    def pencil_det(v):
        a, b, c, d, e, f = v
        return a*c*f + 2*b*d*e - a*e*e - c*d*d - f*b*b

    pts = [(i, i*i) for i in range(-2, 3)]
    assert all(det(sub(x, z), sub(y, z)) for x, y, z in combinations(pts, 3))
    matrix, rhs = [], []
    for p in pts:
        r, s, t = [dist(x, p) for x in anchors]
        u, v = r - s, r - t
        matrix.append([u*u, 2*u*v, v*v, 2*u, 2*v, 1])
        rhs.append(4*r)
    assert len(space(matrix)) == 5
    # Select a free coefficient in the quadratic block.
    for j in range(3):
        row = [int(i == j) for i in range(6)]
        if len(space(matrix + [row])) == 6:
            break
    q0 = solve(matrix + [row], rhs + [0])
    q1 = solve(matrix + [row], [0]*5 + [1])
    leading = pencil_det(q1)
    assert leading

    def at(t):
        return [a + t*b for a, b in zip(q0, q1)]

    # Evaluate the pencil at the actual root, verifying its recovery.
    basis = [sub(p, anchors[0]) for p in anchors[1:]]
    a, b, c = [scale * dot(basis[i], basis[jj]) for i, jj in ((0, 0), (0, 1), (1, 1))]
    root = [c, -b, a][j] / (a*c - b*b)
    coeff = at(root)
    assert not pencil_det(coeff)
    assert all(dot(row, coeff) == r for row, r in zip(matrix, rhs))
    u, v, w = coeff[:3]
    delta = u*w - v*v
    assert (w/delta, -v/delta, u/delta) == (a, b, c)
    values = [pencil_det(at(t)) for t in range(4)]
    assert values[3] - 3*values[2] + 3*values[1] - values[0] == 6*leading
    print("rank-five pencil, cubic leading coefficient", leading, "true root", root)

    # Three collinear targets. The fourth and fifth are unused here.
    pts = [(0, 0), (2, 1), (6, 3), (1, -1), (-3, 0)]
    data = [[dist(x, p) for x in anchors] for p in pts]
    z = [(r-s, r-t) for r, s, t in data]
    j = next(j for j in (0, 1) if z[1][j] != z[0][j])
    t = (z[2][j] - z[0][j]) / (z[1][j] - z[0][j])
    assert t == 3
    r, s, h = [row[0] for row in data[:3]]
    length_sq = (h - r - t*(s-r)) / (t*(t-1))
    assert length_sq == dist(pts[0], pts[1])
    u = [(a - b + length_sq)/(2*length_sq) for a, b in zip(data[0], data[1])]
    v2 = [a/length_sq - p*p for a, p in zip(data[0], u)]
    for i, j in combinations(range(3), 2):
        actual = dist(anchors[i], anchors[j])
        diff = (u[i] - u[j])**2 + v2[i] + v2[j] - actual/length_sq
        assert diff**2 == 4*v2[i]*v2[j]
    print("collinear interpolation, squared baseline", length_sq, "quadratics checked", 3)


def check_degrees():
    # A cyclic degree-six extension has one subgroup for each divisor.
    # Check the nonidentity embedding count for every proper degree.
    for r in range(2, 41):
        for f in range(1, r):
            if r % f == 0:
                fixed = sum(i % f == 0 for i in range(1, r))
                assert fixed == r // f - 1
                assert Q(fixed, r - 1) >= Q(1, 2*f)
    print("nonidentity embedding inequality through degree 40")


if __name__ == "__main__":
    check_graph(check_geometric_families())
    check_degrees()
    check_gram()
    check_five_targets()
