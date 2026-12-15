#!/usr/bin/env python3
"""Exact integer deductions only; no geometric or attainability test."""

from itertools import product
from math import comb

rows = set()
pre_edge_cut = 0
raw_13_caps = {}
for n in (25, 26):
    raw_13_caps[n] = 8 + 12 * (n + 1) - comb(n, 2)
    assert raw_13_caps[n] > 0
    for h in range(2, n // 2 + 1):
        for R, beta, u, a, q in product(
            range(8, n - 1), range(1, h + 1), range(n),
            range(8, 24), range(h + 1)
        ):
            if a < R + 2 * h + beta + u - 3:
                continue
            if n == 25 and a - h > comb(n, 2) - 11 * (n + 1):
                continue
            if h == 2:
                other = a - u - R
                if not ((beta == 1 and other == 2)
                        or (beta == 2 and 3 <= other <= R)):
                    continue
            cuts = (0,) if q == 0 else range(2 * q, 23 - a)
            for c in cuts:
                # Matching at the actual cut-polygon equality.
                if q and a + c == 22 and c % 2:
                    continue
                if q and a + c == 22:
                    components = (c // 2,)
                else:
                    components = (0,) if q == 0 else range(q, c // 2 + 1)
                f = n - a - c
                for g in components:
                    for i in range(f + 1):
                        for j in range(min(2 * (h - q), f - i) + 1):
                            k_max = j + 2 * q - g - i - beta - u - 1
                            for k in range(k_max + 1):
                                assert h + q <= 8
                                if h == 2 and q:
                                    pre_edge_cut += 1
                                    if n == 25:
                                        assert a + c <= 21
                                    # Scope of the already-proved bare-edge result.
                                    if beta == 1 and u == 0:
                                        continue
                                    assert (q, g, j, i, k, u) == (1, 1, 2, 0, 0, 2 - beta)
                                rows.add((n, h, R, beta, u, a, q, c, g, i, j, k))

full_jump = set()
no_cut_25 = set()
cut_26_equal = set()
cut_25_max_R = 0
for n, h, R, beta, u, a, q, c, g, i, j, k in rows:
    if q and h + q == 8:
        assert (R, beta, u, a, c, g) == (8, 1, 0, 2*h + 6, 2*q, q)
        full_jump.add((h, q))
    if n == 25 and (h, q) == (8, 0):
        assert (R, beta, u, a, i) == (8, 1, 0, 22, 0)
        no_cut_25.add(j)
    if n == 25 and h == 2 and q:
        assert R <= 13
        cut_25_max_R = max(R, cut_25_max_R)
    if n == 26 and h == 2 and q and a + c == 22:
        assert (a, c, q, g, j, i, k) == (20, 2, 1, 1, 2, 0, 0)
        assert j + 2*q - g - i - beta - u - k == 1
        cut_26_equal.add((beta, R, u))

assert full_jump == {(4, 4), (5, 3), (6, 2), (7, 1)}
assert no_cut_25 == {2, 3}
assert cut_25_max_R == 13
assert cut_26_equal == {(1, 17, 1)} | {(2, R, 0) for R in range(10, 18)}
print("13-distance pair excesses:", sorted(raw_13_caps.items()))
print("abstract live allocations:", len(rows))
print("two-component cut allocations before bare-edge exclusion:", pre_edge_cut)
print("h+q=8 occupied:", sorted(full_jump))
print("n=25 h=8 no-cut double counts:", sorted(no_cut_25))
print("n=25 h=2 cut largest retained order:", cut_25_max_R)
print("n=26 h=2 cut a+c=22 (beta,R,u):", sorted(cut_26_equal))
