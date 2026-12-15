#!/usr/bin/env python3
"""Exact supplemental checks for 3155. Python 3.9+; no external packages."""
from collections import Counter
from functools import cache
from itertools import accumulate, combinations, product

assert __debug__, "Run without -O"
seen = Counter()


def sign(d):
    return (d > 0)-(d < 0)


def drop(S, x):
    return tuple(y for y in S if y != x)


def move(S, d, x):
    R = drop(S, x)
    return -play(R, x-d) if x >= d else play(R, d-x)


@cache
def play(S, d):
    # Direct single-pick Catch-Up, not the folded or interval recurrence.
    if not S:
        return -int(d > 0)
    return max(move(S, d, x) for x in S)


@cache
def turns(S, d):
    # Independent exhaustive turn generation; a chosen set can be ordered
    # legally by taking its largest last iff the sum without it is short.
    if sum(S) <= d:
        return sign(sum(S)-d)
    best = -1
    for k in range(1, len(S)+1 if d else 2):
        for T in combinations(S, k):
            if d and not (sum(T)-T[-1] < d <= sum(T)):
                continue
            R = tuple(x for x in S if x not in T)
            best = max(best, -turns(R, sum(T)-d))
    return best


def rule(B):
    gaps = tuple(y-x for x, y in zip(B, B[1:]))
    if len(B) == 3:
        h, b = gaps
        return (B[-1]+h, "triple") if b > h else (None, "failed")
    h, b, g, c = gaps
    if b > h and c > g-h:
        return B[-1]+abs(h-g), "folded"
    if h >= b+2*g and 2*c <= h+b-g and b+2*g+c > h and b+2*c > h:
        return B[-1]+h+g, "summed"
    return None, "failed"


def profile(gaps, both=False):
    # Whole odd response window; endpoints extend one beyond the
    # upper and lower Γ barriers. The literal deficit is B[-1]-t.
    B = tuple(accumulate(gaps, initial=6*sum(gaps)))
    X = B[-1]
    H = sum(gaps[::2])
    a, tag = rule(B)
    seen[tag+" modules"] += 1
    odd = {}
    for t in range(-H-1, H+2):
        v = X-t
        odd[v] = play(B, v)
        seen["literal isolated values"] += 1
        if both:
            assert turns(B, v) == odd[v]
            seen["whole-turn isolated"] += 1
        if len(B) == 5 and gaps[0] >= gaps[1]+2*gaps[2] and 0 <= t <= H:
            check_table(B, gaps, t)
    # A threshold would have its zero inside the tested window:
    # the two strict endpoints have opposite signs.
    assert odd[X-H-1] == 1 and odd[X+H+1] == -1
    candidates = [v for v in odd if all(sign(v-u) == r for u, r in odd.items())]
    assert candidates == ([] if a is None else [a]), (B, candidates, a, odd)
    play.cache_clear()
    turns.cache_clear()


def check_table(B, gaps, t):
    p, z, A, M, X = B
    h, b, g, c = gaps
    v = X-t
    U, L0, R, S = h-g, g+2*c-h, b+g+c, b+g+2*c
    target = (t <= b or L0 < t < R or U < t < c or max(U, L0) < t < S)
    assert (play(B, v) == 1) == target, (B, t)
    seen["four-window parameters"] += 1
    for x in B:
        if x >= v:
            assert (move(B, v, x) == 1) == (x == M and max(U, L0) < t < S)
            seen["passing actions"] += 1
    for x, y in combinations(B, 2):
        if x >= v:
            continue
        assert y >= v-x  # second pick passes
        win = move(drop(B, x), v-x, y) == 1
        expected = {(z, A): t > L0, (z, M): L0 < t <= b+c, (z, X): t <= b,
                    (A, M): L0 < t <= c-b, (A, X): False, (M, X): t > U}
        assert win == expected.get((x, y), False), (gaps, t, x-p, y-p)
        seen["two-pick actions"] += 1


def rewrites(S):
    out = []
    for n in (3, 5):
        if n > len(S):
            continue
        a = rule(S[:n])[0]
        if a is not None and (n == len(S) or a < S[n]):
            out.append((a,)+S[n:])
    return out


@cache
def terminals(S):
    children = rewrites(S)
    if not children:
        return frozenset((S,))
    if len(children) > 1:
        seen["two legal reductions"] += 1
    result = frozenset(T for child in children for T in terminals(child))
    assert len(result) == 1, (S, result)
    return result


def literal_context(B, T, deficits, alt=False):
    a = rule(B)[0]
    assert a is not None and (not T or a < T[0])
    S, R = B+T, (a,)+T
    L, D = S[0], S[-1]-S[0]
    assert L >= 2*D-1
    even = not len(S) % 2
    for d in deficits:
        assert d <= (L if even else 2*L)
        assert play(S, d) == play(R, d), (S, R, d)
        seen["context values"] += 1
        if alt:
            assert turns(S, d) == play(S, d) and turns(R, d) == play(R, d)
            seen["whole-turn context"] += 1
        if even or d >= D:
            for y in T:
                assert move(S, d, y) == move(R, d, y)
                seen["context tail actions"] += 1
            if even:
                assert all(move(S, d, x) == -1 for x in B)
            elif T:
                assert max(move(S, d, y) for y in T) == play(S, d)


def nested(scales, tail):
    base = 250
    x = base
    S = (x,)
    for s in scales:
        S += (x+4*s, x+5*s, x+6*s, x+8*s)
        x += 13*s
    T = tuple(x+i for i in tail)
    S += T
    R = (x,)+T
    assert base >= 2*(S[-1]-base)-1
    # Additional steps inside R could be allowed, hence compare terminals.
    assert terminals(S) == terminals(R)
    even = len(S) % 2 == 0
    for d in ((0, 1, 2, 5) if even else (0, x-1, x, x+1)):
        assert play(S, d) == play(R, d)
        seen["nested values"] += 1
        if even or d >= S[-1]-S[0]:
            for y in T:
                assert move(S, d, y) == move(R, d, y)
                seen["nested tail actions"] += 1
            if even:
                assert all(move(S, d, y) == -1 for y in S if y not in T)
    play.cache_clear()


if __name__ == "__main__":
    for h, b in product(range(1, 8), repeat=2):
        profile((h, b), True)
    for h in range(1, 13):
        for b, g, c in product(range(1, 7), repeat=3):
            profile((h, b, g, c), max(h, b, g, c) <= 3)
    # Every subset of offsets 0..13 containing both endpoints.
    for k in range(13):
        for interior in combinations(range(1, 13), k):
            terminals((1,)+tuple(1+x for x in interior)+(14,))
            seen["normal forms"] += 1
    for gaps in ((4, 1, 1, 2), (7, 2, 2, 3), (5, 2, 1, 2),
                 (1, 3, 3, 3), (5, 6, 2, 1), (2, 3, 2, 1)):
        B = tuple(accumulate(gaps, initial=60))
        a, tag = rule(B)
        assert a is not None
        for tail in ((1,), (1, 2), (1, 2, 4), (1, 2, 3, 5)):
            literal_context(B, tuple(a+x for x in tail),
                            range(61 if len(tail) % 2 else 121),
                            alt=(len(tail) <= 2))
        play.cache_clear()
        turns.cache_clear()
    nested((1, 1), ())
    nested((1, 2), (1,))
    nested((2, 1), (1, 2))
    nested((1, 1, 1), ())
    for key in sorted(seen):
        print(key, seen[key])
    assert all(seen[x] for x in ("two legal reductions", "summed modules",
                "folded modules", "failed modules", "nested tail actions"))
    print("PASS: finite checks supplement the classification")
