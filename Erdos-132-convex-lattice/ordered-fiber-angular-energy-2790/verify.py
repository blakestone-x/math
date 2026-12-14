#!/usr/bin/env python3
"""Ancillary finite checks. Uses only exact integer arithmetic."""
from collections import Counter
from itertools import combinations_with_replacement, product


def record(xs):
    bins = {}
    for x, y in xs:
        bins.setdefault(x, set()).add(y)
    f = tuple((x, bins[x]) for x in sorted(bins))
    sizes = [len(b) for x, b in f]
    cuts = {}
    k = 0
    for m in sizes:
        for a in range(1, m):
            cuts[k + a] = (a, m - a)
        k += m
    return xs, len(xs), f, sizes, max(sizes), cuts


def classified(A, B, M, plus, minus):
    """Common kernel subgroup and common successive step modulo it."""
    xs, r, fs, ms, _, _ = A
    ys, s, gs, ns, _, _ = B
    if any(m != M for m in ms + ns):
        return False
    V = fs[0][1]
    v = min(V)
    H = {minus(z, v) for z in V}
    if not all(minus(z, w) in H for z in H for w in H):
        return False
    for x, W in fs + gs:
        if W != {plus(min(W), h) for h in H}:
            return False
    if len(fs) == 1:
        return True
    shifts = set()
    for fam in (fs, gs):
        for (x, U), (y, V) in zip(fam, fam[1:]):
            z = minus(min(V), min(U))
            shifts.add((y - x, min(plus(z, h) for h in H)))
    return len(shifts) == 1


def check(A, B, plus, minus):
    if A[1] > B[1]:
        A, B = B, A
    xs, r, fs, ms, ma, ca = A
    ys, s, gs, ns, mb, cb = B
    M = max(ma, mb)
    nu = Counter((x + z, plus(y, w)) for x, y in xs for z, w in ys)
    E = sum(v*v for v in nu.values())
    assert E == sum(v*v for v in Counter(
        (x - z, minus(y, w)) for x, y in xs for z, w in ys).values())
    loss = 0
    for t in range(1, r):
        a, c = ca.get(t, (0, 0))
        b, d = cb.get(s - t, (0, 0))
        seam = min(a*b, c*d)
        assert 4*seam <= M*M
        assert sum(min(t, x) for x in nu.values()) >= t*(r+s-t) - seam
        loss += seam
    base = 3*r*r*s - r**3 + r
    assert 3*E <= base + 6*loss <= base + mb*sum(m*m-1 for m in ms)
    U = 3*r*r*s - r**3 + r*M*M
    if r == s:
        assert 6*E <= 4*r**3 + sum(m**3 for m in ms+ns)
    assert U - 3*E >= sum((M-m)*(M*m+1) for m in ms)
    assert (3*E == U) == classified(A, B, M, plus, minus)
    return int(3*E == U)


def finite(k, h, xor=False):
    if xor:
        plus = minus = lambda x, y: x ^ y
    else:
        plus = lambda x, y: (x + y) % h
        minus = lambda x, y: (x - y) % h
    grid = list(product(range(k), range(h)))
    sets = [record(tuple(p for i, p in enumerate(grid) if mask >> i & 1))
            for mask in range(1, 1 << len(grid))]
    count = eq = 0
    for A, B in combinations_with_replacement(sets, 2):
        eq += check(A, B, plus, minus)
        count += 1
    print("phase rows", k, "kernel size", h, "xor", xor,
          "unordered pairs", count, "equalities", eq)


def sharp():
    count = 0
    for M in range(1, 13):
        add = lambda x, y: (x+y) % M
        sub = lambda x, y: (x-y) % M
        for q, p in combinations_with_replacement(range(1, 13), 2):
            A = record(tuple(product(range(q), range(M))))
            B = record(tuple(product(range(p), range(M))))
            assert check(A, B, add, sub)
            count += 1
    print("full subgroup-progression examples", count)


if __name__ == "__main__":
    assert __debug__, "do not use -O"
    finite(3, 3)
    finite(2, 4)
    finite(2, 4, True)
    sharp()
