"""Exact integer tests for the 32,33,441,2466 four-shell lower bound."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import isqrt


@lru_cache(None)
def S(t):
    out = set()
    a = isqrt(t)
    for x in range(-a, a + 1):
        b = isqrt(t - x * x)
        for y in range(-b, b + 1):
            rem = t - x * x - y * y
            z = isqrt(rem)
            if z * z == rem:
                out.update([(x, y, z), (x, y, -z)])
    return frozenset(out)


def add(x, y):
    return (x[0] + y[0], x[1] + y[1], x[2] + y[2])


def sub(x, y):
    return (x[0] - y[0], x[1] - y[1], x[2] - y[2])


def neg(x):
    return (-x[0], -x[1], -x[2])


def dot(x, y):
    return x[0]*y[0] + x[1]*y[1] + x[2]*y[2]


def N(x):
    return dot(x, x)


def dbl(x):
    return add(x, x)


def signed(L):
    return set(L) | {neg(x) for x in L}


def translate(L, v):
    return {add(q, v) for q in L}


def tr(t, v):
    return {q for q in S(t) if not dot(q, v)}


def sums(L):
    return {add(a, b) for a, b in product(L, repeat=2)}


def differences(L):
    return {sub(a, b) for a, b in product(L, repeat=2)}


def ends(a, b):
    return {add(a, b), sub(a, b)}


def orbit(p):
    return tuple(sorted(map(abs, p)))


P, D, A, Q = map(S, (32, 33, 441, 2466))
sizes = list(map(len, (P, D, A, Q)))
assert sizes == [12, 48, 270, 720]
assert N((1, 21, 45)) == 2467
print("shell sizes", sizes, "pad", 2467)

u, v, j, e = (4, 0, 0), (0, 4, 0), (0, 0, 4), (0, 0, 1)
p, r = add(u, v), sub(u, v)
X, Y = tr(2450, v), tr(2450, u)
assert len(X) == len(Y) == 12
assert {orbit(x) for x in X | Y} == {(0, 7, 49), (0, 35, 35)}
assert min(N(sub(x, y)) for x, y in combinations(X, 2)) > 4 * 33
assert {x[1] for x in D}.isdisjoint({0})
assert tr(16, v) == {u, neg(u), j, neg(j)}
assert len(tr(17, v)) == 8
assert differences(tr(16, v)) & differences(tr(17, v)) == {
    (0, 0, 0), dbl(u), neg(dbl(u)), dbl(j), neg(dbl(j))}
assert not any(dot(q, u) == 0 for q in tr(409, v))
print("axial lists", *[len(tr(n, v)) for n in (16, 17, 425, 2450)])

# Both signed endpoints and the matching sum are checked against full spheres.
zero = (0, 0, 0)
dP, dD = differences(P) - {zero}, differences(D) - {zero}
partner = {}
for q in Q:
    links = {sub(q, d) for d in dP if sub(q, d) in Q}
    assert len(links) <= 1
    if links:
        x, = links
        assert {z for z in Q if sub(add(q, x), z) in Q} == {q, x}
        partner[q] = x
edge_census = Counter(N(sub(q, x)) for q, x in partner.items())
assert edge_census == {64: 72, 128: 48}
axial = {q for q, x in partner.items() if N(sub(q, x)) == 64}
extra = 0
for q in axial:
    i, k, l = sorted(range(3), key=lambda a: abs(q[a]))
    assert abs(q[i]) == 4 and (abs(q[k]), abs(q[l])) in {(7, 49), (35, 35)}
    assert partner[q] == tuple(-q[t] if t == i else q[t] for t in range(3))
    other = {z for z in axial if sub(q, z) in dD} - {partner[q]}
    if abs(q[k]) == 35:
        assert not other
    else:
        z, = other
        assert z[i] == (7 if q[i] > 0 else -7)
        assert z[k] == (4 if q[k] > 0 else -4) and z[l] == q[l]
        for a, b in product((q, partner[q]), (z, partner[z])):
            assert {y for y in Q if sub(add(a, b), y) in Q} == {a, b}
        extra += 1
assert extra == 48
print("P matching", sorted(edge_census.items()), "D extra links", extra)

# Scalar cancellation screen: use full ordered differences at the first pass.
diff_count = Counter(sub(x, y) for x in Q for y in Q)


@lru_cache(None)
def pairs(d):
    return [(x, sub(x, d)) for x in Q if sub(x, d) in Q]


class Screen:
    def __init__(self, allowed):
        assert zero in allowed and all(dbl(q) not in allowed for q in Q)
        self.allowed = allowed
        self.first = {}

    def initial(self, a):
        if a not in self.first:
            self.first[a] = {z for z in Q if z != neg(a) and
                             (sub(z, a) in self.allowed
                              or diff_count[sub(z, a)] > 2)}
        return self.first[a]

    def prune(self, anchors):
        assert anchors and anchors <= Q
        R = set.intersection(*(self.initial(a) for a in anchors))
        step = 1
        while anchors <= R:
            R2 = {z for z in R if all(
                sub(z, a) in self.allowed
                or any(x != z and x in R and y in R for x, y in pairs(sub(z, a)))
                for a in anchors)}
            if R2 == R:
                return 0, R
            R = R2
            step += 1
        return step, set()


# Rank-four box: all possible simultaneous occupied real modes.
assert X.isdisjoint(Y)
assert all(tr(16, x) == {v, neg(v)} for x in X)
assert all(tr(16, y) == {u, neg(u)} for y in Y)
box = Screen(sums(X) | sums(Y))
stats = Counter(box.prune(ends(v, x) | ends(b, y))[0]
                for x, y, b in product(X, Y, (u, neg(u))))
assert sum(stats.values()) == 288 and 0 not in stats
print("box anchors", sorted(stats.items()))

# Two-pair projection lists for the orthogonal and oblique cases.
def active_support(a, b):
    C = [a, neg(a), b, neg(b)]
    dirs = differences(C) - {zero}
    return {q for q in Q if any(sub(q, z) in Q for z in dirs)}


for b in (r, (4, 0, 4)):
    C = [p, neg(p), b, neg(b)]
    lists = [translate(Q, neg(q)) for q in C]
    cnt = Counter(sum(x in Z for Z in lists) for x in set.union(*lists))
    assert max(cnt) == 2
    intersections = {(i, k): lists[i] & lists[k]
                     for i, k in combinations(range(4), 2) if lists[i] & lists[k]}
    assert intersections[0, 1] == tr(2434, p)
    assert intersections[2, 3] == tr(2434, b)
    if b == r:
        assert intersections[0, 2] == translate(X, neg(u))
        assert intersections[0, 3] == translate(Y, neg(v))
        assert set(intersections) == set(combinations(range(4), 2))
    else:
        assert set(intersections) == {(0, 1), (2, 3)}
    U = active_support(p, b)
    allowed = sums(U) - {dbl(q) for q in U}
    gscreen = Screen(allowed)
    gcounts = []
    for g in tr(2434, p):
        assert tr(32, g) == {p, neg(p)}
        step, Z = gscreen.prune(ends(p, g))
        assert step == 0 and Z <= U
        gcounts.append(len(Z))
        for q in ends(g, p):
            assert {x for x in U if sub(q, x) in dD} == ends(g, p) - {q}
    assert len(gcounts) == 4
    print("diameter carrier", b, "U", len(U), "survivor sizes", sorted(gcounts))

# D, A, Q after the moving-coordinate change in the diameter case.
def shifted(t, L):
    return set.union(*(translate(S(t), x) for x in L))


Ap = shifted(441, (p, neg(p)))
Ar = shifted(441, (r, neg(r)))
At = Ap | Ar
assert all(add(x, dbl(e)) not in At for x in At)
Gp, Gr = tr(409, p), tr(409, r)
assert len(Gp) == len(Gr) == 4 and {abs(x[2]) for x in Gp | Gr} == {11}
assert Gp.isdisjoint(Ar) and Gr.isdisjoint(Ap)
assert all(tr(32, x) == {p, neg(p)} for x in Gp)
assert not {abs(q[2]) for q in Q} & {6, 14, 18, 38}
for g in tr(2434, p):
    assert abs(g[2]) == 16 and not (ends(g, r) & Q)
    for b in (p, neg(p)):
        l = add(g, dbl(b))
        assert not (ends(l, r) & Q)
        assert ends(l, p) & Q == {add(g, b)}
print("diameter shifted A", len(At), "transverse 409", len(Gp), len(Gr))

# At the target g+l the real third-plane field supplies both its complex
# scalar list -2p +/- l and its conjugate list +2p +/- l.
signed_diameter = 0
for g, l in product(tr(2434, p), Gp):
    signed_diameter += 1
    last = {add(neg(dbl(p)), x) for x in (l, neg(l))}
    real_last = signed(last)
    assert len(real_last) == 4 and real_last.isdisjoint({l, neg(l)})
    keys = {sub(add(g, l), x) for x in real_last | {l, neg(l)}}
    exceptional = {g, add(g, dbl(p)), sub(g, dbl(p))}
    with_l = translate(exceptional, dbl(l))
    assert len(keys) == 6 and keys == exceptional | with_l
    for q in with_l:
        assert abs(q[2]) in (6, 38)
        assert not ((ends(q, p) | ends(q, r)) & Q)
    for q in exceptional:
        assert not (ends(q, r) & Q)
    # Positive polarization in the original planes shifts by -p;
    # negative polarization shifts by +p.
    q_plus, q_minus = add(g, dbl(p)), sub(g, dbl(p))
    assert ends(g, p) <= Q
    assert ends(q_plus, p) & Q == {sub(q_plus, p)} == {add(g, p)}
    assert ends(q_minus, p) & Q == {add(q_minus, p)} == {sub(g, p)}
assert signed_diameter == 16
print("diameter off-list signed rows", signed_diameter, "keys per row", 6)

# Two simultaneous axial carriers: each pair of slice maxima forces two
# norm differences. For the second slice the minimum is equal or opposite.
AX, AY = translate(X, neg(u)), translate(Y, neg(v))
assert {x[0] for x in AX} == {-53, -39, -11, 3, 31, 45}
assert {x[0] for x in AX} == {y[1] for y in AY}
assert not {x[0] for x in AX} & {-x[0] for x in AX}
allowed = sums(X) | sums(Y) | signed({add(x, y) for x in AX for y in AY}
                                     | {sub(x, y) for x in AX for y in AY})
mix = Screen(allowed)
stats = Counter()
patterns = 0
for x, y in product(AX, AY):
    for z in ([y, (y[0], y[1], -y[2])] if y[2] > 0 else [y]):
        patterns += 1
        for left, right in product(pairs(add(x, y)), pairs(sub(x, z))):
            step, _ = mix.prune(set(left + right))
            assert step != 0
            stats[step] += 1
assert patterns == 216
print("mixed axial", len(allowed), patterns, "endpoint tests", sorted(stats.items()))

# A single axial carrier and the D interaction with the extra coordinate.
main = translate(X, v) | translate(X, neg(v))
assert len(main) == 24
interactions = {w: {q for q in Q - ends(w, v)
                    if any(sub(q, a) in dD for a in ends(w, v))}
                for w in X}
assert all(not R & main for R in interactions.values())
assert {abs(q[1]) for R in interactions.values() for q in R} == {1, 7}
assert all(len(R) == (0 if abs(w[0]) == 35 else 4)
           for w, R in interactions.items())
choices = 0
for w, R in interactions.items():
    for z in R:
        choices += 1
        h = z[1]
        layer = {q for q in Q if q[1] == h}
        transverse = {sub(q, (0, h, 0)) for q in layer}
        assert all(dbl(q) not in sums(X) for q in transverse)
        # Same-height scalar modes have pairwise differences in X-X.
        reservoir = {q for q in layer if sub(q, z) in sums(X)}
        selected = ends(w, v) | {z}
        possible = main | signed(reservoir)
        assert selected.isdisjoint({neg(a) for a in selected})
        assert not any(sub(q, t) in dD
                       for q in selected for t in possible - selected)
        # Compare the two Fourier tests for the real scalar f and complex R3.
        K1, K2 = translate(D, neg(p)), translate(D, neg(r))
        V3 = translate(D, sub(sub(w, z), u))
        H0 = (K1 | K2) & {neg(x) for x in K1 | K2}
        viable = {q for q in H0 if all(
            y in K1 & K2 or y in V3 for y in (q, neg(q)))}
        assert viable == {e, neg(e)}
        assert not V3 & (viable | (K1 & K2))
assert choices == 32
for t in (p, r):
    assert all(tr(32, a) == {p, neg(p), r, neg(r)} for a in tr(1, t))
    assert {abs(x[2]) for x in tr(2434, t)} == {16}
    assert all(dot(x, v) != 0 for x in tr(2434, t))
print("single axial signed contaminants", choices)
print("All exact integer tests passed.")
