"""Exact finite stress cases only; the two-pair proof is analytic."""
from collections import defaultdict
from itertools import product
from math import isqrt


def dot(x, y):
    return x[0]*y[0]+x[1]*y[1]+x[2]*y[2]


def add(x, y):
    return x[0]+y[0], x[1]+y[1], x[2]+y[2]


def neg(x):
    return -x[0], -x[1], -x[2]


def sub(x, y):
    return x[0]-y[0], x[1]-y[1], x[2]-y[2]


def norm(x):
    return dot(x, x)


def double(x):
    return add(x, x)


def shells(limit):
    S = defaultdict(set)
    R = isqrt(limit)
    for x in product(range(-R, R+1), repeat=3):
        if 0 < norm(x) <= limit:
            S[norm(x)].add(x)
    return S


def cross(w, v, X, Z):
    for x, z in product(X, Z):
        first = add(sub(sub(w, v), x), z)
        second = sub(sub(add(w, v), x), z)
        assert dot(first, v) < 0 < dot(second, v)
        assert dot(first, w) > 0 and dot(second, w) > 0


def check(limit):
    S = shells(limit)
    rows = mixed = terms = both = products = zeros = 0
    for n in sorted(S):
        for p in sorted(S[n]):
            if tuple(sorted(map(abs, p))) != p:
                continue
            for r in sorted(S[n]-{p, neg(p)}):
                # w,v and all centers below are DOUBLED physical frequencies.
                w, v = add(p, r), sub(p, r)
                assert dot(w, v) == 0 and norm(w)*norm(v) > 0
                for t in sorted(j for j in S if j < n):
                    rows += 1
                    J = [{sub(q, h) for q in S[t]}
                         for h in (p, r, neg(p), neg(r))]
                    assert not J[0] & J[2] and not J[1] & J[3]
                    A, B = J[0] & J[1], J[0] & J[3]
                    X = {add(double(x), w) for x in A}
                    Z = {add(double(y), v) for y in B}
                    assert len(X) == len(A) and len(Z) == len(B)
                    if X or Z:
                        mixed += 1
                    terms += len(X)+len(Z)
                    if X and Z:
                        both += 1
                    products += len(X)*len(Z)
                    for center, axis, other in ((X, v, w), (Z, w, v)):
                        for x in center:
                            assert dot(x, axis) == 0
                            assert norm(x)+norm(axis) == 4*t
                            assert norm(x) < norm(other)
                            zeros += int(norm(x) == 0)
                    U = {add(x, v) for x in X} | {add(z, w) for z in Z}
                    V = {sub(x, v) for x in X} | {sub(w, z) for z in Z}
                    for Y in (U, V):
                        assert len(Y) == len(X)+len(Z)
                        assert all(norm(x) == 4*t and neg(x) not in Y for x in Y)
                    cross(w, v, X, Z)
    print("three-dimensional radius-square cap", limit)
    print("represented shells, rows, nonempty rows", len(S), rows, mixed)
    print("centers, zero centers, both-channel rows, cross products",
          terms, zeros, both, products)
    assert zeros and products


def extremes():
    # Here indices are undoubled; the construction is integral.
    for k in (1, 2, 10, 10**3, 10**10, 10**40):
        L = 1+2*k*k
        w, v = (L, 0, 0), (0, 1, 0)
        x, z = (L-1, 0, 2*k), (0, 0, 0)
        assert norm(add(w, v)) == norm(sub(w, v)) == L*L+1
        assert norm(add(x, v)) == norm(sub(x, v)) == norm(w) == L*L
        assert dot(x, w) == norm(w)-L
        cross(w, v, {x}, {z})
        cross(v, w, {z}, {x})
    print("imbalanced consecutive-shell cases, both orientations", 12)
    print("Exact stress checks passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    check(48)
    extremes()
