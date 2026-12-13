"""Exact finite checks for the low-rank 32-2467 interaction criterion."""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, permutations, product
from math import isqrt


def sphere(m):
    S = set()
    for i in range(isqrt(m//3)+1):
        for j in range(i, isqrt((m-i*i)//2)+1):
            rem = m-i*i-j*j
            k = isqrt(rem)
            if k*k == rem:
                for p in permutations((i, j, k)):
                    for s in product((-1, 1), repeat=3):
                        S.add(tuple(x*y for x, y in zip(p, s)))
    return S


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def neg(x):
    return tuple(-a for a in x)


def half(x):
    assert all(a % 2 == 0 for a in x)
    return tuple(a//2 for a in x)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def norm(x):
    return dot(x, x)


def line(x):
    return min(x, neg(x))


def orbit(x):
    return tuple(sorted(map(abs, x)))


def signed(S):
    return set(S) | {neg(x) for x in S}


def labels(S):
    R = defaultdict(set)
    for x, y in combinations_with_replacement(sorted(S), 2):
        if x != neg(y):
            R[add(x, y)].add((x, y))
    return R


P, B = sphere(32), sphere(2467)
L = sorted({line(x) for x in P})
assert (len(P), len(L), len(B)) == (12, 6, 168)
assert {orbit(x) for x in P} == {(0, 4, 4)}
census = Counter()
boxes = []
for m in range(1, 7):
    for C in combinations(L, m):
        R = labels(signed(C))
        double = [A for A in R.values() if len(A) > 1]
        used = {line(x) for A in double for p in A for x in p}
        census[m, len(double)] += 1
        for A in double:
            assert len(A) == 2
            lines = {line(x) for p in A for x in p}
            assert len(lines) == 4
            assert sorted(Counter(x.index(0) for x in lines).values()) == [2, 2]
        if m == 4 and double:
            boxes.append(signed(C))
        if m == 5:
            counts = Counter(x.index(0) for x in C)
            unused = {x for x in C if counts[x.index(0)] == 1}
            assert len(unused) == 1 and set(C)-used == unused
assert census == {(1, 0): 6, (2, 0): 15, (3, 0): 20,
                  (4, 0): 12, (4, 6): 3, (5, 6): 6, (6, 18): 1}
print("signed line census", sorted(census.items()))

D = {sub(x, y) for x in P for y in P if x != y}
G = {}
for q in B:
    U = {r for r in B if sub(q, r) in D}
    assert len(U) <= 1
    if U:
        G[q], = U
assert len(G) == 48 and all(G[G[q]] == q for q in G)
targets = set()
for p in permutations(range(3)):
    for s in product((-1, 1), repeat=3):
        transform = lambda x: tuple(t*x[i] for t, i in zip(s, p))
        w, v = transform((35, 35, 3)), transform((2, -2, 0))
        targets.add(frozenset([add(w, v), sub(w, v)]))
assert len(targets) == 24
assert {frozenset([q, r]) for q, r in G.items()} == targets
print("isolates", len(B)-len(G), "edges", len(targets))

R = labels(P)
triangles = 0
for q, r in G.items():
    v = half(sub(q, r))
    M = {half(add(x, y)) for x in P for y in P if sub(x, y) == sub(q, r)}
    assert M == {x for x in sphere(24) if not dot(x, v)}
    assert len(M) == 4
    if v == (2, -2, 0):
        assert M == {(i, i, j) for i in (-2, 2) for j in (-4, 4)}
    for l in M:
        x, y = add(l, v), sub(l, v)
        assert dot(x, y) == 16
        A = tuple(2*u if abs(u) == 2 else 0 for u in l)
        assert A in P and not dot(A, v)
        for b, c in combinations((x, y, A), 2):
            assert orbit(add(b, c)) == (4, 4, 8)
            assert R[add(b, c)] == {tuple(sorted((b, c)))}
        triangles += 1
print("oriented triangle tests", triangles)

def signs(a):
    b = [(1-x)//2 for x in a]
    return (-1)**sum(y*z for y, z in combinations(b, 2))


def vertex(axis, eps):
    return tuple(sum(u*p[i] for u, p in zip(eps, axis)) for i in range(3))


assert len(boxes) == 3
signs3 = list(product((-1, 1), repeat=3))
trials = 0
for k in range(3):
    axes = [t[k:] + t[:k] for t in ((0, 0, 4), (2, 2, 0), (2, -2, 0))]
    K = {vertex(axes, s) for s in signs3}
    assert K in boxes
    assert {line(half(sub(x, y))) for x, y in combinations(K, 2)
            if norm(sub(x, y)) == 32} == {line(t) for t in axes[1:]}
    C = labels(K)
    for a, b in combinations(signs3, 2):
        x, y = vertex(axes, a), vertex(axes, b)
        changes = [i for i in range(3) if a[i] != b[i]]
        if len(changes) == 1:
            i, = changes
            assert len(C[sub(x, y)]) == 2
            j, m = [q for q in range(3) if q != i]
            assert signs(a)*signs(b) == a[j]*a[m]
        else:
            assert len(C[sub(x, y)]) == 1
        trials += 1
print("boxes", len(boxes), "Gram positions", trials)

converse = 0
for p, r in product(P, repeat=2):
    if dot(p, r) == 16:
        u, v = half(add(p, r)), half(sub(p, r))
        assert norm(u) == 24 and norm(v) == 8 and not dot(u, v)
        assert orbit(v) == (0, 2, 2)
        assert any(add(w, v) in B and sub(w, v) in B
                   for w in sphere(2459) if dot(w, v) == 0)
        converse += 1
print("oriented oblique witnesses", converse)
print("All integer checks passed.")
