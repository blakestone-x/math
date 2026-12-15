#!/usr/bin/env python3
"""Exact supplemental finite tests for 3143; Python 3.9+."""
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import accumulate, combinations
from math import lcm

assert __debug__, "Run with assertions enabled"
seen = Counter()


def sign(t):
    return (t > 0)-(t < 0)


@cache
def V(S, d):
    # A single pick may leave the same player still behind.
    if not S:
        return -int(d != 0)
    return max(actions(S, d))


def actions(S, d):
    for i, x in enumerate(S):
        rest = S[:i]+S[i+1:]
        yield -V(rest, x-d) if x >= d else V(rest, d-x)


@cache
def turn(S, d):
    # A whole turn ends on equality or an overtake. A chosen subset
    # can be played iff its sum first reaches d on its largest member.
    if d >= sum(S):
        return sign(sum(S)-d)
    best = -1
    for n in range(1, (len(S) if d else 1)+1):
        for T in combinations(S, n):
            if d and not sum(T)-max(T) < d <= sum(T):
                continue
            R = tuple(y for y in S if y not in T)
            best = max(best, -turn(R, sum(T)-d))
    return best


def prefix(S):
    # Return None exactly when (P) fails somewhere in S.
    assert S and len(S) % 2 == 0
    f = 0
    w = None
    pivot = False
    relaxed = False
    for i in range(0, len(S), 2):
        if i and S[i]-S[i-1] <= f:
            if pivot:
                return None
            relaxed = True
        g = S[i+1]-S[i]
        pivot = g >= f
        if pivot:
            w = S[i+1]
        f = abs(f-g)
    return f, w, relaxed


def predict(S, d):
    F, w, _ = prefix(S[:-2])
    A, M = S[-2:]
    g, b = M-A, A-w
    val = sign(abs(g-F)-d) if d < g+b else sign(g+F-d)
    moves = dict.fromkeys(S, -1)
    moves[w] = sign(F-g-d)
    if d >= b:
        moves[A] = moves[w]
    if d <= g:
        moves[M] = sign(g-F-d)
    elif d >= g+b:
        moves[M] = sign(F+g-d)
    assert max(moves.values()) == val
    return val, tuple(moves[x] for x in S)


def compare(S, d, mode, independently=False):
    want, rows = predict(S, d)
    got = tuple(actions(S, d))
    assert rows == got and max(got) == want, (S, d, rows, got, want)
    seen[mode+" positions"] += 1
    seen[mode+" action values"] += len(S)
    if independently:
        # In both height ranges every first pick completes its turn.
        assert min(S) >= d
        direct = tuple(-turn(S[:i]+S[i+1:], x-d) for i, x in enumerate(S))
        assert direct == got
        seen["whole-turn action values"] += len(S)
    F, w, _ = prefix(S[:-2])
    b = S[-2]-w
    g = S[-1]-S[-2]
    if b <= F and d == g+F:
        assert want == 0 and sign(abs(g-F)-d) == -1
        seen["first failure equality" if b == F else "first failure strict"] += 1
    if b <= F and g+b <= d < g+F:
        seen["upper interval strict win"] += 1
    if b <= F and d == b:
        seen["lower endpoint test"] += 1
    if prefix(S) and prefix(S)[2]:
        seen["relaxed but not old"] += 1
    if prefix(S) and len(S) >= 6:
        gprev = S[-3]-S[-4]
        Fprev = prefix(S[:-4])[0]
        if g <= F and g+2*(S[-2]-S[-3])+gprev <= Fprev and d <= F-g:
            seen["old crossed-low proof insufficient"] += 1


def shapes(D, L):
    for k in range(2, D, 2):
        for C in combinations(range(L+1, L+D), k):
            yield (L,)+C+(L+D,)


def uniform():
    # Every even shape of span 3..12 passing (P) up to the
    # penultimate pair, every deficit 0..L at L=2D-1.
    for D in range(3, 13):
        L = 2*D-1
        for S in shapes(D, L):
            if not prefix(S[:-2]):
                continue
            for d in range(L+1):
                compare(S, d, "uniform")
            seen["uniform boards"] += 1
        V.cache_clear()


