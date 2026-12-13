"""Exact finite checks for the 33/2467 common-carrier classification."""
from itertools import combinations, permutations, product
from collections import Counter
from math import isqrt
from functools import lru_cache


def norm(x):
    return sum(a*a for a in x)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def shape(x):
    return tuple(sorted(abs(a) for a in x))


def half(x):
    assert all(a % 2 == 0 for a in x)
    return tuple(a//2 for a in x)


@lru_cache(None)
def shell(m):
    if m < 0:
        return set()
    R = isqrt(m)
    A = set()
    for i, j in product(range(-R, R+1), repeat=2):
        k = m-i*i-j*j
        if k >= 0 and isqrt(k)**2 == k:
            A |= {(i, j, isqrt(k)), (i, j, -isqrt(k))}
    return A


def trans(m, s):
    return {q for q in shell(m-norm(s)) if dot(q, s) == 0}


def orbit(vertices):
    return {frozenset(tuple(eps[i]*x[perm[i]] for i in range(3)) for x in vertices)
            for perm in permutations(range(3)) for eps in product((-1, 1), repeat=3)}


D, B = shell(33), shell(2467)
offsets = {(1, 0, 0), (2, -2, 0), (4, 1, 0)}


def graph():
    delta = {sub(a, b) for a, b in product(D, repeat=2) if a != b}
    graph = {x: {y for y in B if sub(y, x) in delta} for x in B}
    components = set()
    for x in B:
        U = {x}
        while True:
            V = U | set().union(*(graph[y] for y in U))
            if V == U:
                break
            U = V
        components.add(frozenset(U))
    iso = orbit([(17, 33, 33)])
    pair = orbit([(37, 33, 3), (33, 37, 3)])
    path = orbit([(-9, 19, 45), (-1, 21, 45), (1, 21, 45), (9, 19, 45)])
    assert components == iso | pair | path
    assert len(iso) == len(pair) == len(path) == 24
    print("D,B spheres", len(D), len(B), "isolate,edge,path components", len(iso), len(pair), len(path))
    types = Counter()
    for C in pair | path:
        assert sorted(len(graph[x]) for x in C) == ([1, 1] if len(C) == 2 else [1, 1, 2, 2])
        # Full high-shell norm sums for every distinct pair within the component.
        for x, y in combinations(C, 2):
            n = add(x, y)
            assert norm(n) > 4*2026
            assert {a for a in B if sub(n, a) in B} == {x, y}
            if y in graph[x]:
                assert shape(half(sub(x, y))) in set(map(shape, offsets))
        # For fixed signed low q count ALL repeated mixed entries in C.
        keys = Counter(add(x, q) for x in C for q in D)
        assert max(keys.values()) == 2
        repeats = [sum(keys[add(x, q)] > 1 for x in C) for q in D]
        assert max(repeats) == 1
        types[len(C), sum(repeats)] += 1
    print("component size, low frequencies with one collision, count", sorted(types.items()))


def carriers():
    assert {33-norm(s) for s in offsets}.isdisjoint(map(norm, offsets))
    for s in sorted(offsets):
        L, M = trans(33, s), trans(2467, s)
        assert all(norm(sub(a, b)) != 4 for a, b in product(L, repeat=2))
        if norm(s) == 1:
            assert not trans(441, s) and not any(dot(q, s) == 0 for q in D)
        else:
            assert all(2*abs(dot(t, s)) < norm(s) for t in shell(1))
        labels = {norm(half(sub(a, b))) for a, b in product(M, repeat=2)}
        assert labels.isdisjoint({1, 2026})
        tests = 0
        for l, w, m in product(L, M, (441, 2466)):
            T = trans(m, w)
            if m == 2466 and norm(s) == 1:
                assert T == {(0, 0, 0)}
                z = sub(w, l)
                A = [add(z, s), sub(z, s)]
                assert len(set(A+ [sub((0, 0, 0), q) for q in A])) == 4
                assert all(dot(a, s) != 0 for a in A)
            else:
                assert not T
            tests += 1
        print("offset", s, "D,B centers", len(L), len(M), "B half-squares", sorted(labels),
              "third-field tests", tests)


def application():
    for p in shell(32):
        assert len(trans(33, p)) == 2
        assert not trans(2467, p)
    print("shell-32 singleton shifts", len(shell(32)), "carriers checked")
    for n, m, defects in ((441, 2466, [2434, 2025]), (2466, 441, [409])):
        assert 2467-n in (1, 2026) and n > 33
        assert [m-a for a in (32, n) if a < m] == defects
        assert len({m, m-33, *defects}) == 2+len(defects)
        print("removed", n, "remaining", m, "unit-branch scalar shells", [m, m-33, *defects])


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    graph()
    carriers()
    application()
    print("All finite checks passed.")
