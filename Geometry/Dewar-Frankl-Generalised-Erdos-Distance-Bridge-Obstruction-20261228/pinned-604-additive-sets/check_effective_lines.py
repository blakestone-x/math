"""Exact tests for effective-lines.md, including polynomial input accounting."""

from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise SystemExit("Run with assertions enabled.")

# Reuse the companion's Q(i) arithmetic and exact elimination, also in -I mode.
lib = run_path(str(Path(__file__).with_name("check_shift_heights.py")))
Gaussian, ONE, ZERO = (lib[k] for k in ("Gaussian", "ONE", "ZERO"))
dot, scale, sub, rref = (lib[k] for k in ("dot", "scale", "sub", "rref"))
I = Gaussian(0, 1)
u0 = Gaussian(F(3, 5), F(4, 5))
U = (ONE, -ONE, I, -I, u0, -u0)
assert all(u.norm() == 1 for u in U)


def ordered(points):
    return sorted(points, key=lambda z: (z.re, z.im))


def graph():
    # The circles about 1, 1+i, and 2 have overlapping target sets. The
    # others each have one old target, the origin, when reached from them.
    centers = (ONE, ONE+I, Gaussian(2), *map(Gaussian, (5, 7, 11, 13, 17, 19)))
    targets = {x: {x-u*x for u in U} for x in centers}
    P = set(centers).union(*targets.values())
    n = len(P)
    groups = {}
    success = F(0)
    for x in ordered(P):
        circles = defaultdict(set)
        for y in P-{x}:
            circles[(y-x).norm()].add(y)
        for q, circle in circles.items():
            best = set()
            for y in ordered(circle):
                hits = {z for z in circle if (z-x)/(y-x) in U}
                success += F(len(hits), len(circle))
                if len(hits) > len(best):
                    best = hits
            groups[x, q] = best
    retained = sum(map(len, groups.values()))
    assert retained >= success
    probability = success/(n*(n-1))
    delta = F(1, 64)
    gamma = delta/16
    assert probability >= delta
    # Only the example's incidence pattern is tested. The small pin-sum
    # alternative of the asymptotic theorem is not assumed in this graph.
    B0, k = 3, 6
    initial = len(groups)
    while True:
        degree = defaultdict(int)
        for ys in groups.values():
            for y in ys:
                degree[y] += 1
        remove = {y for y in degree if degree[y] < gamma*n}
        after = {key: ys-remove for key, ys in groups.items() if len(ys-remove) >= k}
        if groups == after:
            break
        groups = after
    assert groups == {(x, x.norm()): ys for x, ys in targets.items()}
    arms = {(x, y) for (x, _), ys in groups.items() for y in ys}
    asymmetric = len({(x, y) for x, y in arms if (y, x) not in arms})
    assert asymmetric == len(arms)
    print("sites", n, "rotation probability", probability,
          "maximizing references retain", retained, "arms")
    print("groups before/after pruning", initial, len(groups), "surviving arms",
          len(arms), "without reverse", asymmetric)
    return P, centers, targets, gamma, B0, k


def grow(P, centers, targets, gamma, B0, k):
    n = len(P)
    # A recipe is either a seed index, or an expansion/recovery formula
    # together with two earlier recipes and the two reference rotations.
    T = {ZERO: 0}
    values = [ZERO]
    history = [len(T)]
    while True:
        slices = {x: ys & T.keys() for x, ys in targets.items()}
        s = len(T)
        thin = {x: part for x, part in slices.items() if 0 < len(part) < B0}
        incidences = sum(map(len, slices.values()))
        assert incidences >= gamma*n*s
        if sum(map(len, thin.values())) < gamma*n*s/2:
            break
        x = next(x for x in centers if x in thin and len(thin[x]) >= gamma*s/2)
        idx = len(values)
        values.append(x)
        y = ordered(thin[x])[-1]
        a = (y-x)/(-x)
        for z in targets[x]-T.keys():
            b = (z-x)/(-x)
            assert a in U and b in U and a != b
            T[z] = ("expand", idx, T[y], a, b)
        assert len(T) >= s*(1+gamma*k/(4*B0))
        history.append(len(T))
    groups = {x: ys for x, ys in slices.items() if len(ys) >= B0}
    assert sum(map(len, groups.values())) >= gamma*n*s/2
    pins = {}
    for x, ys in groups.items():
        y, z = x-I*x, x+I*x
        assert {y, z} <= ys
        pins[x] = ("recover", T[y], T[z], I, -I)
    assert len(pins.keys() & T.keys()) == 2
    print("targets by expansion", history, "variables", len(values),
          "recovered pins", len(pins), "overlapping roles", len(pins.keys() & T.keys()))
    return T, pins, values, groups


