#!/usr/bin/env python3
"""Exact finite diagnostics for the analytic wrap decoder and deficit signs."""

def pair(x, y):
    assert x != y
    return tuple(sorted((x, y)))

def advance(x, y, mask, size, flip=0):
    for i in range(size):
        step = ((mask >> i) & 1) ^ flip
        if step:
            y += 1
        else:
            x += 1
    return x, y

def check_two_blocks():
    counts = [0, 0, 0]
    for a in range(2, 15):
        for b in range(15-a):
            for first in range(1, (1 << a)-1):
                flip = (first >> (a-1)) & 1
                z, r = advance(0, 100, first, a-1, flip)
                w = z+1
                n, s = w+1, r+1
                assert z < w < n < r < s
                assert len({0, 100, w, r}) == 4
                assert advance(0, 100, first, a, flip) == (w, r)
                for other in range(1 << b):
                    b1, b2 = advance(n, s, other, b)
                    current = {pair(w, s), pair(r, n)}
                    other_wrap = {pair(b1, 0), pair(b2, 100)}
                    ordinary = {pair(w, n), pair(r, s), pair(w, z)}
                    assert not ordinary & (current | other_wrap)
                    if not b:
                        assert (b1, b2) == (n, s)
                        counts[0] += 1
                    elif other in (0, (1 << b)-1):
                        counts[1] += 1
                    else:
                        counts[2] += 1
    assert counts == [32738, 65112, 262632]
    return counts

def check_ledger():
    vacant = [(j,d) for j in range(3) for d in range(3) if (j,d) != (2,0)]
    assert max(j-d for j,d in vacant) == 1
    no_cut_cases = 0
    for first in vacant:
        for second in vacant:
            for beta in (1,2):
                for deficit in range(4):
                    excess = sum(j-d for j,d in (first,second))-beta-deficit
                    if excess > 0:
                        assert beta == 1 and deficit == 0 and excess == 1
                        assert all(j-d == 1 for j,d in (first,second))
                        no_cut_cases += 1
    assert no_cut_cases == 4
    multiedge_aggregate_cases = 0
    for h in range(2,20):
        for q in range(h+1):
            for score in range(-2*(h-q), h-q+1):
                for deficit in range(4):
                    assert score + q - h - deficit <= 0
                    multiedge_aggregate_cases += 1
    return no_cut_cases, multiedge_aggregate_cases

counts = check_two_blocks()
print("Two-block wrap diagnostics (K2, larger star, nonstar):", *counts)
print("Total terminal word diagnostics:", sum(counts))
no_cut_cases, multiedge_aggregate_cases = check_ledger()
print("Rich no-cut local score patterns, after excluding F2:", no_cut_cases)
print("All-multiedge bounded aggregate diagnostics:", multiedge_aggregate_cases)
print("These finite diagnostics accompany the all-order analytic proof.")
