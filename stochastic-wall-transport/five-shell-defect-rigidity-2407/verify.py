"""Exact integer replay of the five-space projection and defect tests."""
from math import isqrt
from itertools import combinations, product
from collections import Counter
from functools import lru_cache


def norm(q):
    return sum(a*a for a in q)


def dot(q, r):
    return sum(a*b for a, b in zip(q, r))


def add(q, r):
    return tuple(a+b for a, b in zip(q, r))


def neg(q):
    return tuple(-a for a in q)


def sub(q, r):
    return tuple(a-b for a, b in zip(q, r))


def shape(q):
    return tuple(sorted(abs(a) for a in q))


def signed(X):
    return X | {neg(a) for a in X}


def shift(X, d):
    return {add(a, d) for a in X}


@lru_cache(None)
def shell(n):
    R = isqrt(n)
    A = set()
    for x, y in product(range(-R, R+1), repeat=2):
        t = n-x*x-y*y
        if t >= 0 and isqrt(t)**2 == t:
            A |= {(x, y, isqrt(t)), (x, y, -isqrt(t))}
    return A


def transverse(m, d):
    return {q for q in shell(m-norm(d)) if dot(q, d) == 0}


uB, vB = (2, 2, 4), (2, -2, 0)
uQ, vQ = (4, 0, 0), (0, 0, 4)
defects = {2467: (2434, 2026, 1), 2466: (2433, 2025)}


def edges(m):
    P, Y = shell(32), shell(m)
    delta = {sub(a, b) for a, b in combinations(P, 2)}
    delta = signed(delta)
    used = set()
    types = Counter()
    for a, b in combinations(Y, 2):
        d = sub(a, b)
        if d not in delta:
            continue
        assert a not in used and b not in used
        used |= {a, b}
        assert all(z % 2 == 0 for z in d)
        s = tuple(z//2 for z in d)
        n = add(a, b)
        assert {x for x in Y if sub(n, x) in Y} == {a, b}
        assert norm(n) > 4*max(defects[m])
        types[shape(s)] += 1
    want = {(0, 2, 2): 24} if m == 2467 else {(0, 0, 4): 36, (0, 4, 4): 24}
    assert dict(types) == want
    print("matching", m, "isolates", len(Y-used), "edges", sorted(types.items()))


def lists(m, u, v):
    p, r = add(u, v), sub(u, v)
    R = [shift(shell(m), neg(d)) for d in (p, r, neg(p), neg(r))]
    X, T = transverse(m, v), transverse(m, u)
    G, H = transverse(m, p), transverse(m, r)
    want = {(0, 1): shift(X, neg(u)), (2, 3): shift(X, u),
            (0, 3): shift(T, neg(v)), (1, 2): shift(T, v), (0, 2): G, (1, 3): H}
    for i, j in combinations(range(4), 2):
        assert R[i] & R[j] == want[i, j]
    assert all(not (a & b & c) for a, b, c in combinations(R, 3))
    if v == vB:
        assert not T
    blocks = [shift(A, z) for A, d in ((X, v), (T, u), (G, p), (H, r))
              for z in (d, neg(d))]
    assert all(not (a & b) for a, b in combinations(blocks, 2))
    if v == vQ and m == 2466:
        # Every potential diameter mode is a matching vertex of that type.
        for D, s in ((G, p), (H, r)):
            for c in D:
                assert add(c, s) in shell(m) and sub(c, s) in shell(m)
                assert norm(s) == 32
    print("lists", norm(v), m, "X T G H", *map(len, (X, T, G, H)))
    return X, T, G, H


def cross_test():
    u, v = uQ, vQ
    X, T, _, _ = lists(2466, u, v)
    assert len(X) == len(T) == 12
    labels = [(add(sub(sub(u, v), x), t), sub(sub(add(u, v), x), t))
              for x, t in product(X, T)]
    counts = Counter(s for a, b in labels for s in (a, neg(a), b, neg(b)))
    forbidden = {sub(a, b) for Z in (X, T) for a, b in product(Z, repeat=2)}
    for n in defects[2466]:
        forbidden.update(add(a, b) for a, b in product(shell(n), repeat=2))
    def free(q):
        return q not in forbidden and counts[q] == 1
    hist = Counter(int(free(a))+int(free(b)) for a, b in labels)
    assert 0 not in hist
    print("2466 ordered X,T pairs", len(labels), "signed multiplicities",
          sorted(Counter(counts.values()).items()), "free labels per pair", sorted(hist.items()))


def doubled(m, s):
    X = transverse(m, s)
    halves = {tuple(z//2 for z in d) for a, b in product(X, repeat=2)
              for d in [sub(a, b)] if all(q % 2 == 0 for q in d)}
    keys = {norm(q) for q in halves}
    assert keys.isdisjoint(defects[m])
    print("squared integral half-differences", m, shape(s), sorted(keys))


def third():
    W, T, G, H = lists(2467, uB, vB)
    assert W == {(35*i, 35*i, 3*j) for i, j in product((1, -1), repeat=2)}
    assert not T and not G and not H
    for m in (33, 441, 2466):
        X, _, G, H = lists(m, uB, vB)
        for w in W:
            positive = [sub(x, w) for x in X]
            positive += [add(sub(uB, w), c) for Z in (G, H) for c in Z]
            assert len(signed(set(positive))) == 2*len(positive)
        print("third shell", m, "carriers", len(W), "distinct signed labels", 2*len(positive))
    assert not any(lists(2467, uQ, vQ))
    for m in (33, 441):
        L = transverse(m, vQ)
        C = {sub(t, uQ) for t in L if sub(uQ, sub(t, uQ)) in L}
        assert C == (signed({(0, 1, 0)}) if m == 33 else set())
        print("exception test", m, sorted(C))


def rows():
    shells = {32, 33, 441, 2466, 2467}
    table = [
        ((33, 441), 2467, (2434, 2026), 2466, (2433, 2025)),
        ((33, 2466), 2467, (2434, 1), 441, (408,)),
        ((441, 2466), 2467, (2026, 1), 33, ()),
        ((33, 2467), 2466, (2433,), 441, (408,)),
        ((441, 2467), 2466, (2025,), 33, ()),
    ]
    for pair, n, Y, m, Z in table:
        assert {32, n, m, *pair} == shells
        assert Y == tuple(n-s for s in pair if n > s)
        assert Z == tuple(m-s for s in pair if m > s)
        assert set(Y) <= set(defects[n])
        assert (n, m) != (2466, 33) or not Z
        assert len({m, *Z}) == 1+len(Z)
        print("row", pair, n, Y, m, Z)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    for m in (2466, 2467):
        edges(m)
    cross_test()
    doubled(2466, uQ)
    doubled(2466, vQ)
    doubled(2467, vB)
    third()
    rows()
    print("All finite checks passed.")
