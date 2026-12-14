#!/usr/bin/env python3
"""Finite controls only. Standard library; all arithmetic exact."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd


def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))


def orth(rows):
    basis = []
    for row in rows:
        v = list(row)
        for w, w2 in basis:
            c = F(dot(v, w), w2)
            if c:
                v = [x-c*y for x, y in zip(v, w, strict=True)]
        if any(v):
            basis.append((v, dot(v, v)))
    return basis


def diff(a, b):
    return tuple(x-y for x, y in zip(a, b, strict=True))


def mul(a, b):  # Q(sqrt(2))
    return (a[0]*b[0]+2*a[1]*b[1], a[0]*b[1]+a[1]*b[0])


def norm2(a):
    x, y = a[:2], a[2:]
    u, v = mul(x, x), mul(y, y)
    return (u[0]+v[0], u[1]+v[1])


def parallel(a, b):
    return mul(a[:2], b[2:]) == mul(b[:2], a[2:])


def instance(P):
    n = len(P)
    N = range(n)
    assert len(set(P)) == n
    Wperp = orth([[1]*n, *zip(*P)])
    q = n-len(Wperp)
    U = [[int(i == j)-sum(F(w[i]*w[j], w2) for w, w2 in Wperp)
          for j in N] for i in N]
    assert sum(U[i][i] for i in N) == q
    assert all(dot(U[i], U[j]) == U[i][j] for i in N for j in N)
    lines = {frozenset(t for t in N if parallel(diff(P[j], P[i]), diff(P[t], P[i])))
             for i, j in combinations(N, 2)}
    cols = {}
    for x, y in product(N, repeat=2):
        if x != y:
            cols.setdefault(norm2(diff(P[x], P[y])), [[] for _ in N])[x].append(y)
    r = len(cols)-len(orth(zip(*cols)))
    Arows, Crows = [], []
    for lists in cols.values():
        A = [[sum(U[y][z] for y in lists[x]) for z in N] for x in N]
        mean = [sum(col)*F(1, n) for col in zip(*A)]
        C = [diff(a, mean) for a in A]
        Arows.append(A)
        Crows.append(C)
    total = empty = gain = 0
    for L in sorted({1, 2, max(map(len, lines)), n}):
        rich = [line for line in lines if len(line) > L]
        X = sorted(set(N).difference(*rich))
        m = len(X)
        assert m >= q-len(rich)*r
        if L*L >= 2*n:
            assert len(rich)*L <= 2*n
        C = [[t for x in X for t in c[x]] for c in Crows]
        assert len(orth(C)) <= r
        for K, M in product(sorted({1, 2, n}), sorted({n, 2*n, n*n})):
            D, diagonal, B = [], [], 0
            for A, lists in zip(Arows, cols.values(), strict=True):
                keep = [len(lists[x]) <= K and sum(map(len, lists)) <= M for x in N]
                B += sum(len(lists[x]) for x in N if not keep[x])
                D.append([v if keep[x] else 0 for x in X for v in A[x]])
                diagonal.append(sum(U[y][y] for x in X if keep[x] for y in lists[x]))
            G = [[dot(d, e) for e in D] for d in D]
            tr = sum(dot(d, d) for d in D)
            off = sum((g-(diagonal[i] if i == j else 0))**2
                      for i, row in enumerate(G) for j, g in enumerate(row))
            diag = dot(diagonal, diagonal)
            assert off <= K*M*n*q
            assert diag <= M*n*q
            assert max(0, (m-1)*q-B-tr)**2 <= n*n*q*K*L
            err = sum(sum(z*z for z in diff(c, d)) for c, d in zip(C, D, strict=True))
            assert err <= 4*B+2*K*n
            assert max(0, tr-err)**2 <= r*sum(dot(row, row) for row in G)
            total += 1
            empty += not X
            gain += len(orth(D)) > r
    return total, empty, gain


def gram():
    grids = [
        [(i, 0) for i in range(9)],
        [(i, j) for i in range(3) for j in range(3)],
        [(i, j) for i in range(4) for j in (0, 2)],
        [(i, 0) for i in range(5)]+[(2, j) for j in (-2, -1, 1, 2)],
        [(i, i*i % 5) for i in range(8)],
    ]
    sets = [[(x, 0, y, 0) for x, y in grid] for grid in grids]
    sets += [
        [(i % 3, i//3, 0, (i*i) % 3) for i in range(9)],
        [(i, j, i-j, (i+j) % 2) for i in range(4) for j in range(2)],
        [(0, 0, 0, 0), (1, 0, 0, 0), (0, 1, 0, 0),
         (0, 0, 1, 0), (0, 0, 0, 1)],  # q = 0
    ]
    counts = list(map(sum, zip(*(instance(P) for P in sets))))
    assert all(counts)
    print("Gram cases, empty pin sets, trimmed ranks above r:", *counts)


def powers():
    count = 0
    # Affine exponent checks at the vertices of an enlarged parameter box.
    for a, delta in product((F(0), F(1, 7)), (F(0), F(1, 32))):
        R, K, M, L = 1-a-8*delta, a+2*delta, 1+2*delta, 1-a-4*delta
        assert 2*L > 1 and 1-L+R <= 1-4*delta and 1+K <= 2-delta
        assert 3-M <= 2-2*delta and 2+a+delta-K <= 2-delta
        assert 2+1+K+L <= 4-2*delta and K+R+2+M <= 4-4*delta
        count += 1
    print("exponent vertices:", count)


def polygon():
    count = 0
    for k in range(5, 202, 2):
        phi = sum(gcd(j, k) == 1 for j in range(k))
        for deleted, center in ((0, 0), (1, 0), (0, 1)):
            n = k-deleted+center
            multiplicity = [0]*((k+1)//2)
            for i, j in combinations(range(k-deleted), 2):
                multiplicity[min(j-i, k-j+i)] += 1
            assert all(v == k-2*deleted for v in multiplicity[1:])
            d = len(multiplicity)-1+center
            assert d == n//2 and k == 2*d+1-2*center
            assert 2*d-phi == k-1-phi+2*center
            count += 1
    print("odd polygon profiles:", count)


if __name__ == "__main__":
    gram()
    powers()
    polygon()
