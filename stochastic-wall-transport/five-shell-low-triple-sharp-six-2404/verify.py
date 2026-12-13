"""Integer checks for the three-shell obstruction. Run with assertions enabled."""
from itertools import combinations, product
from math import isqrt
from collections import Counter


def norm(x):
    return sum(a*a for a in x)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def plus(x, y):
    return tuple(a+b for a, b in zip(x, y))


def minus(x, y):
    return tuple(a-b for a, b in zip(x, y))


def neg(x):
    return tuple(-a for a in x)


def scale(a, x):
    return tuple(a*b for b in x)


def shape(x):
    return tuple(sorted(abs(a) for a in x))


def sphere(n):
    R = isqrt(n)
    out = set()
    for i, j in product(range(-R, R+1), repeat=2):
        t = n - i*i - j*j
        if t >= 0 and isqrt(t)**2 == t:
            out |= {(i, j, isqrt(t)), (i, j, -isqrt(t))}
    return out


def diff(X):
    return {minus(x, y) for x, y in product(X, repeat=2) if x != y}


def shift(X, u):
    return {plus(x, u) for x in X}


def centered(s):
    return {t for t in sphere(441-norm(s)) if dot(t, s) == 0}


def check():
    P, D, A = [sphere(m) for m in (32, 33, 441)]
    dp, dd = diff(P), diff(D)
    print("spheres", len(P), len(D), len(A))
    assert (len(P), len(D), len(A)) == (12, 48, 270)
    G = {a: {b for b in A if minus(a, b) in dp} for a in A}
    R = {(0, 0, 21), (6, 9, 18), (7, 14, 14)}
    C = {a for a in A if shape(a) == (4, 8, 19)}
    counts = Counter()
    for a, nbr in G.items():
        t = shape(a)
        counts[t, len(nbr)] += 1
        if t in R:
            assert not nbr
        elif a in C:
            assert len(nbr) == 2
        else:
            assert t in {(4, 5, 20), (4, 13, 16), (8, 11, 16)}
            assert len(nbr) == 1
            b, = nbr
            assert G[b] == {a} and shape(b) == t
            assert shape(minus(a, b)) == ((0, 8, 8) if t == (8, 11, 16) else (0, 0, 8))
            assert {x for x in A if minus(plus(a, b), x) in A} == {a, b}
    print("absolute type, degree, vertices")
    for (t, deg), n in sorted(counts.items()):
        print(t, deg, n)
    assert len(C) == 48

    # Check all six faces and all relevant layers in their original axes.
    order = ((8, 4), (4, 8), (-4, 8), (-8, 4), (-8, -4), (-4, -8), (4, -8), (8, -4))
    face_count = 0
    layers = Counter()
    for axis, side in product(range(3), (1, -1)):
        def lift(t):
            return t[:axis]+(side*19,)+t[axis:]
        face = list(map(lift, order))
        assert set(face) == {a for a in C if a[axis] == side*19}
        face_count += 1
        edges = set()
        for i, a in enumerate(face):
            adj = {face[(i-1) % 8], face[(i+1) % 8]}
            assert G[a] == adj == {b for b in C if minus(a, b) in dd}
            edges.add(frozenset({a, face[(i+1) % 8]}))
        for i, j in combinations(range(4), 2):
            sub = {face[i], face[i+4], face[j], face[j+4]}
            assert set(len(G[a] & sub) for a in sub) in ({0}, {1})
        heights = {x[axis] for x in D}
        assert heights == {1, -1, 2, -2, 4, -4, 5, -5}
        for h in heights:
            delta = diff({x for x in D if x[axis] == h})
            restricted = {frozenset((a, b)) for a, b in combinations(face, 2)
                          if minus(a, b) in delta}
            wanted = {1: 64, 2: 0, 4: 64, 5: 32}[abs(h)]
            assert restricted == {edge for edge in edges
                                  if norm(minus(*edge)) == wanted}
            assert len(restricted) == (4 if wanted else 0)
            layers[abs(h), wanted, len(restricted)] += 1
    print("cycles", face_count, "two-opposite-pair selections", 6*face_count)
    print("absolute height, squared edge length (0 for none), edges, face-layers")
    for t, n in sorted(layers.items()):
        print(*t, n)

    u, v = (4, 0, 0), (0, 0, 4)
    p, r = plus(u, v), minus(u, v)
    L = [shift(A, neg(d)) for d in (p, r, neg(p), neg(r))]
    U, V = centered(u), centered(v)
    M, N = centered(p), centered(r)
    want = {(0, 1): shift(V, neg(u)), (2, 3): shift(V, u),
            (0, 3): shift(U, neg(v)), (1, 2): shift(U, v),
            (0, 2): M, (1, 3): N}
    for i, j in combinations(range(4), 2):
        assert L[i] & L[j] == want[i, j]
    assert all(not (a & b & c) for a, b, c in combinations(L, 3))
    assert {shape(x) for x in U | V} == {(0, 5, 20), (0, 8, 19), (0, 13, 16)}
    pieces = [shift(Z, scale(t, s)) for Z, s in ((U, u), (V, v), (M, p), (N, r))
              for t in (1, -1)]
    assert all(not (a & b) for a, b in combinations(pieces, 2))
    assert all(shape(x) == (8, 11, 16) for piece in pieces[4:] for x in piece)
    print("four lists, six intersection sizes", [len(want[t]) for t in sorted(want)])
    print("disjoint projected pieces", [len(x) for x in pieces])
    print("All finite checks passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    check()
