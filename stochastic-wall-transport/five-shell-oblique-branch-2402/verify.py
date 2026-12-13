"""Exact finite checks for the oblique two-line obstruction. Python 3.9+."""
from itertools import combinations, permutations, product
from math import isqrt


def norm(x):
    return sum(a*a for a in x)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def plus(x, y):
    return tuple(a+b for a, b in zip(x, y))


def neg(x):
    return tuple(-a for a in x)


def sub(x, y):
    return plus(x, neg(y))


def signed(X):
    return X | {neg(x) for x in X}


def shift(X, d):
    return {plus(x, d) for x in X}


def sphere(m):
    R = isqrt(m)
    out = set()
    for a, b in product(range(-R, R+1), repeat=2):
        d = m-a*a-b*b
        if d >= 0 and isqrt(d)**2 == d:
            out |= {(a, b, isqrt(d)), (a, b, -isqrt(d))}
    return out


levels = (32, 33, 441, 2466, 2467)
S = {m: sphere(m) for m in levels}
p, r = (4, 0, 4), (0, 4, 4)
u, v = (2, 2, 4), (2, -2, 0)
assert plus(u, v) == p and sub(u, v) == r


def swap(x):
    return x[1], x[0], x[2]


def transverse(d, m):
    if m < norm(d):
        return set()
    return {x for x in sphere(m-norm(d)) if dot(x, d) == 0}


def mixed(m, T, z, b):
    # ALL pairs (alternative low point, alternative second point) in S[m]+T.
    return {(sub(plus(z, b), a), a) for a in T if a != b
            and sub(plus(z, b), a) in S[m]}


def same(m, n):
    # Unordered full-sphere decompositions, including doubles.
    return {tuple(sorted((x, sub(n, x)))) for x in S[m] if sub(n, x) in S[m]}


def pair(x, y):
    return tuple(sorted((x, y)))


def orientations():
    allpairs = {(x, y) for x, y in product(S[32], repeat=2) if dot(x, y) == 16}
    orbit = set()
    for perm in permutations(range(3)):
        for eps in product((1, -1), repeat=3):
            def act(z):
                return tuple(eps[i]*z[perm[i]] for i in range(3))
            orbit.add((act(p), act(r)))
    assert allpairs == orbit
    print("spheres", [len(S[m]) for m in levels], "oriented oblique pairs", len(orbit))


k = (0, 0, 5)
K = signed({plus(k, v), sub(k, v)})
B = S[2467]
W = [(35, 35, eps*3) for eps in (1, -1)]
C = {33: {(0, 1, 0)}, 441: {(12, s*11, -12) for s in (1, -1)},
     2466: {(33, s*16, -33) for s in (1, -1)}, 2467: set()}
X = {33: signed({k}), 441: signed({(6, 6, 19), (6, 6, -19)}),
     2466: set(), 2467: signed(set(W))}
possible = {}


def lists():
    for m in levels[1:]:
        L = [shift(S[m], neg(d)) for d in (p, r, neg(p), neg(r))]
        R, T, Z = transverse(p, m), transverse(r, m), transverse(v, m)
        assert R == signed(C[m]) and T == set(map(swap, R)) and Z == X[m]
        expected = {(0, 1): shift(Z, neg(u)), (2, 3): shift(Z, u),
                    (0, 2): R, (1, 3): T}
        for a, b in combinations(range(4), 2):
            assert L[a] & L[b] == expected.get((a, b), set())
        assert all(not (a & b & c) for a, b, c in combinations(L, 3))
        pieces = [shift(R, p), shift(R, neg(p)), shift(T, r), shift(T, neg(r)),
                  shift(Z, v), shift(Z, neg(v))]
        assert all(not (a & b) for a, b in combinations(pieces, 2))
        possible[m] = set().union(*pieces)
        assert possible[m] <= S[m]
        print("projection", m, "p,r,v", [len(R), len(T), len(Z)],
              "signed sites", len(possible[m]))


def diagonals():
    for m in (33, 441, 2466):
        number = 0
        for side in (p, r):
            for c in transverse(side, m):
                number += 1
                q, t = plus(c, side), sub(c, side)
                pairs = {pair(q, t)}
                if m == 33:
                    f = (side[0], side[1], -4)
                    d, e = plus(c, f), sub(c, f)
                    assert {d, e}.isdisjoint(K | possible[33])
                    pairs.add(pair(d, e))
                assert same(m, plus(c, c)) == pairs
                if m != 33:
                    assert all(not mixed(m, K, z, b) for z in (q, t) for b in K)
        print("signed centers", m, number, "splits", 2 if m == 33 else 1,
              "D tests", 0 if m == 33 else 8*number)


def high(w):
    x, y = plus(w, v), sub(w, v)
    U = signed({x, y})
    assert U <= B and len(U) == 4
    assert same(2467, plus(w, w)) == {pair(x, y)}
    hits = {(z, b) for z in S[33] for b in U if mixed(33, B, z, b)}
    assert {z for z, b in hits} == K and len(hits) == 8
    print("edge", w, "D collisions", len(hits), "D sites", len(K))
    # Iterate both coordinates and both center signs. Normalize each back to p
    # and to a listed representative by swapping axes and simultaneous negation.
    for m in (33, 441, 2466):
        ntests, repeat, repairs = 0, 0, 0
        for side in (p, r):
            for c in transverse(side, m):
                pos = c if side == p else swap(c)
                sign = 1 if pos in C[m] else -1
                def normed(z):
                    z = z if side == p else swap(z)
                    return z if sign == 1 else neg(z)
                a = normed(c)
                assert a in C[m]
                q, t = plus(a, p), sub(a, p)
                for z in (plus(c, side), sub(c, side)):
                    for b in U:
                        ntests += 1
                        pairs = {(normed(f), normed(h)) for f, h in mixed(m, B, z, b)}
                        s, l = normed(z), normed(b)
                        assert s in (q, t) and l in U
                        repeat += bool(pairs)
                        if m == 33:
                            assert not pairs
                        if m == 441:
                            special = w[2] == -3 and s == t and l == (y if a[1] < 0 else neg(x))
                            assert len(pairs) == int(special)
                        if m == 2466:
                            expected = set()
                            if l == neg(x) and s == q:
                                expected.add(((-37, a[1], -29), (37, -33, -w[2])))
                            if l == neg(x) and s == t and w[2] == 3:
                                expected.add(((-41, a[1], -23), (33, -33, -17)))
                            assert pairs == expected
                            for f, h in pairs:
                                repairs += 1
                                assert f not in possible[2466]
                                assert not mixed(2466, B, f, y)
                                assert not mixed(2466, B, f, neg(y))
                                for endpoint in (q, t):
                                    assert same(2466, plus(f, endpoint)) == {pair(f, endpoint)}
                        if (s, l) in {(t, x), (q, y)}:
                            assert not pairs
        print("  mixed", m, "tests", ntests, "repeated", repeat, "repair checks", repairs)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions; do not run with -O.")
    orientations()
    lists()
    diagonals()
    for w in W:
        high(w)
    print("All finite checks passed.")
