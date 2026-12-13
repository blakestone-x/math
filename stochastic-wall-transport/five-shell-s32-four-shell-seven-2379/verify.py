"""Exact integer and finite support tests for the six-space theorem."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import isqrt


@lru_cache(None)
def S(n):
    out = set()
    for i in range(-isqrt(n), isqrt(n) + 1):
        t = n - i*i
        for j in range(-isqrt(t), isqrt(t) + 1):
            u = t - j*j
            k = isqrt(u)
            if k*k == u:
                out.add((i, j, k))
                out.add((i, j, -k))
    return frozenset(out)


def add(a, b):
    return (a[0]+b[0], a[1]+b[1], a[2]+b[2])


def sub(a, b):
    return (a[0]-b[0], a[1]-b[1], a[2]-b[2])


def neg(a):
    return (-a[0], -a[1], -a[2])


def key(a):
    return min(a, neg(a))


def half(a):
    assert not any(x % 2 for x in a)
    return tuple(x//2 for x in a)


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def N(a):
    return dot(a, a)


def both(a):
    return {a, neg(a)}


def signed(A):
    return set(A) | set(map(neg, A))


def plus(A, B):
    return {add(a, b) for a in A for b in B}


def sums(A):
    return plus(A, A)


def transverse(m, v):
    return {a for a in S(m) if not dot(a, v)}


def M(m, v):
    return transverse(m - N(v), v)


def maps():
    for perm in permutations(range(3)):
        for eps in product((-1, 1), repeat=3):
            yield lambda a: tuple(s*a[i] for s, i in zip(eps, perm))


zero = (0, 0, 0)
D, A, Q, B = map(S, (33, 441, 2466, 2467))
rows = [((0, 4, 4), (1, 0, 0)),
        ((5, 0, 0), (0, 2, -2)),
        ((0, 0, 4), (4, 1, 0))]
assert list(map(len, (S(32), D, A, Q, B))) == [12, 48, 270, 720, 168]
for p in S(32):
    assert not transverse(2435, p)
    assert len(transverse(1, p)) == 2
    AA = transverse(409, p)
    assert len(AA) == 4
    assert all(sorted(map(abs, x)) == [11, 12, 12] for x in AA)
assert transverse(409, (0, 4, 4)) == {(i, j, -j)
                                      for i in (11, -11) for j in (12, -12)}
print("shell sizes and all 12 singleton rows passed")

# Full 2467 incidence graph.
dif33, dif441, dif2466 = map(sums, (D, A, Q))
adj = {q: {r for r in B if q != r and sub(q, r) in dif33} for q in B}
templates = [
    [(-9, 19, 45), (-1, 21, 45), (1, 21, 45), (9, 19, 45)],
    [(3, 33, 37), (3, 37, 33)],
    [(17, 33, 33)],
]
seen = set()
for path in templates:
    allsets = {frozenset(f(x) for x in path) for f in maps()}
    assert len(allsets) == 24
    for f in maps():
        pts = [f(x) for x in path]
        for i, q in enumerate(pts):
            assert adj[q] == {x for j, x in enumerate(pts) if abs(i-j) == 1}
    for C in allsets:
        assert not (seen & C)
        seen.update(C)
        for q, r in combinations(C, 2):
            assert {x for x in B if sub(add(q, r), x) in B} == {q, r}
        for d in D:
            assert sum(add(sub(r, q), d) in D for q in C for r in adj[q]) <= 1
assert seen == B
vtypes = {f(v) for f in maps() for k, v in rows}
assert {half(sub(q, r)) for q in B for r in adj[q]} == vtypes
for k, v in rows:
    if N(v) == 1:
        low = {(0, i, j) for i in (-4, 4) for j in (-4, 4)}
        high = {(0, i, j) for i, j in product((-45, -21, 21, 45), repeat=2)
                if abs(i) != abs(j)}
    elif N(v) == 8:
        low = both(k)
        high = {(i, j, j) for i in (-3, 3) for j in (-35, 35)}
    else:
        low = both(k)
        high = plus(both((5, -20, 0)), both((0, 0, 45)))
    assert M(33, v) == low and M(2467, v) == high
print("components 24 paths, 24 edges, 24 isolates; all ordered-edge tests passed")

# Two-pair and box support checks for B of rank four.
for x in B:
    for y in adj[x]:
        v = half(sub(x, y))
        T = signed({x, y})
        assert not (sums(T) - {zero}) & (dif2466 if N(v) == 8 else dif441)
faces = defaultdict(list)
for x, y in combinations(B, 2):
    if x != neg(y):
        faces[add(x, y)].append((x, y))
box_count = Counter()
for n, pairs in faces.items():
    for (a, b), (c, d) in combinations(pairs, 2):
        K = signed({a, b, c, d})
        assert len(K) == 8
        axes = [half(n), half(sub(a, c)), half(sub(a, d))]
        assert all(dot(x, y) == 0 for x, y in combinations(axes, 2))
        edges = {frozenset((x, y)) for x, y in combinations(K, 2)
                 if sub(x, y) in dif33}
        if edges:
            assert len(edges) == 4 and set().union(*edges) == K
            dirs = {key(half(sub(x, y))) for x, y in combinations(K, 2)
                    if sub(x, y) in dif33}
            assert len(dirs) == 1 and dirs <= set(map(key, axes))
        box_count[bool(edges)] += 1
assert sum(box_count.values()) == 2358
print("signed faces, no D edge / with D edge", box_count[False], box_count[True])

# Both ranks high: one signed cube and its 12 possible edge pairs.
u = (1, 0, 0)
assert len(plus(M(2467, u), M(33, u))) == len(M(2467, u))*len(M(33, u))
P = {(i, j, k) for i in (-1, 1) for j in (-4, 4) for k in (-4, 4)}
def lowset(v):
    return plus(M(33, v), both(v))


for v, w in combinations(vtypes, 2):
    if w == neg(v) or not lowset(v) & lowset(w):
        continue
    assert N(v) != 8 and N(w) != 8
    assert len({i for x in lowset(v) | lowset(w)
                for i in range(3) if abs(x[i]) == 1}) == 1
dd = sums(P)
pairs = [(x, y) for x, y in combinations(sorted(B), 2) if sub(x, y) in dd]
assert len(pairs) == 24 and len(set().union(*(set(e) for e in pairs))) == 48
pairs = [e for e in pairs if add(*e) == key(add(*e))]
assert len(pairs) == 12
mixH, mixr, mixs = (0, 0, 45), (20, 5, 0), (0, 21, 0)
mixv = (1, -4, 0)
mix = signed(plus({mixH}, plus(both(mixr), both(mixv)) | plus(both(mixs), both(u))))
assert len(mix) == 16
expected = {frozenset(f(x) for x in mix) for f in maps()
            if f(u) in both(u)}
assert len(expected) == 4
survive = Counter()
mixed = set()
for n in range(2, len(pairs)+1):
    for L in combinations(pairs, n):
        directions = {key(half(sub(x, y))) for x, y in L}
        if len(set().union(*(lowset(v) for v in directions if N(v) == 17))) > 6:
            continue
        blocks = [signed(e) for e in L]
        supp = frozenset().union(*blocks)
        counts = Counter(add(x, y) for x, y in combinations(supp, 2))
        if any(all(counts[add(x, y)] == 1 for x in G for y in H)
               for G, H in combinations(blocks, 2)):
            continue
        if len(directions) > 1:
            group = "mixed"
            mixed.add(supp)
        else:
            group = str(N(next(iter(directions))))
        survive[group, n] += 1
assert survive == {("1", 2): 6, ("1", 3): 4, ("1", 4): 1,
                   ("17", 2): 4, ("mixed", 4): 4}
assert mixed == expected
print("cube edge-pair subsets 4083; survivors", sorted(survive.items()))


# Rank-four D reduction: all width tests and twisted endpoint choices.
assert {q[0] for q in D} == {-5, -4, -2, -1, 1, 2, 4, 5}
assert all(transverse(1, k) == both(u) for k in M(33, u))
assert all(all(i % 2 for i in x) for x in B)
for k, v in rows[1:]:
    K = plus(both(k), both(v))
    tests = [(n, 2*max(abs(dot(n, k))+abs(dot(n, v)), max(map(abs, n))))
             for n in product((-1, 0, 1), repeat=3)]
    assert {x for x in D if all(dot(n, sub(x, q)) <= val
                                for n, val in tests for q in K)} == K

@lru_cache(None)
def representations(delta):
    return [(x, sub(x, delta)) for x in B if sub(x, delta) in B]


def reject(anchors, allowed):
    possible = set(B)
    for step in range(1, len(B)+1):
        keep = set()
        for x in possible:
            for y in anchors:
                if x == neg(y):
                    break
                delta = sub(x, y)
                if delta not in allowed and not any(
                        a != x and a != neg(y) and a in possible and b in possible
                        for a, b in representations(delta)):
                    break
            else:
                keep.add(x)
        if not anchors <= keep:
            return step
        assert keep != possible
        possible = keep
    raise AssertionError("unresolved anchors")


twisted = Counter()
for k, v in rows[1:]:
    for r in transverse(N(v), k) - both(v):
        if key(r) != r:
            continue
        H, G = M(2467, v), M(2467, r)
        assert not H & G
        assert all(transverse(N(v), h) == both(v) for h in H)
        assert all(transverse(N(v), g) == both(r) for g in G)
        allowed = sums(H) | sums(G)
        assert all(add(q, q) not in allowed for q in B)
        for h, g, b in product(H, G, both(r)):
            anchors = {add(v, h), sub(v, h), add(b, g), sub(b, g)}
            assert len(anchors) == 4
            twisted[N(v), reject(anchors, allowed)] += 1
assert sum(twisted.values()) == 128
print("twisted endpoint rejections by squared direction and pass", sorted(twisted.items()))

# Two-pair projections, including the inhomogeneous scalar test.
for k, v in rows:
    first, second = add(k, v), sub(k, v)
    for m in (441, 2467):
        I = [{sub(q, s) for q in S(m)}
             for s in (first, neg(first), second, neg(second))]
        assert not (I[0] & I[1] or I[2] & I[3])
        R = {sub(q, k) for q in M(m, v)}
        T = {sub(q, v) for q in M(m, k)}
        assert I[0] & I[2] == R and I[1] & I[3] == set(map(neg, R))
        assert I[0] & I[3] == T and I[1] & I[2] == set(map(neg, T))
        if m == 2467:
            assert not T
        if m == 441 and N(v) != 8:
            assert not R
    if N(v) == 1:
        for p in transverse(32, v):
            rhs = plus(both(v), transverse(409, p))
            assert {q for q in A if sub(q, first) in rhs or sub(q, second) in rhs
                    } <= plus({k}, M(441, k))
k, v = rows[0]
horiz = {(0, 16, -8), (0, -8, 16)}
assert plus({k}, M(441, k)) == plus(horiz, {(11, 0, 0), (-11, 0, 0)})
nmatch = Counter()
for w, r in permutations(M(2467, v), 2):
    if r == neg(w):
        continue
    matches = [(q, j, b) for q, j, b in product(horiz, transverse(320, v), both(r))
               if sub(q, w) == sub(j, b)]
    assert len(matches) <= 1
    nmatch[len(matches)] += 1
assert sum(nmatch.values()) == 48
print("nonunit horizontal matches", sorted(nmatch.items()))

# Unit case: signed-product elimination.
def carriers(k, v, g):
    return (sub(add(k, g), v), add(sub(k, g), v))


def signed_lists(k, v, X, Y):
    R = {("U", u): [key(sub(u, w)) for w in X] for u in M(441, v)}
    R.update({("V", g): [key(sub(l, w)) for l in carriers(k, v, g) for w in X]
              for g in M(441, k)})
    R.update({("t", q): [key(sub(q, y)) for y in Y] for q in A})
    assert all(zero not in keys for keys in R.values())
    while R:
        counts = Counter(h for keys in R.values() for h in keys)
        new = {j: keys for j, keys in R.items() if min(counts[h] for h in keys) >= 2}
        if new == R:
            break
        R = new
    return R


mono = []
off = []
lone = 0
for k, v in rows:
    centers = M(2467, v)
    count = 0
    for w in centers:
        for y in B - signed({add(w, v), sub(w, v)}):
            ans = signed_lists(k, v, {w}, {y})
            assert not any(j[0] in ("U", "V") for j in ans)
            count += 1
    mono.append(count)
    count = 0
    for h in {abs(dot(q, v)) for q in B} - {N(v)}:
        Yh = sorted(q for q in B if dot(q, v) == h)
        deltas = {sub(q, r) for q, r in combinations(Yh, 2)}
        for m in range(2, len(centers)+1):
            for X in combinations(sorted(centers), m):
                dx = Counter(sub(q, r) for q, r in combinations(X, 2))
                if any(n == 1 and d not in deltas for d, n in dx.items()):
                    continue
                assert m == 2
                for Y in combinations(Yh, 2):
                    if sub(*Y) != sub(*X):
                        continue
                    count += 1
                    ans = signed_lists(k, v, X, Y)
                    if not any(j[0] in ("U", "V") for j in ans):
                        continue
                    lone += 1
                    assert N(v) == 1
                    assert X == ((0, -21, 45), (0, 45, -21))
                    assert Y == ((17, -33, 33), (17, 33, -33))
                    groups = {
                        (-11, -12, 12): [(5, -20, 4), (5, -4, 20)],
                        (-11, 12, -12): [(5, 20, -4), (5, 4, -20)]
                    }
                    assert set(ans) == ({("V", g) for g in groups}
                                         | {("t", q) for Z in groups.values() for q in Z})
                    assert set(Counter(x for z in ans.values() for x in z).values()) == {2}
                    for g, Z in groups.items():
                        assert len(set(ans["V", g])) == 4
                        assert sorted(ans["V", g]) == sorted(x for q in Z for x in ans["t", q])
    off.append(count)
assert mono == [1312, 656, 656] and off == [36, 4, 12] and lone == 1
print("unit monomial tests", mono, "off-height tests", off, "exceptional rows", lone)


# Unit case: moving four-space.
def mixed_collisions(G, T, l):
    return [(b, add(l, sub(b, c))) for b, c in permutations(G, 2)
            if add(l, sub(b, c)) in T]


def I(G, T, l):
    return {b for b, q in mixed_collisions(G, T, l)}


def slots(v, q):
    return {n for n, x in enumerate((add(q, v), sub(q, v))) if x in A}


moving = []
for k, v in rows:
    W = M(2467, v)
    T = signed({sub(q, v) for q in A})
    U = M(441, v)
    L = [l for g in M(441, k) for l in carriers(k, v, g)]
    assert len(signed(L)) == 2*len(L)
    assert not signed(L) & U
    assert all(dot(k, l) == N(k) for l in L)
    F = signed(L) | U
    assert F <= T
    count = 0
    for b1, b2 in combinations(sorted({key(q) for q in W}), 2):
        G = signed({b1, b2})
        assert all(not I(G, T, x) for x in U)
        for g in M(441, k):
            pair = carriers(k, v, g)
            J = [I(G, T, l) for l in pair]
            if not all(J):
                continue
            count += 1
            assert all(len(signed(Ji)) == 4 and len(Ji) == 2 for Ji in J)
            assert [slots(v, l) for l in pair] == [{0}, {1}]
            if N(v) != 8:
                assert J[0] == set(map(neg, J[1]))
            else:
                assert J[0] == J[1]
                for i, l in enumerate(pair):
                    Z = {z for b, z in mixed_collisions(G, T, l)}
                    assert len(Z) == 1
                    z, = Z
                    assert z not in F and slots(v, z) == {1-i}
                    assert I(G, T, z) == set(map(neg, J[i]))
    moving.append(count)
assert moving == [4, 2, 2]
print("equal-height signed carrier tests, surviving pairs", moving)
print("All exact tests passed.")
