#!/usr/bin/env python3
"""Exact finite tests for 3150 (Python 3.9+). No external dependencies."""
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations
from math import lcm

assert __debug__, "Run without -O"
counts = Counter()


def sg(t):
    return (t > 0)-(t < 0)


def drop(S, x):
    return tuple(t for t in S if t != x)


def first(S, d, x):
    if x >= d:
        return -literal(drop(S, x), x-d)
    return literal(drop(S, x), d-x)


@cache
def literal(S, d):
    """Per-pick minimax, with continuation on exactly the short picks."""
    if not S:
        return -int(d > 0)
    return max(first(S, d, x) for x in S)


@cache
def entire(S, d):
    """Independent enumeration of sets playable in one complete turn."""
    if d >= sum(S):
        return sg(sum(S)-d)
    values = []
    for n in range(1, (len(S) if d else 1)+1):
        for W in combinations(S, n):
            if d and not sum(W)-W[-1] < d <= sum(W):
                continue
            vals = tuple(x for x in S if x not in W)
            values.append(-entire(vals, sum(W)-d))
    return max(values)


def independent(S, d):
    assert literal(S, d) == entire(S, d)
    for x in S:
        after = drop(S, x)
        if x >= d:
            best = -entire(after, x-d)
        else:
            # This player must finish the turn after the specified short pick.
            best = entire(after, d-x)
        assert first(S, d, x) == best
        counts["whole-turn fixed choices"] += 1


def summary(B):
    assert len(B) % 2 and tuple(sorted(set(B))) == B
    F = 0
    last = None
    for i in range(0, len(B)-1, 2):
        if last is not None and B[i]-last <= F:
            return None
        g = B[i+1]-B[i]
        if g >= F:
            last = B[i+1]
        F = abs(F-g)
    if last is not None and B[-1]-last <= F:
        return None
    return B[-1]+F


def compare(B, T, d, tag, action=True, alt=False):
    a = summary(B)
    assert a is not None and (not T or a < T[0])
    S, R = B+T, (a,)+T
    V, U = literal(S, d), literal(R, d)
    assert V == U, (tag, B, T, d, V, U)
    counts[tag+" values"] += 1
    if alt:
        independent(S, d)
        independent(R, d)
    if not action:
        return
    if not T:
        assert V == sg(a-d)
        counts["isolated comparisons"] += 1
        return
    for x in T:
        assert first(S, d, x) == first(R, d, x), (tag, B, T, d, x)
        counts[tag+" tail choices"] += 1
    assert max(first(S, d, x) for x in T) == V
    if len(T) % 2:
        for x in B:
            assert first(S, d, x) == -1
            counts["even low refutations"] += 1
        assert first(R, d, a) == -1
    elif d <= a:
        assert first(S, d, T[-1]) == 1
        counts["odd maximum wins"] += 1


def exchange(B, T, d):
    """Check the actual delayed-choice branches on high translates."""
    assert len(T) >= 2 and len(T) % 2 == 0 and d > summary(B)
    S = B+T
    for x in B:
        C = drop(B, x)
        after = C+T
        for z in C:
            assert first(after, d-x, z) == -1
            counts["two low refutations"] += 1
        for y in T:
            first_low = first(after, d-x, y)
            if y < d:
                assert first_low == first(drop(S, y), d-y, x)
                counts["two short alternatives"] += 1
                continue
            assert first(S, d, y) >= first_low
            for z in T:
                if z == y:
                    continue
                R = drop(drop(T, y), z)
                h = d+z-y-x
                # Original player X after x,y,z. Nonnegative h belongs to X.
                before = literal(C+R, h) if h >= 0 else -literal(C+R, -h)
                assert z >= y-d  # even-node response passes
                new_d = z-(y-d)
                assert new_d == x+h
                if h:
                    assert first(B+R, new_d, x) == before
                    counts["nonzero delayed matches"] += 1
                else:
                    if R:
                        assert first(B+R, new_d, R[-1]) == 1
                        counts["tie with remaining tail"] += 1
                    elif x == summary(B):
                        assert literal(B, new_d) == before == 0
                        counts["empty-tail draw repair"] += 1
                    else:
                        assert literal(B, new_d) == 1
                        counts["empty-tail win repair"] += 1


