"""Exact signed-sphere checks for the six-coordinate carrier theorem."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import isqrt


@lru_cache(None)
def S(t):
    if t < 0:
        return frozenset()
    out = set()
    a = isqrt(t)
    for i in range(-a, a + 1):
        b = isqrt(t - i * i)
        for j in range(-b, b + 1):
            n = t - i * i - j * j
            k = isqrt(n)
            if k * k == n:
                out.update([(i, j, k), (i, j, -k)])
    return frozenset(out)


def plus(x, y):
    return tuple(a + b for a, b in zip(x, y))


def minus(x, y):
    return tuple(a - b for a, b in zip(x, y))


def neg(x):
    return tuple(-a for a in x)


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def norm(x):
    return dot(x, x)


def orbit(x):
    return tuple(sorted(map(abs, x)))


def tr(t, x):
    return {p for p in S(t) if dot(x, p) == 0}


def twice(x):
    return plus(x, x)


def midpoint(x, t):
    return {p for p in S(t) if minus(twice(x), p) in S(t)}


def graph(t):
    diffs = {minus(a, b) for a in S(t) for b in S(t) if a != b}
    return {q: {r for r in high if minus(q, r) in diffs} for q in high}


T = 2467
high = S(T)
sizes = [len(S(n)) for n in (32, 33, 441, 2466, T)]
assert sizes == [12, 48, 270, 720, 168]
print("shell sizes", sizes)

# No quotient of the interaction graph by signs.
G, H = graph(32), graph(33)
edges = sorted((q, r) for q, neighbors in G.items() for r in neighbors)
assert len(edges) == 48
for q in high:
    assert len(G[q]) == int(orbit(q) == (3, 33, 37))
    if G[q]:
        assert G[q] == H[q]
        r, = G[q]
        assert H[r] == {q}
        assert all((a - b) % 2 == 0 for a, b in zip(q, r))
        h = tuple(a // 2 for a in minus(q, r))
        w = tuple(a // 2 for a in plus(q, r))
        assert orbit(h) == (0, 2, 2) and orbit(w) == (3, 35, 35)
        assert dot(h, w) == 0 and norm(h) == 8 and norm(w) == 2459
        assert midpoint(w, T) == {q, r} and norm(w) > 2026
assert ((37, 33, 3), (33, 37, 3)) in edges
print("32-graph oriented edges", len(edges), "also isolated edges for 33")

# Every oriented half-difference, without fixing a representative.
directions = sorted({tuple(a // 2 for a in minus(q, r)) for q, r in edges})
assert len(directions) == 12
counts = Counter()
for v in directions:
    L, M = tr(24, v), tr(25, v)
    assert len(L) == 4 and len(M) == 2
    assert all(orbit(l) == (2, 2, 4) for l in L)
    assert all(orbit(k) == (0, 0, 5) for k in M)
    assert all(tr(8, l) == {v, neg(v)} for l in L)
    assert all(not midpoint(d, T) for d in L | M)
    targets = {minus(l, k) for l in L for k in M}
    assert len(targets) == 8
    for d in targets:
        actual = {(z, minus(z, d)) for z in S(32) if minus(z, d) in S(33)}
        want = {(plus(l, u), plus(k, u)) for l in L for k in M
                if minus(l, k) == d for u in (v, neg(v))}
        assert actual == want and len(actual) == 2
        counts["difference representations"] += len(actual)
    for w in tr(2459, v):
        assert orbit(w) == (3, 35, 35)
        assert plus(w, v) in high and minus(w, v) in high
        counts["oriented (v,w)"] += 1
        for m in (441, 2466):
            rotated = {plus(q, u) for q in S(m) for u in (v, neg(v))}
            assert all(plus(q, twice(w)) not in rotated for q in rotated)
            counts["fourth-support tests"] += 1
assert counts == {"difference representations": 192, "oriented (v,w)": 48,
                  "fourth-support tests": 96}
print("all oriented v", len(directions), sorted(counts.items()))

v = (2, -2, 0)
L, M = tr(24, v), tr(25, v)
assert L == {(i, i, j) for i in (-2, 2) for j in (-4, 4)}
assert M == {(0, 0, i) for i in (-5, 5)}
print("normalized transverse sets", sorted(L), sorted(M))
for t in (32, 33):
    assert all(not midpoint(p, T) for p in S(t))
    print("midpoints on", t, "of 2467 chords", 0)

for d in (1, 2026):
    N = d * (2459 - d)
    assert N % 2 == 0 and isqrt(N // 2) ** 2 != N // 2
    print("forbidden half cross square", d, N // 2)
assert 7 not in {sum(x) % 8 for x in product({0, 1, 4}, repeat=3)}
assert not S(7)
print("squared length 7 impossible modulo 8")
print("All exact integer tests passed.")
