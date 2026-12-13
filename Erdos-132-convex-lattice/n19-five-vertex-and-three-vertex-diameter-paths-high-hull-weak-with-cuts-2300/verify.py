"""Weak P5 and P3 with cuts. Python 3; assertions required.

Index 8 denotes X (34 double), 9 denotes Y (70 double).
The low intervals are for squared lengths, scaled by Q.
"""
from math import isqrt
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product

assert __debug__
V = tuple(range(8))
PAIRS = tuple(combinations(V, 2))


def edge(a, b):
    return (a, b) if a < b else (b, a)


def edges(text):
    return frozenset(edge(int(a), int(b)) for a, b in text.split())


def meet(e, f):
    a, b = e
    c, d = f
    return bool(set(e) & set(f)) or a < c < b < d or c < a < d < b


def diagonals(e, f):
    a, b, c, d = sorted(e+f)
    return {(a, c), (b, d)}


D = edges("04 14 15 25 36 37")
M = edges("03 05 24 26 35 47")
S = edges("01 12 45 67")
JUMPS = (((2, 3), (5, 6)), ((3, 4), (0, 7)))
LEGS = (edges("26 35"), edges("03 47"))
NB = {a: {b for b in V if edge(a, b) in D} for a in V}
PIVOT = {s: next(iter(NB[s[0]] & NB[s[1]])) for s in S}


def setup():
    observed = set()
    for tail in permutations(V[1:]):
        t = (0,) + tail
        chords = [edge(t.index(x), t.index(y)) for x, y in D]
        if all(meet(e, f) for e, f in combinations(chords, 2)):
            observed.add(t)
    expected = set()
    for path, leaves in product((False, True), repeat=2):
        t = list(V)
        if path:
            t[0], t[2] = t[2], t[0]
            t[4], t[5] = t[5], t[4]
        if leaves:
            t[6], t[7] = t[7], t[6]
        for u in (t, t[::-1]):
            j = u.index(0)
            expected.add(tuple(u[j:]+u[:j]))
    assert observed == expected
    assert {e for e in PAIRS if e not in D and
            all(meet(e, d) or diagonals(e, d) <= D for d in D)} == M
    assert {e for e in D if 1 not in e and 7 not in e} == edges("04 25 36")
    gaps = {edge(v, (v+1) % 8) for v in V}
    assert gaps == S | set().union(*JUMPS)
    assert not gaps & (M | D)
    assert {e for e in gaps if NB[e[0]] & NB[e[1]]} == S
    assert len(set(PIVOT.values())) == 4
    at = tuple(F(2*x+1, 2) for x in V)
    starts = ((2, 5), (3, 7))
    assert {(a, b) for a, b in PAIRS if all(
        meet((at[a], at[b]), e) for e in D)} == set(starts)
    for j, (a, b) in enumerate(starts):
        assert {e for e in M if not meet((at[a], at[b]), e)} == LEGS[j]
        for side, start in enumerate((a, b)):
            assert edge(start, (start+1) % 8) == JUMPS[j][side]
            assert {u for u in V if all(meet(edge(u, at[start]), e) for e in D)} == set(
                JUMPS[j][1-side])

    # Every weak-gap unit budget reaching 20 has one occupied jump
    # and exact saturation. Use c only from 2r to 11 (safe upper bound).
    for r in (1, 2):
        for c in range(2*r, 12):
            for o in range(min(4-2*r, 11-c)+1):
                budget = (6-2*r) + 4*r + (c-r) + (11-c+o)
                if budget >= 20:
                    assert (r, o, budget) == (1, 2, 20)

    for j, old in enumerate(((0,1,2,3,4,5,7), (2,1,0,6,5,4,3))):
        assert set(V)-set(old) == {6+j}
        assert sum((old[(k+1) % 7]-old[k]) % 8 for k in range(7)) == (8,48)[j]
        g = dict(zip(old, (0,1,2,3,4,5,7)))

        def relabel(pairs):
            return {edge(g[i], g[k]) for i, k in pairs if i in g and k in g}

        assert relabel(D) == D7
        assert relabel(M-LEGS[j]) == M7
        assert relabel(JUMPS[1-j]) == edges("34 07")
    assert len(LOWS) == 23
    print("anchored_orders", len(observed), "marks", len(M),
          "occupied_jump_choices", len(JUMPS), "low_pairs", len(LOWS))


D7 = edges("04 14 15 25 37")
M7 = edges("05 24 03 47")
SUP = edges("38 48 09 79")
LOWS = sorted(set(combinations((0,1,2,3,4,5,7,8,9), 2)) - D7 - M7 - SUP)
Q = 1 << 40
ONE = Q, Q
ZERO = 0, 0
LOW = Q // 16384, Q


class Empty(Exception):
    """A necessary condition fails throughout this box."""