def grouped():
    # The same shape test, at exact grouping height, span 3..8.
    for D in range(3, 9):
        for S in shapes(D, 0):
            if not prefix(S[:-2]):
                continue
            r = len(S)//2
            W = sum(S[r+1:])-sum(S[1:r])
            for d in range(D+2):
                L = d+W
                assert L > 0
                compare(tuple(x+L for x in S), d, "grouped", True)
                if L < 2*D-1:
                    seen["below uniform"] += 1
        V.cache_clear()
        turn.cache_clear()


def tails():
    # Every shape ending at both endpoints with span 4..10,
    # every 0<d<T meeting section 4, excluding q=1 (no tail).
    for D in range(4, 11):
        L = 2*D-1
        for k in range(3, D):
            for C in combinations(range(L+1, L+D), k):
                S = (L,)+C+(L+D,)
                n = len(S)
                B = tuple(accumulate(S))
                for q in range(2, n-2):
                    if (n-q) % 2 == 0:
                        continue
                    P = S[:n-q+1]
                    if not prefix(P[:-2]):
                        continue
                    c = sum(S[n-q+1:])
                    for d in range(c+1, B[q-1]+1):
                        d0 = d-c
                        assert d > B[q-2] and d < sum(S)
                        assert V(S, d) == V(P, d0) == predict(P, d0)[0]
                        seen["forced-length queries"] += 1
                        if not prefix(P):
                            seen["forced-length first failure"] += 1
                        K = sum(P[1::2])-sum(P[::2])-d0
                        if K >= 4:
                            seen["forced-length K at least four"] += 1
        V.cache_clear()


def examples():
    # A failed prefix whose final profile is nevertheless restored.
    S = (17, 19, 20, 21, 25, 26)
    assert not prefix(S[:-2])
    assert V(S[:-2], 3) == turn(S[:-2], 3) == 0
    for d in range(18):
        got = tuple(actions(S, d))
        alt = tuple(-turn(S[:i]+S[i+1:], x-d) for i, x in enumerate(S))
        want = tuple(0 if d == 0 and x in (19, 26) else -1 for x in S)
        assert got == want == alt
        seen["restoration action values"] += len(S)
    # Large dropped thresholds and exact equalities; all integer d.
    for gaps in ((8, 9, 2, 1, 1), (20, 21, 1, 1, 1),
                 (8, 9, 2, 1, 6), (10, 11, 3, 1, 2, 1, 1, 1, 4),
                 (5, 6, 5, 1, 8, 8, 3), (5, 6, 5, 1, 8, 2, 3)):
        L = 2*sum(gaps)-1
        S = tuple(accumulate(gaps, initial=L))
        for d in range(L+1):
            compare(S, d, "irregular")
        V.cache_clear()
    # Two rational examples straddling the new top intervals.
    for gaps in (("11/6", "1/3", "1/2"), ("9/5", "9/5", "3/4")):
        R = tuple(accumulate(map(Fraction, gaps), initial=Fraction(11)))
        F, w, _ = prefix(R[:-2])
        b, g = R[-2]-w, R[-1]-R[-2]
        for d in sorted({0, b, g, g+b, g+F, (g+b+g+F)/2, g+F+Fraction(1, 11)}):
            c = lcm(*(x.denominator for x in R+(d,)))
            S = tuple(int(x*c) for x in R)
            compare(S, int(d*c), "rational", True)
    V.cache_clear()
    turn.cache_clear()


if __name__ == "__main__":
    uniform()
    grouped()
    tails()
    examples()
    for k in sorted(seen):
        print(k, seen[k])
    assert all(seen[k] for k in ("first failure equality", "first failure strict",
        "upper interval strict win", "lower endpoint test", "below uniform",
        "relaxed but not old", "old crossed-low proof insufficient",
        "forced-length K at least four", "forced-length first failure"))
    print("PASS: finite evidence, not a proof of the initial draw conjecture")
