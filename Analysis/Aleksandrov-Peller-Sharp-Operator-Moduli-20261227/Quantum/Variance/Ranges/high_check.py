"""Exact checker for the cyclic obstruction in D >= 5, using the standard library.

Run python3 high_check.py [D ...].  For all D >= 8 every unperturbed
shift reads a cyclic window of length four from (56,64,61,89,67,...,67).
There are three wrapping windows, four starting at positions 0..3,
and D-7 constant windows.  Hence 5..8 exhaust the sparse cases.
The uniform estimates and the determinant reduction for the perturbed
examples appear in reviews/nine-high.md.  Additional explicit dimensions can be
given on the command line.
"""
from fractions import Fraction as F
from sys import argv

tau = F(5, 8)
delta = F(1, 100)
zero = F(0)
one = F(1)
b0, c0 = F(27, 43), F(773, 215)


def linear(*terms):
    return tuple(sum(s * value for (s, _), value in zip(terms, entries))
                 for entries in zip(*(v for _, v in terms)))


def shift(v, s):
    j = s % len(v)
    return v[-j:] + v[:-j]


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def l1(a):
    return sum(abs(x) for x in a)


def dist(a, b):
    return l1(linear((1, a), (-1, b)))


def functional(D):
    return (56, 64, 61, 89) + (67,) * (D - 4)


def windows(D):
    L = functional(D)
    return [tuple(L[(i + j) % D] for j in range(4)) for i in range(D)]


def readings(v):
    # Only four weights of L differ from 67.
    assert sum(v) == 1
    return tuple(67 - 11*v[-i] - 3*v[1-i] - 6*v[2-i] + 22*v[3-i]
                 for i in range(len(v)))


def determinant(rows):
    a = [list(map(F, row)) for row in rows]
    n = len(a)
    assert all(len(r) == n for r in a)
    det = one
    for j in range(n):
        k = next((i for i in range(j, n) if a[i][j]), None)
        if k is None:
            return zero
        if k != j:
            det = -det
            a[k], a[j] = a[j], a[k]
        det *= a[j][j]
        for i in range(j+1, n):
            if a[i][j]:
                q = a[i][j] / a[j][j]
                for k in range(j, n):
                    a[i][k] -= q * a[j][k]
    return det


def reduced_minor(A, B, B1, p):
    # Last rows v_j have 3/8 in column 0 and a unit entry in column j.
    # Retain columns 0, 2, 3, D-1, 4,...,D-2 and clear column 0.
    return determinant([(v[0]-F(3, 8)*sum(v[4:-1]), v[2], v[3], v[-1])
                        for v in (A, B, B1, p)])


def sparse(D, show=False):
    assert D >= 5 and 8*b0 + 5*c0 == 23 and -3*b0 + 25*c0 == 88
    if D >= 8:
        assert windows(D) == (windows(8)[:4] + [(67,)*4]*(D-7) +
                              windows(8)[-3:])
    A = (8, -7) + (zero,) * (D-2)
    B = (4+b0+c0, -b0, -c0) + (zero,) * (D-4) + (-3,)
    B1 = shift(B, 1)
    p = tuple(F(j, 44) for j in (0, 216, -53, -119)) + (zero,) * (D-4)
    C = linear((1/(1-tau), p), (-tau/(1-tau), B1))
    assert p == linear((F(27, 44), shift(A, 1)), (F(17, 44), shift(A, 2)))
    assert C[:4] == (5, -F(872,1419), -F(3073,1419), -F(577,473))
    assert reduced_minor(A, B, B1, p) == F(13584, 215)
    for name, v in [('A', A), ('B1', B1), ('C', C)]:
        assert all(x == 0 for x in v[4:])
        vals = tuple(dot(v[:4], w) for w in windows(D))
        assert vals == readings(v)
        if show:
            print('sparse', D, name, *(str(x) for x in vals))
    a, b, c = map(readings, (A, B, C))
    assert a[:3] == (0, 85, -135) and min(a[3:]) >= 67
    assert b[:2] == (0, 0) and min(b[2:]) >= 1
    assert c[0] == 0 and min(c[1:]) >= 8 and c[2] >= 23
    return A, B, p, C