def numeric(recipe, r):
    if isinstance(recipe, int):
        return tuple(ONE if j == recipe else ZERO for j in range(r))
    kind, first, second, *us = recipe
    x, y = numeric(first, r), numeric(second, r)
    if kind == "diff":
        return sub(x, y)
    a, b = us
    w = b/a
    if kind == "expand":
        return sub(scale(ONE-w, x), scale(-w, y))
    assert kind == "recover"
    return scale(ONE/(ONE-w), sub(y, scale(w, x)))


def lift(T, pins, values, groups):
    r = len(values)
    both = T.keys() & pins.keys()
    rel = [("diff", pins[x], T[x]) for x in ordered(both)]
    for x, ys in groups.items():
        for y, z in combinations(ordered(ys), 2):
            a, b = (y-x)/(-x), (z-x)/(-x)
            assert a in U and b in U
            predicted = ("expand", pins[x], T[y], a, b)
            rel.append(("diff", T[z], predicted))
    rows = [numeric(rec, r) for rec in rel]
    assert all(not dot(row, values) for row in rows)
    reduced, pivots, independent = rref(rows)
    assert len(independent) == 2

    def project(site, rec):
        row = numeric(rec, r)
        assert dot(row, values) == site
        for j, b in zip(pivots, reduced):
            row = sub(row, scale(row[j], b))
        assert dot(row, values) == site
        return row

    targets = {y: project(y, rec) for y, rec in T.items()}
    recovered = {x: project(x, rec) for x, rec in pins.items()}
    assert all(targets[x] == recovered[x] for x in both)
    points = targets | recovered
    assert len(set(points.values())) == len(points)
    print("relation rows", len(rows), "rank", len(independent),
          "distinct lifted sites", len(points))
    return points, [rel[j] for j in independent]


def line_key(p, q):
    v = sub(q, p)
    j = next(j for j, z in enumerate(v) if z)
    d = scale(ONE/v[j], v)
    return j, d, sub(p, scale(p[j], d))


def count_lines(points, T, pins, groups):
    lines = defaultdict(int)
    for x, ys in groups.items():
        keys = {line_key(points[x], points[y]) for y in ys}
        assert len(keys) == 1
        lines[keys.pop()] += len(ys)
    short = long = ratios = 0
    biggest = []
    counts = []
    for (j, direction, intercept), count in lines.items():
        sites = {x for x, row in points.items()
                 if sub(row, scale(row[j], direction)) == intercept}
        a, b = len(sites & pins.keys()), len(sites & T.keys())
        counts.append((a, b, count))
        assert count <= a*b and b >= 3
        if b <= isqrt(len(T)):
            short += count
        else:
            long += count
            if a > len(biggest):
                biggest = ordered(sites & pins.keys())
        for p, q in combinations(ordered(sites), 2):
            gap = points[q][j]-points[p][j]
            assert gap
            for z in sites:
                c = (points[z][j]-points[p][j])/gap
                assert c == (z-p)/(q-p)
                ratios += 1
    assert short and long and len(biggest) == 3
    assert short+long == sum(map(len, groups.values()))
    print("line populations (pins, targets, arms)", sorted(counts))
    print("short/long arms", short, long, "collinear ratio checks", ratios)
    return biggest


# Sparse integer polynomials. A bit mask records the variables with degree
# one in a monomial. Every product below must pass the disjoint-input test.
def add(P, Q, sign=1):
    result = P.copy()
    for m, a in Q.items():
        result[m] = result.get(m, 0)+sign*a
        if not result[m]:
            del result[m]
    return result


def mul(P, Q):
    result = {}
    for m, a in P.items():
        for n, b in Q.items():
            assert not m & n
            exponent = m | n
            assert exponent not in result
            result[exponent] = a*b
    return result


