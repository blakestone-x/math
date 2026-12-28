"""Exact checks for local-heights.md. Python 3.10+, standard library only."""

from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b, strict=True))


def sq(a, b):
    v = sub(a, b)
    return dot(v, v)


def sqrt_exact(t):
    t = F(t)
    r = F(isqrt(t.numerator), isqrt(t.denominator))
    assert r*r == t
    return r


def reduce_rows(rows):
    a = [list(map(F, row)) for row in rows]
    pivots = []
    for j in range(len(a[0])):
        i = len(pivots)
        pivot = next((k for k in range(i, len(a)) if a[k][j]), None)
        if pivot is None:
            continue
        a[i], a[pivot] = a[pivot], a[i]
        a[i] = [x/a[i][j] for x in a[i]]
        for k in range(len(a)):
            if k != i and a[k][j]:
                a[k] = [x-a[k][j]*y for x, y in zip(a[k], a[i])]
        pivots.append(j)
    return a[:len(pivots)], pivots


def rank(rows):
    return len(reduce_rows(rows)[1])


def solve(rows, values):
    a, pivots = reduce_rows([(*row, value) for row, value in
                             zip(rows, values, strict=True)])
    assert pivots == list(range(len(rows[0])))
    return tuple(row[-1] for row in a)


def kernel(rows):
    a, pivots = reduce_rows(rows)
    n = len(rows[0])
    free, = set(range(n))-set(pivots)
    out = [F(0)]*n
    out[free] = F(1)
    for j, row in zip(pivots, a):
        out[j] = -row[free]
    assert all(dot(row, out) == 0 for row in rows)
    return out


def measure(anchors, scales, targets):
    assert not set(anchors).intersection(targets)
    return [tuple(lam*sq(x, y) for x, lam in zip(anchors, scales, strict=True))
            for y in targets]


def conic(data):
    for i, j in combinations(range(3), 2):
        points = [(v[i], v[j]) for v in data]
        rows = [(1, x, y, x*x, x*y, y*y) for x, y in points]
        if rank([r[:3] for r in rows]) == 3:
            return i, j, points, kernel(rows)
    raise AssertionError("no affine plane coordinates")


PAIRS = list(combinations(range(3), 2))


def check_answers(result, anchors, scales):
    ratios, lengths = result
    assert ratios == [u/scales[0] for u in scales]
    for i, j in PAIRS:
        assert lengths[i, j] == scales[i]*sq(anchors[i], anchors[j])


def line_case(data, signs):
    i, j, pts, (_, _, _, a, b, c) = conic(data)
    ratio = -b/(2*c)
    assert a == c*ratio*ratio
    factors = []
    for k in range(3):
        _, u, v = solve([(1, *p) for p in pts], [d[k] for d in data])
        factors.append(u+v*ratio)
    D = [tuple(x/f for x, f in zip(row, factors)) for row in data]
    delta = [d[i]-d[j] for d in D]
    param = [(v-delta[0])/(delta[1]-delta[0]) for v in delta]
    _, _, L = solve([(1, v, v*v) for v in param], [d[i] for d in D])
    anchors = []
    for k in range(3):
        u = (D[0][k]-D[1][k]+L)/(2*L)
        v = signs[k]*sqrt_exact(D[0][k]/L-u*u)
        anchors.append((u, v))
    return ([f/factors[0] for f in factors],
            {(i, j): factors[i]*L*sq(anchors[i], anchors[j]) for i, j in PAIRS})


def from_line(anchors, scales):
    targets = [(7+2*t, 9+3*t) for t in (-2, -1, 0, 3, 5)]
    # The choice of sides is allowed to depend on the actual sites.
    signs = [1 if 2*(y-9) >= 3*(x-7) else -1 for x, y in anchors]
    return line_case(measure(anchors, scales, targets), signs)


