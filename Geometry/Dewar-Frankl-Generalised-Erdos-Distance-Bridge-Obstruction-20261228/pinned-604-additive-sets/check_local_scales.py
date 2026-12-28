"""Exact checks for local-scales.md. Python 3.10+, standard library.

The recovery routines take only the supplied scaled distance rows. The
coordinates and the five hidden scales are used to check the outputs.
"""

from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def norm(x):
    return dot(x, x)


def dist(x, y):
    return norm(sub(x, y))


def rref(rows):
    a = [list(map(Q, row)) for row in rows]
    pivots = []
    for j in range(len(a[0])):
        i = len(pivots)
        k = next((k for k in range(i, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[i], a[k] = a[k], a[i]
        a[i] = [x / a[i][j] for x in a[i]]
        for k in range(len(a)):
            if k != i and a[k][j]:
                a[k] = [x - a[k][j] * y for x, y in zip(a[k], a[i])]
        pivots.append(j)
    return a, pivots


def rank(rows):
    return len(rref(rows)[1])


def kernel_vector(rows):
    # All systems here have nullity one.
    a, p = rref(rows)
    assert len(p) + 1 == len(a[0])
    j, = set(range(len(a[0]))) - set(p)
    sol = [Q(0)] * len(a[0])
    sol[j] = Q(1)
    for i, c in enumerate(p):
        sol[c] = -a[i][j]
    assert all(dot(row, sol) == 0 for row in rows)
    return sol


def solve(rows, rhs):
    a, p = rref([(*row, b) for row, b in zip(rows, rhs)])
    assert p == list(range(len(rows[0])))
    return [a[i][-1] for i in p]


def homogeneous(d):
    x, y, z = d
    return x*x, 2*x*y, 2*x*z, y*y, 2*y*z, z*z


def affine(d):
    return (1, *d, *homogeneous(d))


def symmetric(v):
    a, b, c, d, e, f = v
    return (a, b, c), (b, d, e), (c, e, f)


def apply(mat, x):
    return tuple(dot(row, x) for row in mat)


def target_polynomials(y):
    s, t = y
    r = norm(y)
    return 1, s, t, s*s, s*t, t*t, s*r, t*r, r*r


def data(anchors, scales, targets):
    return [[c * dist(x, y) for y in targets] for x, c in zip(anchors, scales)]


def rescale(rows, scale_ratios):
    return [[e / r for e in row] for r, row in zip(scale_ratios, rows)]


def anchor_triangle(equal_rows):
    # Recover the Gram matrix and three squared lengths in the common scale.
    matrix, rhs = [], []
    for a, b, c in zip(*equal_rows):
        x, y = a-b, a-c
        matrix.append((x*x, 2*x*y, y*y, x, y, 1))
        rhs.append(4*a)
    u, v, w, *_ = solve(matrix, rhs)
    delta = u*w - v*v
    assert delta > 0
    return w/delta, u/delta, (w+u+2*v)/delta


def recover_plane(rows):
    # Test every three-row projection and propagate the ratios from their
    # quadratic null directions. No anchor coordinates are used here.
    n = len(rows)
    ratios = [None] * n
    ratios[0] = Q(1)
    equations = {}
    for ids in combinations(range(n), 3):
        mat = [affine(d) for d in zip(*(rows[i] for i in ids))]
        if rank(mat) < 9:
            continue
        form = kernel_vector(mat)
        h = symmetric(form[-6:])
        assert rank(h) == 2
        axis = kernel_vector(h)
        assert all(axis) and dot(axis, form[1:4])
        equations[ids] = form, axis
    assert equations
    for _ in range(n):
        for ids, (_, axis) in equations.items():
            j = next((i for i, v in enumerate(ids) if ratios[v] is not None), None)
            if j is None:
                continue
            coeff = ratios[ids[j]] / axis[j]
            for v, t in zip(ids, axis):
                r = t * coeff
                assert r > 0 and ratios[v] in (None, r)
                ratios[v] = r
    assert all(ratios)
    lengths = {}
    common = rescale(rows, ratios)
    for ids in equations:
        d = anchor_triangle([common[i] for i in ids])
        for pair, value in zip(combinations(ids, 2), d):
            assert lengths.setdefault(pair, value) == value
    assert len(lengths) == n*(n-1)//2
    return ratios, equations, lengths


def recover_line(rows):
    # Three coordinates identify the projective plane of the five rows.
    pivots = rref(rows)[1]
    assert len(pivots) == 3
    proj = [tuple(row[j] for j in pivots) for row in rows]
    last = (1, 1, 1)
    assert rank([*rows, [1]*len(rows[0])]) == 3
    design = [homogeneous(p) for p in proj]
    conic = kernel_vector(design)
    # The known point at infinity can replace any of the five anchors.
    for ids in combinations(range(5), 4):
        alternative = kernel_vector([design[i] for i in ids] + [homogeneous(last)])
        assert alternative == conic
    mat = symmetric(conic)
    assert rank(mat) == 3
    tangent = apply(mat, last)
    assert dot(last, tangent) == 0
    scales = [dot(p, tangent) for p in proj]
    assert all(scales)
    ratios = [c / scales[0] for c in scales]
    assert min(ratios) > 0
    common = rescale(rows, ratios)
    # A difference of columns kills the common quadratic coefficient.
    # Find a nonconstant such difference and use it as an affine parameter.
    for i, j in combinations(range(len(rows[0])), 2):
        t = [row[i] - row[j] for row in common]
        if len(set(t)) > 1:
            break
    assert len(set(t)) == len(rows)
    parameter = [(v*v, v, 1) for v in t]
    leading = set()
    for col in zip(*common):
        fit = solve(parameter, col)
        assert all(dot(row, fit) == y for row, y in zip(parameter, col))
        leading.add(fit[0])
    a, = leading
    assert a > 0
    lengths = {(i, j): a*(t[i]-t[j])**2 for i, j in combinations(range(len(t)), 2)}
    return ratios, lengths, pivots, conic, tangent


def verify(anchors, scales, ratios, lengths):
    assert ratios == [c / scales[0] for c in scales]
    for i, j in combinations(range(len(anchors)), 2):
        assert lengths[i, j] == scales[0]*dist(anchors[i], anchors[j])


def plane_case(targets, scales):
    anchors = [(-4, 1), (5, 1), (3, 1), (-2, -2), (7, 5)]
    supplied = data(anchors, scales, targets)
    ratios, equations, lengths = recover_plane(supplied)
    verify(anchors, scales, ratios, lengths)
    for ids in combinations(range(len(anchors)), 3):
        a, b, c = [anchors[i] for i in ids]
        r, s = sub(b, a), sub(c, a)
        assert (ids in equations) == (r[0]*s[1] != r[1]*s[0])
    extra = [(Q(1, 2), Q(-7, 3)), (9, -1), (-3, -5)]
    testing = data(anchors, scales, extra)
    for ids, (poly, axis) in equations.items():
        for d in zip(*(testing[i] for i in ids)):
            assert dot(poly, affine(d)) == 0
        assert [x / axis[0] for x in axis] == [scales[i] / scales[ids[0]] for i in ids]
    print("plane rank-nine affine systems", len(equations), "rank-two quadratic blocks",
          len(equations), "extra evaluations", len(extra)*len(equations))
    print("plane ratios", *ratios, "mutual lengths", len(lengths))


def transverse(equal_rows, baseline, targets, scale):
    # With collinear anchors there can be a reflection choice for each
    # target. Absolute transverse coordinates follow from the two distances.
    longitudinal, squares = [], []
    for d, e in zip(equal_rows[0], equal_rows[1]):
        u = (d-e+baseline)/(2*baseline)
        longitudinal.append(u)
        squares.append(d/baseline-u*u)
    ambiguous = 0
    for i, j in combinations(range(len(targets)), 2):
        p = squares[i]*squares[j]
        root = Q(isqrt(p.numerator), isqrt(p.denominator))
        assert root*root == p
        a = (longitudinal[i]-longitudinal[j])**2 + squares[i]+squares[j]
        choices = {baseline*(a + 2*s*root) for s in (-1, 1)}
        assert scale*dist(targets[i], targets[j]) in choices
        ambiguous += len(choices) == 2
    return ambiguous


def line_case(origin, step, targets, scales):
    def place(t):
        return tuple(x + t*u for x, u in zip(origin, step))

    anchors = [place(t) for t in (0, 1, -1, Q(7, 4), 3)]
    assert not set(anchors) & set(targets)
    supplied = data(anchors, scales, targets)
    ratios, lengths, pivots, conic, tangent = recover_line(supplied)
    verify(anchors, scales, ratios, lengths)
    # Check the tangent with the actual longitudinal coordinate. Also
    # test further rows on the conic that were not in the supplied data.
    linear = [dot(step, sub(targets[j], origin)) for j in pivots]
    assert rank([(1, 1, 1), linear]) == 2
    assert dot(tangent, linear) == 0
    for t in (Q(1, 7), -4, 5):
        p = [dist(place(t), targets[j]) for j in pivots]
        assert dot(conic, homogeneous(p)) == 0
        assert dot(tangent, p) == dot(tangent, [supplied[0][j] for j in pivots])/scales[0]
    common = rescale(supplied, ratios)
    count = transverse(common, lengths[0, 1], targets, scales[0])
    print("line", step, "projected columns", pivots, "conic rank 3, tangent checked",
          "mutual lengths", len(lengths))
    print("line", step, "same conic from every four anchors and the all-ones vector")
    print("line", step, "distinct target columns", len(set(zip(*supplied))),
          "two transverse choices on", count, "target pairs")


if __name__ == "__main__":
    grid = list(product(range(3), repeat=2))
    assert rank([target_polynomials(y) for y in grid]) == 9
    print("target evaluation rank 9 on the 3 by 3 grid")
    hidden = [Q(3, 7), Q(11, 3), Q(5, 8), Q(4), Q(9, 10)]
    plane_case(grid, hidden)
    line_case((10, -5), (3, 4), grid, hidden)
    line_case((-8, 1), (2, 0), grid, hidden[::-1])
