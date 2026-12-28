"""Exact rational checks for projective-lengths.md. Python 3.10+."""

from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from math import isqrt


def dot(u, v):
    return sum(a*b for a, b in zip(u, v, strict=True))


def scale(c, v):
    return tuple(c*x for x in v)


def transpose(a):
    return list(zip(*a, strict=True))


def mv(a, v):
    return tuple(dot(row, v) for row in a)


def mm(a, b):
    return transpose([mv(a, col) for col in transpose(b)])


def reduce_rows(mat):
    rows = [list(map(F, row)) for row in mat]
    pivots = []
    for j in range(len(rows[0])):
        rank = len(pivots)
        k = next((i for i in range(rank, len(rows)) if rows[i][j]), None)
        if k is None:
            continue
        rows[k], rows[rank] = rows[rank], rows[k]
        pivot = scale(1/rows[rank][j], rows[rank])
        for i, row in enumerate(rows):
            if i != rank:
                rows[i] = [x-row[j]*y for x, y in zip(row, pivot)]
        rows[rank] = pivot
        pivots.append(j)
    return pivots, rows[:len(pivots)]


def null_line(mat):
    pivots, rows = reduce_rows(mat)
    n = len(mat[0])
    assert len(pivots) == n-1
    k, = set(range(n)).difference(pivots)
    ans = [F(1)]*n
    for j, row in zip(pivots, rows):
        ans[j] = -row[k]
    assert not any(mv(mat, ans))
    return tuple(ans)


def inverse(a):
    n = len(a)
    pivots, rows = reduce_rows([tuple(r)+tuple(int(i == j) for j in range(n))
                                for i, r in enumerate(a)])
    assert pivots == list(range(n))
    return [tuple(r[n:]) for r in rows]



def quadratic(points):
    n = len(points[0])
    indices = list(combinations_with_replacement(range(n), 2))
    rows = [[v[i]*v[j]*(1 if i == j else 2) for i, j in indices] for v in points]
    coefficients = dict(zip(indices, null_line(rows)))
    return [tuple(coefficients[min(i, j), max(i, j)] for j in range(n))
            for i in range(n)]


def normalize(a):
    c = next(x for row in a for x in row if x)
    return [scale(F(1)/c, row) for row in a]


def lift(p):
    return (1, *p, dot(p, p))


def pair(x, y):
    return x[0]*y[3]+x[3]*y[0]-2*dot(x[1:3], y[1:3])


def length(x, y):
    return pair(lift(x), lift(y))


def left(x):
    return 19 + 2*x[0]+x[1]


def right(x):
    return -13 + x[0]-x[1]


def obs(x, y):
    return left(x)*right(y)*length(x, y)


anchors = [(1, 0), (2, 1), (0, 3), (1, 1)]
gram = [tuple(left(x)*left(y)*length(x, y) for y in anchors) for x in anchors]


def column(y):
    return tuple(obs(x, y) for x in anchors)


def conic_case():
    targets = [(5, 0), (0, 5), (-3, 4), (3, -4), (4, 3)]
    cols = [column(y) for y in targets]
    c = transpose(cols[:3])
    # Select three independent rows and express each point in this basis.
    pivots, _ = reduce_rows(cols[:3])
    d = inverse([c[i] for i in pivots])
    z = [mv(d, [v[i] for i in pivots]) for v in cols]
    assert all(mv(c, u) == v for u, v in zip(z, cols))
    r = quadratic(z)
    g0 = mm(mm(c, inverse(r)), transpose(c))

    # All square roots may use one common projective rescaling.
    n = range(4)
    squares = [g0[i][i]/g0[0][0] for i in n]
    roots = [F(isqrt(v.numerator), isqrt(v.denominator)) for v in squares]
    assert [v*v for v in roots] == squares
    count = 0
    for signs in product((1, -1), repeat=3):
        t = [x*s for x, s in zip(roots, (1, *signs))]
        candidate = [tuple(g0[i][j]-g0[0][0]*t[i]*t[j] for j in n) for i in n]
        assert all(candidate[i][i] == 0 for i in n)
        count += normalize(candidate) == normalize(gram)
    assert count == 1
    print("five targets on one circle, 8 normal sign choices, 1 true Gram")


def interpolation_case():
    targets = [(-2, 3), (1, -2), (3, 2), (-2, -1)]
    matrix = inverse([column(y) for y in targets])
    rows = [mv(matrix, [obs(x, y) for y in targets])
            for x in product(range(4, 8), repeat=2)]
    assert normalize(quadratic(rows)) == normalize(gram)
    print("16 dual rows, rank 9 symmetric constraints, recovered Gram")


def infinity():
    # Unknown transformation swaps the first and last coordinates.
    def transformed(x):
        u = lift(x)
        return scale(left(x), (u[3], u[1], u[2], u[0]))

    def normal(a, r):
        rows = []
        for dx, dy in ((r, 0), (-r, 0), (0, r)):
            x = (a[0]+dx, a[1]+dy)
            v = transformed(x)
            rows.append((v[3], -2*v[1], -2*v[2], v[0]))
        return null_line(rows)

    centers = [(3, 4), (5, 3)]
    normals = [normal(x, r) for x in centers for r in (1, 2)]
    coeffs = null_line(transpose(normals))

    e = mv(transpose(normals[:2]), coeffs[:2])
    assert e[0] and not any(e[1:])
    sites = list(product(range(1, 7), repeat=2))
    recovered = [scale(1/pair(transformed(x), e), transformed(x)) for x in sites]
    for x, u in zip(sites, recovered):
        for y, v in zip(sites, recovered):
            assert pair(u, v)*e[0]**2 == length(x, y)
    print("two concentric pairs recover infinity and all 36-site lengths up to scale")


def differential():
    sites = list(product(range(1, 6), repeat=2))
    # Special conformal velocity, rate -2*x[0] - 2*y[0].
    def velocity(p):
        a, b = p
        return b*b-a*a, -2*a*b

    def rate(x, y):
        d = [a-b for a, b in zip(x, y)]
        v = [a-b for a, b in zip(velocity(x), velocity(y))]
        return F(2*dot(d, v), length(x, y))

    a, b = sites[:2]
    ties, broken = 0, 0
    for x in sites:
        for y in sites:
            if x == y:
                continue
            assert rate(x, y) == -2*(x[0]+y[0])
            if x not in (a, b) and y not in (a, b):
                assert rate(a, b)+rate(x, y) == rate(a, y)+rate(x, b)
                assert (F(obs(a, b)*obs(x, y), obs(a, y)*obs(x, b))
                        == F(length(a, b)*length(x, y), length(a, y)*length(x, b)))
            for z in sites:
                if y != z and length(x, y) == length(x, z):
                    ties += 1
                    broken += rate(x, y) != rate(x, z)
    assert broken > 0
    print(f"cross ratios fixed to first order, {broken} of {ties} ordered ties broken")


if __name__ == "__main__":
    conic_case()
    interpolation_case()
    infinity()
    differential()
