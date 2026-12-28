"""Exact finite diagnostics for ratio-samples.md. Python 3.10+."""

from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from math import gcd


def rank(rows):
    basis = {}
    for row in rows:
        v = list(row)
        for i in range(len(v)):
            a = v[i]
            if not a:
                continue
            if i not in basis:
                basis[i] = v
                break
            w = basis[i]
            v = [w[i]*x-a*y for x, y in zip(v, w)]
            g = gcd(*v)
            if g:
                v = [x//g for x in v]
    return len(basis)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def norm(x):
    return dot(x, x)


def exceptional():
    def f(p):
        x, y = p
        return (-2*x*y, x*x-y*y)

    grid = list(product(range(-3, 4), repeat=2))
    for x, y in permutations(grid, 2):
        assert dot(sub(x, y), sub(f(x), f(y))) == -(x[1]+y[1])*norm(sub(x, y))
    p = (2, 1)
    centers = []
    for s in (1, 2, 4, 5, 8):
        v = sub(f(p), (0, s))
        for r in (1, 2, 4, 5, 8):
            circle = [(p[0]+a, p[1]+b) for a, b in grid if a*a+b*b == r]
            values = {dot(sub(y, p), sub(f(y), v)) for y in circle}
            assert (len(values) == 1) == (s == r)
            if len(values) == 1:
                centers.append(r)
    print("Quadratic field, ordered pairs", len(grid)*(len(grid)-1),
          "unique squared radii", centers)


def matmul(m, n):
    return [[dot(row, col) for col in zip(*n)] for row in m]


def dual():
    H = [[0, 0, 0, 1], [0, -2, 0, 0], [0, 0, -2, 0], [1, 0, 0, 0]]
    grid = list(product(range(-2, 3), repeat=2))
    quadric_rows = []
    for x, y in grid:
        v = [1, x, y, x*x+y*y]
        quadric_rows.append([a*b for i, a in enumerate(v) for b in v[i:]])
    assert rank(quadric_rows) == 9
    count = 0
    for a, b, c, d in product(range(-2, 3), repeat=4):
        M = [[0, 0, 0, 0], [b, a, -c, 0], [d, c, a, 0], [0, 2*b, 2*d, 2*a]]
        HM = matmul(H, M)
        for i, j in product(range(4), repeat=2):
            assert HM[i][j]+HM[j][i] == 2*a*H[i][j]
        count += 1
    print("Quadric restriction rank", rank(quadric_rows), "dual identities", count)


def jacobian(points):
    n = len(points)
    free = 2*n-4

    def row(i, j):
        v = sub(points[i], points[j])
        g = [0]*(2*n)
        for s in (0, 1):
            g[2*i+s] = v[s]
            g[2*j+s] = -v[s]
        return norm(v), g[4:]

    pinned = []
    samples = []
    for i in range(n):
        first = {}
        den, ref = row(i, (i+1) % n)

        for j in range(n):
            if j == i:
                continue
            value, r = row(i, j)
            if value in first:
                pinned.append(sub(r, first[value]))
            first[value] = r
            samples.append(tuple(den*a-value*b for a, b in zip(r, ref)))

    basis = []
    for r in pinned:
        if rank(basis+[r]) > len(basis):
            basis.append(r)
    assert rank(basis+samples) == free
    hits = Counter()
    for k in (1, 2):
        for group in combinations(samples, k):
            hits[k, free-rank(basis+list(group))] += 1
    print("Anchored variables", free, "initial nullity", free-len(basis),
          "counts by (draws, nullity)", sorted(hits.items()))
    return free-len(basis)


if __name__ == "__main__":
    exceptional()
    dual()
    assert jacobian(list(product(range(2), range(3)))) == 1
    assert jacobian(list(product(range(3), range(3)))) == 0
    assert jacobian([(a, b) for b in (0, 11) for a in range(4)]) > 0
