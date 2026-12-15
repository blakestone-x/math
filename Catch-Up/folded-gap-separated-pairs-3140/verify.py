#!/usr/bin/env python3
"""Finite, exact checks of 3140. Python 3.9+, no nonstandard libraries."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import accumulate, combinations
from math import lcm

assert __debug__, "Do not disable assertions"
counts = Counter()


def sgn(v):
    return int(v > 0) - int(v < 0)


def omit(S, i):
    return S[:i] + S[i+1:]


def pick(S, i, d):
    x = S[i]
    if x >= d:
        return -value(omit(S, i), x-d)
    return value(omit(S, i), d-x)


@lru_cache(None)
def value(S, d):
    # Exhaustion short can equivalently be played out to the end.
    if not S:
        return -int(d > 0)
    return max(pick(S, i, d) for i in range(len(S)))


@lru_cache(None)
def whole(S, d):
    # Independent move generation by entire turns.
    T = sum(S)
    if d >= T:
        return sgn(T-d)
    best = -1
    for k in range(1, len(S)+1 if d else 2):
        for W in combinations(S, k):
            t = sum(W)
            if d and not (t-W[-1] < d <= t):
                continue
            # With d=0 the loop includes only singletons.
            R = tuple(x for x in S if x not in W)
            best = max(best, -whole(R, t-d))
            if best == 1:
                return 1
    return best


def fold(S):
    assert len(S) % 2 == 0
    f = [0]
    pivots = []
    for i in range(0, len(S), 2):
        if i and S[i]-S[i-1] <= f[-1]:
            return None
        g = S[i+1]-S[i]
        if g >= f[-1]:
            pivots.append(S[i+1])
        f.append(abs(g-f[-1]))
    return f, pivots


def check_openers(S, d, tag, both=False):
    L = S[0]
    D = S[-1]-L
    r = len(S)//2
    W = sum(S[r+1:])-sum(S[1:r])
    assert 0 <= d <= L and (L >= 2*D-1 or L >= d+W)
    fs, ps = fold(S)
    f = fs[-1]
    assert (f-sum(S)) % 2 == 0
    expected = set() if d > f else set(ps[-1:] if f else ps[-2:])
    assert len(expected) == (0 if d > f else 1 if f else 2)
    for i, x in enumerate(S):
        actual = pick(S, i, d)
        target = sgn(f-d) if x in expected else -1
        assert actual == target, (tag, S, d, x, actual, target)
        counts[tag+" picks"] += 1
    assert value(S, d) == sgn(f-d)
    if both:
        assert whole(S, d) == value(S, d)
        counts["whole-turn comparisons"] += 1
    counts[tag+" queries"] += 1
    if L < 2*D-1:
        counts["grouping only"] += 1
    if L < d+W:
        counts["uniform only"] += 1
    if f == d == 0:
        counts["two drawing choices"] += 1
    if f >= d and ps[-1] != S[-1]:
        counts["unique lower pivot"] += 1


def arbitrary(S, d):
    n = len(S)
    T = sum(S)
    if d >= T:
        return "terminal", sgn(T-d)
    if not d:
        if n % 2:
            return "zero odd", 1
        a = fold(S)
        if not a:
            return None
        return "zero even", sgn(a[0][-1])
    q = next(i for i, x in enumerate(accumulate(S), 1) if x >= d)
    if (n-q) % 2 == 0:
        return "even remainder", 1
    m = n-q+1
    a = fold(S[:m])
    if not a:
        return None
    f, w = a[0][-1], a[1][-1]
    E = sum(S[m:])-d
    if E < 0:
        return "negative", sgn(f+E)
    if E > f:
        return "above", 1
    if not f:
        return "zero boundary", 0
    if S[-1] > w+E:
        # Actual proposed q-1 picks followed by the held-out maximum.
        complement = (w,) + S[m:-1]
        assert len(complement) == q-1 and sum(complement) < d
        U = tuple(x for x in S if x not in complement)
        assert U[-1] == S[-1]
        assert pick(U, len(U)-1, d-sum(complement)) == 1
        counts["swapped lower pivot" if w < S[m-1] else "swapped last"] += 1
        return "overhang", 1
    return "no overhang", sgn(E-f)


def all_shapes():
    cases = Counter()
    for D in range(1, 11):
        L = 2*D-1
        for k in range(D):
            for C in combinations(range(L+1, L+D), k):
                S = (L,)+C+(L+D,)
                for d in range(sum(S)+2):
                    q = arbitrary(S, d)
                    if q is None:
                        continue
                    case, expected = q
                    actual = value(S, d)
                    assert actual == expected, ("B", S, d, q, actual)
                    cases[case] += 1
                if len(S) % 2 == 0 and fold(S):
                    for d in range(L+1):
                        check_openers(S, d, "uniform")
        value.cache_clear()
    print("B exhaustive integer queries", sum(cases.values()))
    for key in sorted(cases):
        print("  "+key, cases[key])
    assert all(cases[x] for x in ("overhang", "no overhang", "zero boundary"))
    for x in (1, 2, 9):
        for d in range(x+2):
            assert value((x,), d) == arbitrary((x,), d)[1]
    assert value((5, 6, 7, 8), 2) == whole((5, 6, 7, 8), 2) == 0
    assert not fold((5, 6, 7, 8))


def grouping():
    # All separated even shapes through span 9, at exact grouping
    # height unless d+W* is zero. Independent whole-turn traversal.
    for D in range(1, 10):
        for k in range(0, D, 2):
            for C in combinations(range(1, D), k):
                shape = (0,)+C+(D,)
                if not fold(shape):
                    continue
                r = len(shape)//2
                W = sum(shape[r+1:])-sum(shape[1:r])
                for d in range(D+2):
                    L = max(1, d+W)
                    S = tuple(L+x for x in shape)
                    check_openers(S, d, "grouping", True)
            value.cache_clear()
            whole.cache_clear()


def examples():
    S = tuple(95+x for x in (0, 5, 11, 13, 17, 20, 21, 29, 38, 41, 47, 48))
    assert fold(S) == ([0, 5, 3, 0, 8, 5, 4], [100, 115, 124])
    for d in (0, 3, 4, 5, 95):
        check_openers(S, d, "six pairs")
    value.cache_clear()
    # Nonintegral widths, separators and deficits. Rational input
    # is scaled to a common denominator before the literal replay.
    gaps = tuple(map(Fraction, ("1/2", "8/15", "4/3", "13/15",
                                "5/6", "1/30", "1/5")))
    R = tuple(accumulate(gaps, initial=Fraction(9)))
    assert fold(R)[0][-1] == Fraction(1, 5)
    for d in map(Fraction, ("0", "1/11", "11/60", "1/5", "13/60", "22/3")):
        m = lcm(*(x.denominator for x in R+(d,)))
        S = tuple(int(x*m) for x in R)
        check_openers(S, int(d*m), "rational", True)
        value.cache_clear()
        whole.cache_clear()


def subsets(S):
    for k in range(len(S)+1):
        yield from combinations(S, k)


def bounds(S, extras):
    # Evaluate all three guarantees using the original legal game,
    # not the proof strategies or a translated-kernel implementation.
    fs, _ = fold(S)
    r = len(S)//2
    ambient = S+extras
    D = ambient[-1]-ambient[0]
    B = 10*(len(ambient)+1)*(ambient[-1]+1)

    def play(U, param, odd):
        assert len(U) % 2 == odd
        shift = tuple(sorted(x+B for x in U))
        if odd:
            assert B+param > 0
            assert max(abs(param-x) for x in U)+len(U)*D < B
        else:
            assert 0 <= param and param+len(U)*D < B
        return value(shift, B+param if odd else param)

    for k in range(r+1):
        P = S[:2*k]
        for J in subsets(tuple(range(k, r))):
            reserve = tuple(v for j in J for v in S[2*j:2*j+2])
            H = sum(S[2*j+1]-S[2*j] for j in J)
            available = tuple(v for v in ambient if v not in reserve)
            for C in combinations(available, 2*k):
                delta = sum(C)-sum(P)
                for extra in (0, 1, 3):
                    u = delta+fs[k]+H+extra
                    assert play(C+reserve, u, False) <= -int(extra > 0)
                    counts["even strict" if extra else "even equality"] += 1
            if not k:
                continue
            M = P[-1]
            g = M-P[-2]
            odd = P[:-1]+reserve
            cut = fs[k]+H
            for t in sorted({cut, cut+1, cut+3, max(cut, g+fs[k-1])}):
                assert play(odd, M-t, True) >= int(t > cut)
                counts["odd strict" if t > cut else "odd equality"] += 1
                if t == g+fs[k-1] and t > cut and not H:
                    counts["strict preemption boundary"] += 1
            if g >= fs[k-1]:
                for e in range(H-fs[k], fs[k]-H+1):
                    assert play(odd, M-e, True) <= -int(e < fs[k]-H)
                    counts["attack strict" if e < fs[k]-H else "attack equality"] += 1
                    if e < 0:
                        counts["negative signed attacks"] += 1
    value.cache_clear()


if __name__ == "__main__":
    all_shapes()
    grouping()
    examples()
    bounds((1, 6, 12, 14, 18, 21, 22, 23), (24, 29))
    bounds((2, 4, 7, 8, 11, 17, 23, 24, 30, 32), (33,))
    bounds((1, 2, 4, 5, 6, 7, 9, 10), (11, 12))
    for key in sorted(counts):
        print(key, counts[key])
    assert all(counts[key] for key in ("negative signed attacks", "grouping only",
               "uniform only", "strict preemption boundary", "swapped lower pivot"))
    print("PASS: finite checks only; no initial-segment claim")
