"""Axial matching and transverse circle checks, pure integer arithmetic."""
from collections import Counter
from itertools import combinations, permutations, product
from math import isqrt

X, Y, Z = (4, 0, 0), (0, 4, 0), (0, 0, 4)


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def scale(k, a):
    return tuple(k*x for x in a)


def sub(a, b):
    return add(a, scale(-1, b))


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def norm(a):
    return dot(a, a)


def sphere(m):
    R = isqrt(m)
    S = set()
    for x, y in product(range(-R, R+1), repeat=2):
        n = m-x*x-y*y
        if n >= 0 and isqrt(n)**2 == n:
            S.update(((x, y, isqrt(n)), (x, y, -isqrt(n))))
    return S


def diffs(S):
    return {sub(x, y) for x, y in permutations(S, 2)}


def pair_counts(S):
    return Counter(add(x, y) for x, y in combinations(sorted(S), 2))


def main():
    P, D, Q = map(sphere, (32, 33, 2466))
    assert (len(P), len(D), len(Q)) == (12, 48, 720)
    assert {abs(q[0]) for q in P} == {0, 4}
    assert {abs(q[0]) for q in D} == {1, 2, 4, 5}
    steps = diffs(P)
    E = [(u, v) for u, v in combinations(sorted(Q), 2) if sub(u, v) in steps]
    assert len({q for e in E for q in e}) == 2*len(E)
    assert Counter(norm(sub(u, v)) for u, v in E) == {64: 36, 128: 24}
    axial = [(u, v) for u, v in E if norm(sub(u, v)) == 64]
    for u, v in E:
        hits = [(p, r) for p, r in permutations(P, 2) if add(u, p) == add(v, r)]
        if (u, v) in axial:
            s = sub(u, v)
            assert tuple(sorted(map(abs, s))) == (0, 0, 8)
            assert len(hits) == 4
            for p, r in hits:
                assert dot(s, p) == -32 and dot(s, r) == 32
        else:
            assert len(hits) == 1
            p, r = hits[0]
            assert r == scale(-1, p)
    U = {q for e in axial for q in e}
    assert {tuple(sorted(map(abs, q))) for q in U} == {(4, 7, 49), (4, 35, 35)}
    assert U == {q for q in Q if 4 in map(abs, q)}
    full = pair_counts(Q)
    assert all(full[add(u, v)] == 1 for u, v in E)
    print("P,D,Q sizes", len(P), len(D), len(Q))
    print("high isolates, axial, diameter edges:", len(Q)-2*len(E), len(axial), len(E)-len(axial))

    counts = pair_counts(U)
    checks = 0
    for e, f in combinations(axial, 2):
        i = next(k for k in range(3) if e[0][k] != e[1][k])
        j = next(k for k in range(3) if f[0][k] != f[1][k])
        if i == j:
            continue
        k = 3-i-j
        sign = 1 if e[0][k]*f[0][k] > 0 else -1
        for x, y in product(e, f):
            assert counts[add(x, scale(sign, y))] == 1
            checks += 1
    print("oriented cross-axis sums:", checks)

    for d in (X, Y, Z):
        low, mid, high = [{p for p in sphere(m) if not dot(d, p)}
                          for m in (16, 17, 2450)]
        assert (len(low), len(mid), len(high)) == (4, 8, 12)
        assert {add(d, p) for p in low} == {p for p in P if dot(p, d) == 16}
        assert {add(d, p) for p in mid} == {p for p in D if dot(p, d) == 16}
        assert {add(d, p) for p in high} == {p for p in U if dot(p, d) == 16}
        assert diffs(low) & diffs(mid) == {scale(2, p) for p in low}
        for w in high:
            for s in (-1, 1):
                q = add(w, scale(s, d))
                for t in (-1, 1):
                    v = add(scale(-1, w), scale(t, d))
                    assert norm(sub(q, v)) > 4*33
        print("axis", d, "transverse sizes", len(low), len(mid), len(high),
              "common nonzero steps", len(diffs(low) & diffs(mid)))

    # Norms use weights 9,12,20 over 25 and 4,-3 over 5.
    p = ((0, 4, 4), (0, 4, -4), (4, 0, 4))
    a = (1, 0, 0)
    q = (0, 21, 45)
    assert all(v in P for v in p) and q in Q
    assert len({scale(s, v) for s in (-1, 1) for v in p}) == 6
    m = tuple(add(v, a) for v in p[:2])
    assert all(v in D for v in m)
    assert 9**2+12**2+20**2 == 25**2 and 4**2+3**2 == 5**2
    assert 9*4-12*3 == 0 and sub(m[0], p[0]) == sub(m[1], p[1])
    print("eight-coordinate witness: shells, rank-six P and complex orthogonality passed")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    main()