def polynomial_row(recipe, r, inputs):
    if isinstance(recipe, int):
        return [{0: 1} if j == recipe else {} for j in range(r)], {0: 1}
    kind, first, second, *us = recipe
    A, D = polynomial_row(first, r, inputs)
    B, E = polynomial_row(second, r, inputs)
    DE = mul(D, E)
    A = [mul(a, E) for a in A]
    B = [mul(b, D) for b in B]
    if kind == "diff":
        return [add(a, b, -1) for a, b in zip(A, B)], DE
    # Each occurrence gets two fresh indices, even for repeated rotations.
    i = len(inputs)
    inputs.extend(us)
    u, v = {1 << i: 1}, {1 << (i+1): 1}
    difference = add(u, v, -1)
    if kind == "expand":
        return [add(mul(difference, a), mul(v, b)) for a, b in zip(A, B)], mul(u, DE)
    assert kind == "recover"
    return [add(mul(u, b), mul(v, a), -1) for a, b in zip(A, B)], mul(difference, DE)


def det(matrix):
    if not matrix:
        return {0: 1}
    result = {}
    for j, entry in enumerate(matrix[0]):
        if entry:
            minor = [row[:j]+row[j+1:] for row in matrix[1:]]
            result = add(result, mul(entry, det(minor)), (-1)**j)
    return result


def conjugate(z):
    return Gaussian(z.re, -z.im)


def cramer(pins, relations, triple, r):
    p, q, z = triple
    recipes = relations + [("diff", pins[x], pins[p]) for x in (q, z)]
    rows = [numeric(rec, r) for rec in recipes]
    _, cols, _ = rref(rows[:-1])
    assert len(cols) == len(rows)-1 == 3
    inputs = []
    polys = [polynomial_row(rec, r, inputs) for rec in recipes]
    assert all(u in U for u in inputs)
    values = {0: ONE}

    def term(mask):
        if mask not in values:
            bit = mask & -mask
            values[mask] = inputs[bit.bit_length()-1]*term(mask ^ bit)
        return values[mask]

    def evaluate(P):
        return sum((a*term(m) for m, a in P.items()), ZERO)

    for row, (N, D) in zip(rows, polys):
        d = evaluate(D)
        assert d and tuple(evaluate(a)/d for a in N) == row
    square = [[N[j] for j in cols] for N, _ in polys]
    det_q = det(square[:-1])
    det_z = det(square[:-2]+square[-1:])
    # The minors used cleared rows. Restore the two difference denominators.
    numerator = mul(det_z, polys[-2][1])
    denominator = mul(det_q, polys[-1][1])
    ratio = evaluate(numerator)/evaluate(denominator)
    assert ratio == (z-p)/(q-p)
    support = 0
    for m in numerator.keys() | denominator.keys():
        support |= m
    assert support.bit_count() <= len(inputs)
    degree = max(m.bit_count() for m in numerator.keys() | denominator.keys())

    def reverse(P):
        return {support ^ m: a for m, a in P.items()}

    def coefficient_sum(P):
        return sum(map(abs, P.values()))

    for poly in (numerator, denominator):
        assert coefficient_sum(reverse(poly)) == coefficient_sum(poly)
        assert evaluate(reverse(poly)) == term(support)*conjugate(evaluate(poly))
    assert evaluate(reverse(numerator))/evaluate(reverse(denominator)) == conjugate(ratio)
    print("Cramer ratio", ratio.re, ratio.im, "inputs", len(inputs), "degree", degree,
          "sum of separate degrees", support.bit_count(), "coefficient sums",
          coefficient_sum(numerator), coefficient_sum(denominator))


def circumcenter(a, b, c):
    # Solve for X and its conjugate as two complex unknowns.
    r, s = a-b, a-c
    u, v = a.norm()-b.norm(), a.norm()-c.norm()
    det0 = conjugate(r)*s-r*conjugate(s)
    assert det0
    x = (u*s-v*r)/det0
    y = (v*conjugate(r)-u*conjugate(s))/det0
    assert conjugate(x) == y
    assert (a-x).norm() == (b-x).norm() == (c-x).norm() > 0
    return x


def check_centers(groups, triple):
    p, q, z = triple
    expected = Gaussian(F(3, 2), F(1, 2))
    assert circumcenter(p, q, z) == expected
    count = 0
    for base, other in combinations(triple, 2):
        def normalized(a):
            return (a-base)/(other-base)

        assert circumcenter(*map(normalized, triple)) == normalized(expected)
        for x, ys in groups.items():
            for sites in combinations(ordered(ys), 3):
                assert circumcenter(*map(normalized, sites)) == normalized(x)
                count += 1
    print("normalized circumcenter checks", count, "plus three on the recovered pins")


if __name__ == "__main__":
    data = graph()
    T, pins, values, groups = grow(*data)
    points, relations = lift(T, pins, values, groups)
    triple = count_lines(points, T, pins, groups)
    cramer(pins, relations, triple, len(values))
    check_centers(groups, triple)