def full(D):
    oldA, oldB, oldp, oldC = sparse(D)
    L = functional(D)
    eps = F(1, 10**6 * D)
    e2 = eps**2
    alpha = beta = e2
    a1 = -7 + eps * F(sum(x - 56 for x in L[2:-2]), 8)
    A = (1-a1+(D-4)*eps, a1) + (-eps,)*(D-4) + (zero, zero)
    u = e2 * sum(56-x for x in L[3:-1])
    v = e2 * sum(64-x for x in L[4:])
    b = b0 + (25*u-5*v)/215
    c = c0 + (3*u+8*v)/215
    B = (4+b+c+(D-4)*e2, -b, -c) + (-e2,)*(D-4) + (-3,)
    B1 = shift(B, 1)
    rA, rB = readings(A), readings(B)
    assert rA[0] == 0 and rA[1] > 0 > rA[2] and min(rA[3:]) > 0
    assert rB[:2] == (0, 0) and min(rB[2:]) > 0
    assert A[-2:] == (0, 0) and max(A[1:-2]) < 0 and max(B[1:]) < 0
    theta = -rA[2] / (rA[1] - rA[2])
    p = linear((theta, shift(A, 1)), (1-theta, shift(A, 2)))
    assert 0 < theta < 1 and p[0] == 0 and dot(L, p) == 0
    assert all(x == -eps for x in p[4:-1]) and p[-1] == -(1-theta)*eps
    assert dist(A, oldA) < F(1, 10**5) and dist(B, oldB) < F(1, 10**10)
    assert dist(p, oldp) < F(1, 10**4)
    assert reduced_minor(A, B, B1, p) > 60
    gamma = 1 - tau - alpha - beta
    C = linear((1/(1-tau), p), (-tau/(1-tau), B1))
    bar = linear((1/gamma, p), (-tau/gamma, B1),
                 (-alpha/gamma, A), (-beta/gamma, B))
    Aprime = linear((delta, A), (1-delta, bar))
    pieces = []
    for j in range(4, D-1):
        w = list(bar)
        w[0] += 3*e2/8
        w[1] -= 11*e2/8
        w[j] += e2
        pieces.append(tuple(w))
    pieces.append(linear((D-4, bar), *((-1, w) for w in pieces)))
    assert len(pieces) == D-4
    for w in (C, bar, *pieces, Aprime):
        vals = readings(w)
        assert vals[0] == 0 and min(vals[1:]) > 0 and max(w[1:]) < 0
        if w != Aprime:
            assert dist(w, oldC) < F(1, 1000)
    for first, weight in ((A, alpha), (Aprime, alpha/delta)):
        h = (1-beta-tau-weight)/(D-4)
        rows = (first, B, B1, *pieces)
        weights = (weight, beta, tau) + (h,) * (D-4)
        assert min(weights) > 0 and sum(weights) == 1
        assert linear(*zip(weights, rows)) == p
        # Adjoining B2 is the regular-code construction.
        if D <= 24:
            assert determinant((*rows, shift(B, 2))) != 0
            assert determinant((*rows, shift(A, 1))) != 0
    # All nonzero shifts in the remaining sector have H=-x_0>0.
    for w, start in ((A, 3), (B, 2), (Aprime, 1),
                     *((w, 1) for w in pieces)):
        assert all(w[-i] < 0 for i in range(start, D))
    print('perturbed', D, 'OK')


if __name__ == '__main__':
    for D in range(5, 9):
        sparse(D, show=True)
    for D in sorted(set(range(5, 13)) | set(map(int, argv[1:]))):
        full(D)
