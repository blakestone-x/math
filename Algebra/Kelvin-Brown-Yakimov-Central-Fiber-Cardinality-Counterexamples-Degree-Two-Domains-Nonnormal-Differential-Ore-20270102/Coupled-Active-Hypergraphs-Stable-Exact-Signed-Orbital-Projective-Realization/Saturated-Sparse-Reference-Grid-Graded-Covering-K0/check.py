#!/usr/bin/env python3
"""Exact integer diagnostics for covering-reference orientation and width."""
from itertools import product
from math import prod
import random

orient = carry = generic = width = 0
for r in range(1, 18):
    for k, kp in product(range(r), repeat=2):
        s = (k-kp) % r
        assert s-k+kp == r*int(k < kp)
        orient += 1
        # Generic row/column conjugation of covering A_{mu-lambda}.
        lam, mu = k, kp
        z = (mu-lam) % r + lam-mu
        assert z % r == 0
        generic += 1
    for k, kp, kpp in product(range(r), repeat=3):
        c = ((k-kp) % r + (kp-kpp) % r - (k-kpp) % r)
        assert c >= 0 and c % r == 0
        assert c == r*(int(k<kp)+int(kp<kpp)-int(k<kpp))
        carry += 1

rng = random.Random(20270102)
cases = 0
for periods in [(1,), (2,), (3,), (4,), (2,2), (2,3), (3,4),
                (1,2,3), (2,2,2), (2,3,4), (3,3,4)]:
    shifts = list(product(*(range(r) for r in periods)))
    m = len(periods)
    for mask in range(1 << m):
        active = [i for i in range(m) if (mask >> i) & 1]
        inactive = [i for i in range(m) if not (mask >> i) & 1]
        cells = list(product(*(range(periods[i]) for i in active)))
        for sample in range(9):
            # Sparse support containing a diagonal-style path which hits
            # every level of every active axis; add one of several patterns.
            h = {j: 0 for j in cells}
            if not active:
                h[()] = sample+1
            else:
                for a in range(max(periods[i] for i in active)):
                    j = tuple(a % periods[i] for i in active)
                    h[j] += 1 + rng.randrange(4)
                if sample:
                    for j in cells:
                        if rng.randrange(5) < sample % 5:
                            h[j] += rng.randrange(4)
            for q, i in enumerate(active):
                assert all(sum(h[j] for j in cells if j[q] == z)>0
                           for z in range(periods[i]))
            expected = sum(h.values()) * prod(periods[i] for i in inactive)
            counts = {j: 0 for j in cells}
            for j, h_j in h.items():
                if not h_j:
                    continue
                for lam in shifts:
                    k = tuple((j[q]-lam[i]) % periods[i]
                              for q, i in enumerate(active))
                    counts[k] += h_j
                    width += 1
            assert set(counts.values()) == {expected}
            assert sum(counts.values()) == sum(h.values())*prod(periods)
            cases += 1
print("orientation identities:", orient)
print("generic degree-zero identities:", generic)
print("matrix-path carry identities:", carry)
print("weighted shift contributions:", width)
print("sparse/dense active-mask test instances:", cases)
print("PASS (integer identities; no characteristic-dependent operations)")
