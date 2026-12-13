"""Exact finite diagnostics for the consecutive-profile argument. Python 3."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product

counts = Counter()


def bucket(w):
    assert w >= 1
    return 1 << (w-1).bit_length()


def check(X, T):
    assert sorted(set(X)) == list(X)
    assert len(set(T)) == len(T) > 0
    m, t = len(X), len(T)
    cols = defaultdict(list)
    for x, y in T:
        cols[x].append(y)
    J = len(cols)
    d = [b-a for a, b in zip(X, X[1:])]
    c = [F(a+b, 2) for a, b in zip(X, X[1:])]
    S = set(T) | {(a, 0) for a in X}
    Delta = sorted({(x-u)**2 + (y-v)**2 for x, y in S for u, v in S})
    D = len(Delta)-1
    rank = {s: i for i, s in enumerate(Delta)}
    diff = {a-b for a in X for b in X}
    assert len(diff) <= 2*D+1
    for x, H in cols.items():
        A = [a-x for a in X]
        V = {y*y for y in H}
        lines = {(-2*r, r*r+h) for r in A for h in V}
        assert len(lines) == m*len(V) and 2*len(V) >= len(H)
        for r in A:
            for h in V:
                for u in A:
                    z = r-u
                    assert z in diff and u*u+h in rank
                    assert u*u+h-z*z == (-2*r)*z + r*r+h
        counts["sheared-line witnesses"] += m*m*len(V)

    owners = defaultdict(list)
    for i, j in product(range(m-1), repeat=2):
        if d[i] > d[j]:
            alpha = F(d[i], d[j])
            L = (alpha, c[j]-alpha*c[i])
            owners[L].append((i, j))
    for L, ij in owners.items():
        counts["affine lines"] += 1
        counts["lines with multiple owners"] += len(ij) > 1
        last = None
        probes = set(cols)
        for i, j in ij:
            u, v = c[i]-F(d[j], 2), c[i]+F(d[j], 2)
            assert X[i] < u < v < X[i+1]
            if last is not None:
                assert last < u
                probes.add((last+u)/2)
            last = v
            probes.update((u, v, c[i]))
        for x in probes:
            f = Counter((x-c[i])**2-F(d[j]**2, 4) for i, j in ij)
            assert max(f.values()) <= 2
            assert sum(n for h, n in f.items() if h <= 0) <= 1
            counts["bracket probes"] += 1
            counts["endpoint probes"] += 0 in f
            counts["two-owner probes"] += max(f.values()) == 2

    prof = defaultdict(list)
    close = 0
    for x, y in T:
        lab = [(x-a)**2+y*y for a in X]
        variation = 0
        for i, (a, b) in enumerate(zip(lab, lab[1:])):
            gap = abs(rank[a]-rank[b])
            variation += gap
            close += gap*(m-1) <= 4*D
            prof[(a, b)].append((i, x, y))
        assert variation <= 2*D
    E = sum(len(v)**2 for v in prof.values())
    assert 2*close >= t*(m-1)
    assert E*(D+1)*(m-1+8*D) >= close**2*(m-1)

    eq = 0
    hits = Counter()
    exact = Counter()
    for H in prof.values():
        for (i, x, y), (j, u, v) in product(H, repeat=2):
            if d[i] == d[j]:
                assert u == x+X[j]-X[i] and y*y == v*v
                eq += 1
            elif d[i] > d[j]:
                alpha = F(d[i], d[j])
                beta = c[j]-alpha*c[i]
                L = (alpha, beta)
                assert (i, j) in owners[L] and u == alpha*x+beta
                assert v*v-y*y == (1-alpha**2)*((x-c[i])**2-F(d[j]**2, 4))
                hits[L, x, u] += 1
                exact[L, x, u, y, v] += 1
                counts["zero brackets realized"] += v*v == y*y
                counts["same-column unequal hits"] += x == u
                counts["smaller destination hits"] += len(cols[u]) < len(cols[x])
                counts["smaller source hits"] += len(cols[x]) < len(cols[u])
    assert eq <= 2*m*t*J and E == eq+2*sum(hits.values())
    assert max(exact.values(), default=0) <= 2
    counts["two actual owners for a site pair"] += sum(r == 2 for r in exact.values())
    grid = Counter()
    direct = Counter()
    levels = Counter()
    for L, ij in owners.items():
        alpha, beta = L
        for x, H in cols.items():
            u = alpha*x+beta
            if u not in cols:
                continue
            grid[x, u] += 1
            a, b = bucket(len(H)), bucket(len(cols[u]))
            A, B = sorted((a, b))
            assert hits[L, x, u] <= 2*A*min(len(ij), B)
            direct[a, b] += min(len(ij), B)
            levels[a, b] += sum(len(ij) >= s for s in range(1, B+1))
    assert levels == direct
    assert sum(hits.values()) <= sum(2*min(a, b)*v for (a, b), v in direct.items())
    counts["multi-line grid points"] += sum(r > 1 for r in grid.values())
    counts["ordered collisions"] += E
    counts["equal-length collisions"] += eq
    counts["unequal forward collisions"] += sum(hits.values())
    counts["scenes"] += 1
    Bset = sorted({bucket(len(v)) for v in cols.values()})
    assert sum(sum(a for a in Bset if a <= b) for b in Bset) < 8*max(map(len, cols.values()))


for gaps in product((1, 2, 3), repeat=5):
    X = [0]
    for g in gaps:
        X.append(X[-1]+g)
    H = [0, 1, -1, 2, -2, 3, -3, 4, -4]
    T = [(x, y) for x in range(-2, 17) for y in H[:1+(5*x+sum(gaps)) % 9]]
    check(X, T)
# Matching long intervals [0,4],[4,8] to the short intervals [16,18],[24,26]
# gives x'=2*x+13. At x=4 both owners allow y=+-5, y'=+-4.
check([0, 4, 8, 12, 16, 18, 20, 22, 24, 26],
      [(x, y) for x in range(-1, 29) for y in range(-5, 6)])
# Distinct owner lines x'=3*x-10, x'=5*x-36 have simultaneous actual
# hits at (x,x')=(13,29) since 27**2-3**2=720 for both equations.
check([0, 1, 2, 5, 10], [(13, -27), (13, 27), (29, -3), (29, 3)])
check([0, 1, 2, 3, 4], [(0, 0)])
check([0, 1, 3, 7, 15], [(1, y) for y in range(-6, 7)])
assert all(v > 0 for v in counts.values())
a, delta = F(4, 5), F(21, 215)
b = 5*a-F(7, 2)-delta
assert b == F(173, 430)
assert 2+1-b-2*a == 1-delta/42 == F(429, 430)
assert 3-F(5, 2)*a == 1
assert F(4, 5) < F(13, 16) < F(43, 52)
for label, count in sorted(counts.items()):
    print(label, count)
print("cap exponent", b, "fixed error exponent", 1-delta/42)
