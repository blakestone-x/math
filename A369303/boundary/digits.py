"""Scores over strings and exact counts in terminal intervals."""
from functools import cache


def join(left, right):
    a, p, s, h = left
    A, P, S, H = right
    return a+A, max(p, a+P), max(S, s+A), max(h, H, s+P)


def leaf(a):
    return (a,)+(max(0, a),)*3


@cache
def score(m, d, I, k, prev=0, matched=False):
    """Empty pieces allowed. Prev is the actual last prefix digit."""
    if m == 0:
        if len(I)==9:
            return leaf(9-10*matched)
        return leaf(10000*((prev in I)-matched)+k*len(I))
    v = leaf(0)
    for a in range(10):
        flag = matched or (prev in I and a==d)
        v = join(v, score(m-1, d, I, k, a, flag))
    return v


ALL = tuple(range(1, 10))


@cache
def tail_count(m, d, no, prev=9):
    """Bare suffixes with m free digits, optionally excluding digit no."""
    if not m:
        return 1
    return sum(tail_count(m-1, d, no, a) for a in range(10)
               if a != no and not (a==d and prev))


def bare_last(d, L, no=-1, m=25):
    """Count bare integers in [B-L,B) with fixed nonzero prefix ending 9."""
    assert 1 <= L <= 10**m and 1 <= d <= 7
    word = str(10**m-L).zfill(m)
    prev = 9
    n = 0
    for j, digit in enumerate(map(int, word)):
        for a in range(digit+1, 10):
            if a != no and not (a==d and prev):
                n += tail_count(m-1-j, d, no, a)
        if digit == no or (digit==d and prev):
            return n
        prev = digit
    return n+1


def barrier(d):
    """Last band protected by the singleton budget in the manuscript."""
    sum_, pre, suf, best = score(25, d, ALL, 0, 9)
    assert suf > 30
    # Earlier singleton choices through the band leave at most w/10+2.
    # For the w that achieves suf we use floor(w/10).
    cap = (suf-1)//10 - 2
    lo, hi = 1, 10**25
    while lo < hi:
        m = (lo+hi+1)//2
        if bare_last(d, m) <= cap:
            lo = m
        else:
            hi = m-1
    L = lo
    assert bare_last(d, L) == cap and bare_last(d, L+1) == cap+1
    assert suf > 10*cap+20
    return sum_, pre, suf, best, L, cap, bare_last(d, L, d+1)