def cut(a, b):
    l = max(a[0], b[0])
    h = min(a[1], b[1])
    if l > h:
        raise Empty
    return l, h


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def sub(a, b):
    return a[0]-b[1], a[1]-b[0]


def mul(a, b):
    v = a[0]*b[0], a[0]*b[1], a[1]*b[0], a[1]*b[1]
    return min(v)//Q, -((-max(v))//Q)


def div(a, b):
    assert b[0] > 0
    v = [x*Q//y for x in a for y in b]
    w = [-((-x*Q)//y) for x in a for y in b]
    return min(v), max(w)


def by(a, k):
    assert k > 0
    return a[0]//k, -((-a[1])//k)


def sq(a):
    x, y = a
    l = 0 if x <= 0 <= y else min(x*x, y*y)//Q
    return l, -(-max(x*x, y*y)//Q)


def root(a):
    if a[1] < 0:
        raise Empty
    return isqrt(max(0, a[0])*Q), 1+isqrt(a[1]*Q)


def plus(A, B):
    return add(A[0], B[0]), add(A[1], B[1])


def minus(A, B):
    return sub(A[0], B[0]), sub(A[1], B[1])


def times(A, t):
    return mul(A[0], t), mul(A[1], t)


def J(A):
    return sub(ZERO, A[1]), A[0]


def dist2(A, B):
    d = minus(A, B)
    return add(sq(d[0]), sq(d[1]))


def palette(vals):
    last = 0
    n = 0
    for l, h in sorted(vals, key=lambda p: p[1]):
        if l > last:
            n += 1
            last = h
            if n > 7:
                raise Empty


L = Q//128


def params(mode, v):
    # x is a largest parameter, A,B the other product pair.
    x, A, B = v
    x = cut(x, (max(A[0], B[0]), Q))
    A = cut(A, (L, x[1]))
    B = cut(B, (L, x[1]))
    p = cut(mul(A, B), (Q//16384, (Q+2)//3))
    k = cut(div(p, x), (L, min(A[1], B[1])))
    if mode == 0:
        return x, k, A, B, p
    if mode == 1:
        return k, x, A, B, p
    if mode == 2:
        return A, B, x, k, p
    assert mode == 3
    return A, B, k, x, p


def half(t):
    return by(t, 2)


def radius(t):
    return root(sub(ONE, by(sq(t), 4)))


def box(mode, v):
    y, u, z, t, p = params(mode, v)
    D2 = add(ONE, p)
    a = half(add(y, u))
    b = half(add(z, t))
    g = radius(sub(y, u))
    f = radius(sub(z, t))
    h = root(sub(D2, by(sq(y), 4)))
    rz, rt = radius(z), radius(t)
    # Alternative enclosures for eight of the actual low pairs.
    vals = [sq(r) for r in (y, u, z, t)]
    vals.append(sq(sub(add(rz, rt), f)))
    for r, F, G in ((u, h, g), (t, f, rz), (z, f, rt)):
        vals.append(add(by(sq(r), 4), sq(sub(F, G))))
    vals = [cut(v, LOW) for v in vals]
    palette(vals)

    C = div(sub(mul(a, b), mul(g, f)), D2)
    S = div(add(mul(a, f), mul(b, g)), D2)
    W = C, S
    A = a, g
    Z = {
        0: A, 1: (half(y), h), 2: (half(sub(y, u)), g),
        3: times(W, z), 4: (ZERO, ZERO), 5: (y, ZERO),
        7: minus(A, times(W, t)),
        8: minus(times(W, half(z)), times(J(W), rz)),
        9: plus(minus(A, times(W, half(t))), times(J(W), rt))
    }
    for i, j in LOWS:
        vals.append(cut(dist2(Z[i], Z[j]), LOW))
    palette(vals)


def certify(mode, cap=16):
    count = Counter()
    leaves = 0

    def rec(v, d):
        nonlocal leaves
        count[d] += 1
        try:
            box(mode, v)
        except Empty:
            leaves += 1
            return
        if d >= cap:
            raise AssertionError((mode, v, d))
        halves = [((a, (a+b)//2), ((a+b)//2, b)) for a, b in v]
        for w in product(*halves):
            rec(w, d+1)

    rec(((L, Q),)*3, 0)
    visited = sum(count.values())
    assert visited == 8*(visited-leaves)+1
    print("largest", "yuzt"[mode], "levels", [count[d] for d in range(max(count)+1)],
          "visited", visited, "excluded", leaves)
    return visited, leaves, max(count)


if __name__ == "__main__":
    setup()
    parts = [certify(mode) for mode in range(4)]
    print("total_visits", sum(v for v, l, d in parts),
          "excluded_leaves", sum(l for v, l, d in parts),
          "maximum_depth", max(d for v, l, d in parts))