def splits(D, L):
    # Every board with endpoints L,L+D, every eligible odd prefix >=3.
    for n in range(1, D):
        for C in combinations(range(L+1, L+D), n):
            S = (L,)+C+(L+D,)
            for m in range(3, len(S)+1, 2):
                B, T = S[:m], S[m:]
                a = summary(B)
                if a is not None and (not T or a < T[0]):
                    yield B, T


def sweep():
    for D in range(2, 12):
        L = 2*D-1
        for B, T in splits(D, L):
            counts["uniform splits"] += 1
            if summary(B) == B[-1]:
                counts["neutral splits"] += 1
            odd = not len(T) % 2
            for d in range((2*L if odd else L)+1):
                action = not odd or d >= D
                compare(B, T, d, "uniform" if action else "value only",
                        action, D <= 7 and d in (0, D, L, 2*L))
            if T and not odd:
                # Both board sizes satisfy the full-grouping bound.
                def W(U):
                    k = len(U)//2
                    return sum(U[k+1:])-sum(U[1:k])
                a = summary(B)
                margin = min(B[0]-W(B+T), a-W((a,)+T))
                for d in (0, D//2, D):
                    shift = d-margin
                    B1 = tuple(x+shift for x in B)
                    T1 = tuple(x+shift for x in T)
                    assert min(B1) > 0
                    compare(B1, T1, d, "grouping")
                    if B1[0] < 2*D-1:
                        counts["grouping below uniform"] += 1
        literal.cache_clear()
        entire.cache_clear()
        # A common large translate realizes signed odd parameters
        # v=-2,...,D+3 on shape offsets in [0,D].
        high = (D+3)*(D+4)
        for B, T in splits(D, high):
            if len(T) % 2:
                continue
            for v in range(-2, D+4):
                compare(B, T, high+v, "translated odd")
                if T and high+v > summary(B):
                    exchange(B, T, high+v)
                    exchange((summary(B),), T, high+v)
        literal.cache_clear()


def examples():
    B, T = (11, 12, 14), (16, 17)
    S = B+T
    R = (15,)+T
    for d in (3, 15):
        independent(S, d)
        independent(R, d)
        assert literal(S, d) == literal(R, d) == 1
    assert (first(S, 3, 17), first(R, 3, 17)) == (-1, 1)
    assert tuple(first(S, 15, x) for x in B) == (-1, 1, -1)
    assert first(R, 15, 15) == -1
    # Widths 8,2,1 with a nonpivot separating gap below threshold;
    # a longer tail including consecutive labels. Use sufficient height.
    B = (100, 108, 117, 119, 120, 121, 123)
    assert summary(B) == 128
    for T in ((129, 130, 131, 132), (129, 130, 131, 132, 133)):
        for d in ((60, 123, 128, 129, 130, 150) if len(T) == 4 else (0, 1, 5, 100)):
            compare(B, T, d, "long")
    # Exact rational data: no floating-point comparisons.
    B = tuple(map(Fraction, ("11", "23/2", "49/4")))
    T = tuple(map(Fraction, ("13", "133/10", "27/2", "43/3")))
    for d in map(Fraction, ("7", "49/4", "51/4", "1531/120", "13", "43/3")):
        scale = lcm(*(x.denominator for x in B+T+(d,)))
        compare(tuple(int(scale*x) for x in B), tuple(int(scale*x) for x in T),
                int(scale*d), "rational", alt=True)


if __name__ == "__main__":
    sweep()
    examples()
    for key in sorted(counts):
        print(key, counts[key])
    for k in ("tie with remaining tail", "empty-tail draw repair", "empty-tail win repair",
              "neutral splits", "grouping below uniform", "two low refutations"):
        assert counts[k] > 0, k
    print("PASS: literal checked examples and finite families only")
