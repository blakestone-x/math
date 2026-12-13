"""Exact incidence, support-cancellation and signed-shift checks."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import isqrt


@lru_cache(None)
def S(n):
    out = set()
    for i in range(isqrt(n // 3) + 1):
        for j in range(i, isqrt((n - i * i) // 2) + 1):
            rem = n - i * i - j * j
            k = isqrt(rem)
            if k * k == rem:
                for a in permutations((i, j, k)):
                    for signs in product((-1, 1), repeat=3):
                        out.add(tuple(x * y for x, y in zip(a, signs)))
    return frozenset(out)


def add(a, b):
    return tuple(i + j for i, j in zip(a, b))


def sub(a, b):
    return tuple(i - j for i, j in zip(a, b))


def neg(a):
    return tuple(-i for i in a)


def dbl(a):
    return add(a, a)


def dot(a, b):
    return sum(i * j for i, j in zip(a, b))


def N(a):
    return dot(a, a)


def tr(n, a):
    return {b for b in S(n) if dot(a, b) == 0}


def sums(A):
    return {add(x, y) for x in A for y in A}


def signed(A):
    return A | {neg(a) for a in A}


def midpoint(a, n):
    return {z for z in S(n) if sub(dbl(a), z) in S(n)}


# Signed high graphs. Each nonzero difference of the full low shell is used.
P, Q, B = map(S, (32, 2466, 2467))
sizes = [len(S(n)) for n in (32, 33, 2433, 2466, 2467)]
assert sizes == [12, 48, 240, 720, 168]
print("shell sizes", sizes)
assert all(not tr(2434, d) for d in S(33))
low_differences = sums(P) - {(0, 0, 0)}


def graph(n):
    high = S(n)
    edges = {}
    for q in high:
        others = {add(q, x) for x in low_differences if add(q, x) in high}
        assert len(others) <= 1
        if others:
            r, = others
            assert {a for a in high if sub(add(q, r), a) in high} == {q, r}
            assert N(add(q, r)) > 4 * 2433
            edges[q] = r
    assert all(edges[r] == q for q, r in edges.items())
    census = Counter(N(sub(q, r)) for q, r in edges.items())
    assert census == ({64: 72, 128: 48} if n == 2466 else {32: 48})
    print("graph", n, "isolates", len(high) - len(edges),
          "oriented edge squares", sorted(census.items()))
    return edges


BG, QG = graph(2467), graph(2466)
for q, r in BG.items():
    i, j, k = sorted(range(3), key=lambda t: abs(q[t]))
    assert (abs(q[i]), abs(q[j]), abs(q[k])) == (3, 33, 37)
    assert q[i] == r[i] and 37 * q[j] == 33 * r[j] and 33 * q[k] == 37 * r[k]
v, w = (2, -2, 0), (35, 35, 3)
assert BG[add(w, v)] == sub(w, v)
L = tr(24, v)
assert L == {(i, i, j) for i in (-2, 2) for j in (-4, 4)}
slices = defaultdict(set)
for q in P:
    assert dot(q, v) % 8 == 0
    slices[dot(q, v) // 8].add(q)
assert slices == {-2: {neg(dbl(v))}, -1: {sub(l, v) for l in L},
                  0: {(4, 4, 0), (-4, -4, 0)}, 1: {add(l, v) for l in L},
                  2: {dbl(v)}}
print("normalized shell-32 heights", sorted((t, len(s)) for t, s in slices.items()))

# Rank 6: exact joint support after the diameter edges are excluded.
BB = set(BG)
QQ = {q for q, r in QG.items() if N(sub(q, r)) == 64}
mixed = defaultdict(list)
for x, y in product(BB, QQ):
    mixed[add(x, y)].append((x, y))
census = Counter(map(len, mixed.values()))
assert census == {1: 3360, 2: 48}
for x in BB:
    i, j, k = sorted(range(3), key=lambda t: abs(x[t]))
    H = tuple(0 if t == i else (35 if x[t] > 0 else -35) for t in range(3))
    d = tuple(4 if t == i else 0 for t in range(3))
    # For each individual high-B vertex the two colliding Q vertices are
    # -H plus either sign of the remaining coordinate of magnitude four.
    collision = {q for q in QQ if len(mixed[add(x, q)]) == 2}
    assert collision == {sub(d, H), sub(neg(d), H)}
    for q in collision:
        assert QG[q] == sub(neg(dbl(H)), q)
        assert set(mixed[add(x, q)]) == {(x, q), (sub(x, dbl(H)), add(q, dbl(H)))}
print("rank 6 mixed multiplicities", sorted(census.items()))

# Rank 4: supports in the two P planes and possible defects.
p, r, u = (4, 0, 4), (0, 4, 4), (2, 2, 4)
assert add(u, v) == p and sub(u, v) == r
for t, want in ((2467, {(1, 3), (0, 2)}), (2466, {(0, 1), (2, 3)})):
    centers = [p, neg(p), r, neg(r)]
    blocks = [{sub(q, a) for q in S(t)} for a in centers]
    assert {(i, j) for i, j in combinations(range(4), 2)
            if blocks[i] & blocks[j]} == want
    if t == 2467:
        assert blocks[0] & blocks[2] == {sub(q, u) for q in tr(2459, v)}
    else:
        assert blocks[0] & blocks[1] == tr(2434, p)
        assert blocks[2] & blocks[3] == tr(2434, r)
G, H, C = tr(2434, p), tr(2434, r), S(2433)
assert len(G) == len(H) == 4 and G.isdisjoint(H)
assert all(tr(32, g) == {p, neg(p)} for g in G)
assert all(tr(32, h) == {r, neg(r)} for h in H)
assert {N(x) for x in sums(G)} == {0, 4 * 256, 4 * 2178, 4 * 2434}
assert {N(x) for x in sums(H)} == {0, 4 * 256, 4 * 2178, 4 * 2434}
assert {dbl(g) for g in G}.isdisjoint(sums(H) | sums(C))
assert {dbl(h) for h in H}.isdisjoint(sums(G) | sums(C))
allowed = sums(G) | sums(H) | sums(C)
assert len(allowed) == 25229
print("rank 4 allowed norm-difference overestimate", len(allowed))


def endpoints(b, x):
    return {add(b, x), sub(b, x)}


@lru_cache(None)
def alternatives(delta):
    return [(z, sub(z, delta)) for z in Q if sub(z, delta) in Q]


difference_counts = Counter(sub(x, y) for x, y in product(Q, repeat=2))


@lru_cache(None)
def candidates(a):
    # A mandatory a and any other occupied z cannot have a forbidden
    # difference represented only by (z,a),(-a,-z).
    return {z for z in Q if z != neg(a) and
            (sub(z, a) in allowed or difference_counts[sub(z, a)] > 2)}


def rejection(A):
    assert A <= Q
    possible = set.intersection(*(candidates(a) for a in A))
    if not A <= possible:
        return 1
    for x, y in product(A, repeat=2):
        delta = sub(x, y)
        if delta not in allowed and not any(
                z != x and z in possible and t in possible
                for z, t in alternatives(delta)):
            return 2
    raise AssertionError(("unresolved anchors", A))


gh = Counter(rejection(endpoints(p, g) | endpoints(b, h))
             for g in G for h in H for b in (r, neg(r)))
gc = Counter(rejection(endpoints(p, g) | endpoints(b, c))
             for g in G for c in C for b in tr(33, c))
assert gh == {1: 32} and gc == {1: 752, 2: 16}
print("forced anchors G,H rejected at pass", sorted(gh.items()))
print("forced anchors G,c rejected at pass", sorted(gc.items()))

# The last real orthogonality identity splits by signed supports.
X = {sub(u, w) for w in tr(2459, v)}
Y = {sub(p, q) for q in B}
assert X <= Y and Y.isdisjoint({neg(a) for a in Y})
full = signed(Y)
assert all(add(q, dbl(g)) not in full for q in full for g in G)
print("signed last identity", len(X), len(Y), len(full), "no shift by 2g")
print("All exact checks passed.")
