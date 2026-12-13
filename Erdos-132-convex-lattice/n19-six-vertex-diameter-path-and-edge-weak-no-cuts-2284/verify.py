"""2284: ordered P6+edge, all seven marks and one actual ordinary double.

Run with python3 -IB verify.py. All coordinates and squared distances
are closed integer intervals in units of 2**-40. The only numerical
exhaustion here is the two-parameter calculation; the local theorem
1838 is an input to the preceding combinatorial reduction.
"""
from collections import Counter
from itertools import combinations, permutations
from math import isqrt

assert __debug__
DSET = {(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 7)}
MSET = {(0, 3), (0, 5), (1, 6), (2, 4), (2, 7), (3, 6), (4, 7)}
GAPS = ((2, 3), (3, 4), (6, 7), (7, 0))  # directed


def pair(a, b):
    return (a, b) if a < b else (b, a)


def meet(e, f):
    a, b = e
    c, d = f
    return bool(set(e) & set(f)) or a < c < b < d or c < a < d < b


def diagonals(e, f):
    a, b, c, d = sorted(e + f)
    return {(a, c), (b, d)}


def mask_checks():
    V = tuple(range(8))
    orders = set()
    for p in permutations(V[1:]):
        t = (0,) + p
        pairs = [pair(t.index(a), t.index(b)) for a, b in DSET]
        if all(meet(e, f) for e, f in combinations(pairs, 2)):
            orders.add(t)
    swapped = (0, 1, 2, 7, 4, 5, 6, 3)
    assert orders == {s for t in (V, swapped) for s in (t, (0,) + t[:0:-1])}
    assert MSET == {e for e in combinations(V, 2) if e not in DSET and
                    all(meet(e, f) or diagonals(e, f) <= DSET for f in DSET)}
    ordinary = {pair(*e) for e in GAPS}
    gaps = {pair(a, (a+1) % 8) for a in V}
    assert not (gaps & (DSET | MSET))
    assert ordinary == {e for e in gaps if not any(
        all(pair(v, a) in DSET for a in e) for v in V)}
    rules = {}
    for word in ("432075", "076432", "234670", "670234"):
        t = tuple(map(int, word))
        B, P, K, F, R, O = t
        assert len(set(t)) == 6
        assert sum((t[(j+1) % 6] - t[j]) % 8 for j in range(6)) in (8, 40)
        assert {pair(B, F), pair(P, R), pair(K, O)} == {
            e for e in DSET if set(e) <= set(t)}
        used = frozenset((pair(B, P), pair(F, R), pair(P, K)))
        banned = {pair(B, R), pair(P, F)}
        assert len(used) == 3 and used <= ordinary and banned <= MSET
        rules[used] = banned
    for count in (3, 4):
        for occupied in combinations(ordinary, count):
            excluded = set().union(*(f for e, f in rules.items() if e <= set(occupied)))
            assert len(excluded) == 2*(count-2)
    print("anchored_orders", len(orders), "possible_marks", len(MSET),
          "ordinary_readings", len(rules))


Q = 1 << 40
ONE = Q, Q
ZERO = 0, 0
LOW = Q // 16384, Q


class Empty(Exception):
    """An impossibility in the current box or in the current double test."""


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


def left(X, Y):
    t = cut(dist2(X, Y), LOW)
    z = div(root(sub(ONE, by(t, 4))), root(t))
    return plus(times(plus(X, Y), by(ONE, 2)), times(J(minus(Y, X)), z))


def palette(values):
    last, count = 0, 0
    for l, h in sorted(values, key=lambda t: t[1]):
        assert 0 < l <= h
        if l > last:
            count += 1
            last = h
            if count > 7:
                raise Empty


def box(x, u):
    d2 = add(ONE, mul(x, u))
    i = by(sub(x, u), 2)
    R = i, root(sub(ONE, sq(i)))
    h = root(sub(d2, by(sq(x), 4)))
    B = [None]*8
    B[2] = ZERO, ZERO
    B[4] = ONE, ZERO
    B[7] = by(ONE, 2), by(root((3*Q, 3*Q)), 2)
    B[1] = times(R, x)
    B[5] = minus(times(R, by(x, 2)), times(J(R), h))
    B[6] = plus(B[4], times(R, u))
    A = minus(B[1], B[4])
    z = div(sq(x), add(d2, d2))
    w = div(mul(x, h), d2)
    B[0] = minus(minus(B[1], times(A, z)), times(J(A), w))
    B[3] = left(B[6], B[0])
    low = [sq(x), sq(u)]
    for a, b in combinations(range(8), 2):
        t = dist2(B[a], B[b])
        if (a, b) in DSET:
            cut(t, d2)
        elif (a, b) in MSET:
            cut(t, ONE)
        else:
            low.append(cut(t, LOW))
    palette(low)
    # Keep the box if even one choice for the actual ordinary double survives.
    for a, b in GAPS:
        try:
            X = left(B[a], B[b])
            extra = [cut(dist2(X, B[j]), LOW) for j in range(8)
                     if j not in (a, b)]
            palette(low + extra)
            return
        except Empty:
            pass
    raise Empty


def run():
    calls = Counter()
    leaves = Counter()

    def recurse(x, u, depth):
        calls[depth] += 1
        try:
            box(x, u)
        except Empty:
            leaves[depth] += 1
            return
        if depth >= 18:
            raise AssertionError(("unresolved", x, u))
        xm = (x[0]+x[1])//2
        um = (u[0]+u[1])//2
        for a in ((x[0], xm), (xm, x[1])):
            for b in ((u[0], um), (um, u[1])):
                recurse(a, b, depth+1)

    recurse((Q//128, Q), (Q//128, Q), 0)
    print("depth visited excluded")
    for d in sorted(calls):
        print(d, calls[d], leaves[d])
    total = sum(calls.values())
    closed = sum(leaves.values())
    assert total == 1 + 4*(total-closed)
    print("visits", total, "excluded_leaves", closed, "max_depth", max(calls), "open", 0)


if __name__ == "__main__":
    mask_checks()
    run()