def circle_case(data, actual_roots):
    i, j, pts, (u, v, w, a, b, c) = conic(data)
    G = ((a, b/2), (b/2, c))
    m = solve(G, (-v/2, -w/2))
    scale = -(u+(v*m[0]+w*m[1])/2)
    G = [[x/scale for x in row] for row in G]
    centered = [(1, *sub(p, m)) for p in pts]
    rows = [solve(centered, [d[k] for d in data]) for k in range(3)]
    co = [row[0] for row in rows]
    slope = [row[1:] for row in rows]
    gram = [[dot(r, solve(G, s)) for s in slope] for r in slope]
    roots = []
    for k in range(3):
        disc = sqrt_exact(co[k]**2-gram[k][k])
        roots.append(((co[k]-disc)/2, (co[k]+disc)/2))
    assert all(r in pair and r > 0 for r, pair in zip(actual_roots, roots))
    assert roots[0][0] == 0 and roots[1][0] == roots[1][1]
    mu = actual_roots
    p = [[gram[k][l]/(4*mu[k]*mu[l]) for l in range(3)] for k in range(3)]
    print("circle coordinates", i+1, j+1, "quadratic root pairs",
          [tuple(map(str, pair)) for pair in roots])
    return ([u/mu[0] for u in mu],
            {(k, l): mu[k]*(p[k][k]+p[l][l]-2*p[k][l]) for k, l in PAIRS})


def auxiliary_case(anchors, scales):
    targets = [(t, 10+t*t) for t in range(1, 12)]
    V = [(1, *d) for d in measure(anchors, scales, targets)]
    assert all(rank(group) == 4 for group in combinations(V, 5))
    equations, supports = [], []
    ij = list(combinations(range(4), 2))
    for index, pin in enumerate(product(range(-9, -5), repeat=2)):
        # Each extra pin has a different window of five targets.
        obs = [(2*index+j) % len(targets) for j in range(5)]
        pts = [targets[k] for k in obs]
        d = [F(index+2, index+5)*sq(pin, p) for p in pts]
        pick = next(g for g in combinations(range(5), 4)
                    if rank([V[obs[k]] for k in g]) == 4)
        row = solve([V[obs[k]] for k in pick], [d[k] for k in pick])
        assert [dot(row, V[k]) for k in obs] == d
        eq = [row[i]*row[j] for i, j in ij]
        if rank(equations+[eq]) > len(equations):
            equations.append(eq)
            supports.append({obs[k] for k in pick})
    assert len(equations) == 5 and not set.intersection(*supports)
    K = dict(zip(ij, kernel(equations)))
    print("auxiliary pin equations", len(equations), "joint target count",
          len(set.union(*supports)), "common to all", len(set.intersection(*supports)))
    return ([K[0, i+1]/K[0, 1] for i in range(3)],
            {(i, j): K[i+1, j+1]/K[0, j+1] for i, j in PAIRS})


def check_rounds(anchors, scales, result):
    ratios, lengths = result
    a, b, c = (lengths[i, j]/ratios[i] for i, j in PAIRS)
    G = ((a, (a+b-c)/2), ((a+b-c)/2, b))

    def norm(v):
        return dot(v, [dot(r, v) for r in G])

    def center(points):
        rows, rhs = [], []
        for z in points[1:]:
            rows.append([2*dot(r, sub(points[0], z)) for r in G])
            rhs.append(norm(points[0])-norm(z))
        return solve(rows, rhs)

    def locate(y):
        # Obtain each edge in its first endpoint's units from line data.
        d = []
        for i in range(3):
            j = (i+1) % 3
            tri = [anchors[i], anchors[j], y]
            units = [scales[i], scales[j], F(3, 7)]
            _, local = from_line(tri, units)
            d.append(local[0, 2]/ratios[i])
        return solve(G, ((a+d[0]-d[1])/2, (b+d[0]-d[2])/2))

    first = []
    for x, y in ((40, 45), (46, 45), (40, 51)):
        v = center([locate(p) for p in ((x+1, y), (x, y+1), (x-1, y))])
        assert norm(v) == scales[0]*sq((x, y), anchors[0])
        first.append(v)
    last = center(first)
    normalized = norm(last)/norm(sub(first[0], first[1]))
    assert normalized == F(sq((43, 48), anchors[0]), 36)
    print("two circumcenter rounds, normalized squared length", normalized)


if __name__ == "__main__":
    anchors = [(2, -3), (7, -3), (2, 7)]
    scales = [F(2, 3), F(5, 7), F(11, 4)]
    line = from_line(anchors, scales)
    check_answers(line, anchors, scales)
    print("line, relative scales", *line[0], "local squared lengths", *line[1].values())
    points = [(2+x, -3+y) for x, y in ((3, 4), (0, 5), (-5, 0), (-4, -3), (4, -3))]
    circle = circle_case(measure(anchors, scales, points), [25*t for t in scales])
    check_answers(circle, anchors, scales)
    auxiliary = auxiliary_case(anchors, scales)
    check_answers(auxiliary, anchors, scales)
    check_rounds(anchors, scales, auxiliary)
    print("All rational checks passed.")
