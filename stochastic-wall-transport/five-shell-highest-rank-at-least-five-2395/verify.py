"""Exact signed checks for the shell-2467 rank obstruction."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import isqrt


@lru_cache(None)
def S(n):
    out = set()
    if n < 0:
        return frozenset()
    for i in range(isqrt(n//3)+1):
        for j in range(i, isqrt((n-i*i)//2)+1):
            rem = n-i*i-j*j
            k = isqrt(rem)
            if k*k == rem:
                for p in permutations((i, j, k)):
                    for s in product((-1, 1), repeat=3):
                        out.add(tuple(x*y for x, y in zip(p, s)))
    return frozenset(out)


def add(x, y):
    return (x[0]+y[0], x[1]+y[1], x[2]+y[2])


def sub(x, y):
    return (x[0]-y[0], x[1]-y[1], x[2]-y[2])


def neg(x):
    return (-x[0], -x[1], -x[2])


def half(x):
    assert all(i % 2 == 0 for i in x)
    return tuple(i//2 for i in x)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def N(x):
    return dot(x, x)


def both(x):
    return {x, neg(x)}


def orbit(x):
    return tuple(sorted(map(abs, x)))


def plus(A, B):
    return {add(x, y) for x in A for y in B}


@lru_cache(None)
def M(t, u):
    return frozenset(q for q in S(t-N(u)) if dot(q, u) == 0)


P, D, A, Q, B = map(S, (32, 33, 441, 2466, 2467))
assert list(map(len, (P, D, A, Q, B))) == [12, 48, 270, 720, 168]
assert all(all(i % 2 for i in q) for q in B)
zero = (0, 0, 0)
dP, dD = plus(P, P)-{zero}, plus(D, D)-{zero}


def neighbors(x, T, delta):
    return {sub(x, q) for q in delta if sub(x, q) in T}


R = {m: {x for x in S(m) if neighbors(x, S(m), dP)} for m in (33, 441, 2466)}
assert list(map(len, R.values())) == [48, 192, 120]
print("restricted low-pair lists", [len(x) for x in R.values()])
mixed = {}
for m in (33, 441):
    mixed[m] = defaultdict(set)
    for x, q in product(R[m], R[2466]):
        mixed[m][add(x, q)].add((x, q))


def long_check(v, w, m):
    X, L, T = M(2466, v), M(m, v), M(2466, w)
    assert L and T
    keys = []
    for l, t in product(L, T):
        a, b = add(sub(sub(w, v), l), t), sub(sub(add(w, v), l), t)
        keys.extend((a, b, neg(a), neg(b)))
    assert len(keys) == len(set(keys))
    assert not set(keys) & plus(X, L)
    if orbit(v) != (2, 2, 3):
        assert not set(keys) & mixed[m].keys()
    else:
        assert orbit(w) == (0, 35, 35) and m == 441
        assert not M(33, v)
        d = tuple(4 if c == 0 else 0 for c in w)
        assert T == both(d)
        Z = plus(both(w), both(d))
        assert not Z & plus(X, both(v))
        assert {q for q in Q if sub(add(w, w), q) in Q} == plus({w}, both(d))
        for h in keys:
            (x, q), = mixed[m][h]
            assert q in Z
        for q in Z:
            j = w.index(0)
            other = tuple(-x if i == j else x for i, x in enumerate(q))
            assert neighbors(q, Q, dP) == {other}
            assert neighbors(q, R[2466], dD) == {other}
    return len(keys)


pairs = Counter()
trials = 0
for x, y in combinations(sorted(B), 2):
    if x == neg(y):
        continue
    assert dot(x, y) != 0
    if dot(x, y) < 0:
        y = neg(y)
    v, w = half(sub(x, y)), half(add(x, y))
    assert not dot(v, w) and N(w) > N(v) and N(w) > 441
    trials += 1
    if not M(2466, w):
        continue
    assert not M(32, v)
    for m in (33, 441):
        if M(m, v):
            k = long_check(v, w, m)
            pairs[m, orbit(v), orbit(w), k] += 1
assert trials == 13944
assert pairs == {
    (33, (0, 0, 1), (0, 21, 45), 16): 48,
    (441, (0, 6, 9), (10, 15, 45), 16): 96,
    (441, (6, 9, 18), (12, 19, 39), 8): 96,
    (441, (0, 0, 19), (0, 9, 45), 128): 48,
    (441, (2, 2, 3), (0, 35, 35), 32): 48}
total = sum(k[-1]*c for k, c in pairs.items())
assert total == 10752
print("two-pair inputs", trials, "long rows", sum(pairs.values()), "labels", total)
for k, c in sorted(pairs.items()):
    print("row", k, "count", c)


def longest_faces():
    blocks = defaultdict(list)
    for a, b in combinations(sorted(B), 2):
        e = half(add(a, b))
        if N(e) > 441 and e == orbit(e):
            blocks[e].append(half(sub(a, b)))
    for e, offsets in blocks.items():
        for i, j in combinations(offsets, 2):
            f, g = half(add(i, j)), half(sub(i, j))
            assert all(N(x) > 0 for x in (e, f, g))
            assert not any(dot(x, y) for x, y in combinations((e, f, g), 2))
            if N(e) >= max(N(f), N(g)):
                yield e, f, g


def scalar_test(X, m):
    Z = {sub(p, x) for p in S(m) for x in X}
    Z = {z for z in Z if all(N(add(z, x)) <= m for x in X)}
    original = len(Z)
    while True:
        U = set()
        for z in Z:
            if all(add(z, x) in S(m) or
                   any(y != x and sub(add(z, x), y) in Z for y in X) for x in X):
                U.add(z)
        if U == Z:
            break
        Z = U
    assert not Z
    return original


def doubled(e, r, s, z, h):
    assert orbit(e) == (0, 35, 35)
    assert orbit(r) == orbit(s) == (2, 2, 3)
    assert orbit(z) == (6, 8, 18) and N(z) == 424
    assert z in M(441, h)
    assert not M(441, r) & M(441, s)
    assert {q for q in A if sub(add(z, z), q) in A} == plus({z}, both(h))
    q, = [q for q in plus({z}, both(h)) if orbit(q) == (8, 11, 16)]
    y, = neighbors(q, A, dP)
    assert neighbors(y, A, dP) == {q}
    p, t = half(sub(q, y)), half(add(q, y))
    assert N(p) == 32 and N(t) == 409
    assert {x for x in A if sub(add(t, t), x) in A} == {q, y}


def diagonal_test(e, X, m):
    rows = same = 0
    orientations = 0
    for r, s in product(X, repeat=2):
        if s in both(r):
            continue
        orientations += 1
        U = {sub(q, h) for h in (r, s) for q in S(m)}
        for z in U & set(map(neg, U)):
            assert z != zero
            a, = [h for h in (r, s) if add(z, h) in S(m)]
            b, = [h for h in (r, s) if sub(h, z) in S(m)]
            rows += 1
            if a == b:
                assert m == 441
                doubled(e, r, s, z, a)
                same += 1
    assert orientations == 8
    return rows, same


faces = list(longest_faces())
assert len(faces) == 73
print("longest face representatives", len(faces))
for m, expected in ((32, (4, 32, 0)), (33, (10, 208, 0)), (441, (308, 1664, 64))):
    candidates = rows = same = 0
    for e, f, g in faces:
        X = plus(both(f), both(g))
        assert len(X) == 4 and plus(both(e), X) <= B
        candidates += scalar_test(X, m)
        n, t = diagonal_test(e, X, m)
        rows += n
        same += t
    assert (candidates, rows, same) == expected
    print("shell", m, "scalar initial/remaining", candidates, 0,
          "diagonal signed rows/same", rows, same)
assert 7 not in {(a*a+b*b+c*c) % 8 for a, b, c in product(range(8), repeat=3)}
print("All exact integer tests passed.")
