#!/usr/bin/env python3
"""Exact local and CRT checks for the simultaneous fixed-shift law."""
from itertools import combinations
from math import isqrt, prod


def m(n, k):
    return n * n + (n + k) ** 2


def prime(p):
    return p > 1 and all(p % d for d in range(2, isqrt(p) + 1))


def valuation(k, p):
    v = 0
    while k % p == 0:
        k //= p
        v += 1
    return v


local = 0
for p in [5, 13, 17, 29, 37]:
    for k in [1, 2, p, 2 * p, p * p, 2 * p * p]:
        v = valuation(k, p)
        for a in range(1, 5):
            q = p ** a
            if q > 100_000:
                continue
            actual = sum(m(x, k) % q == 0 for x in range(q))
            expected = p ** (a // 2) if a <= 2 * v else 2 * p**v
            assert actual == expected, (p, k, a, actual, expected)
            local += 1

collisions = 0
for p in range(5, 202, 4):
    if not prime(p):
        continue
    masks = {k: {x for x in range(p) if m(x, k) % p == 0}
             for k in range(1, 61) if k % p}
    assert all(len(s) == 2 for s in masks.values())
    for k, h in combinations(masks, 2):
        assert bool(masks[k] & masks[h]) == ((k-h)*(k*k+h*h) % p == 0)
        collisions += 1

# Exact counts on a full CRT period, with distinct roots within each prime.
primes = (17, 29, 37)
shifts = (1, 2, 3)
assert all(sum(m(n, k) % p == 0 for k in shifts) <= 1
           for p in primes for n in range(p))
period = prod(primes)
patterns = {}
for n in range(period):
    pattern = tuple(next((k for k in shifts if m(n, k) % p == 0), 0)
                    for p in primes)
    patterns[pattern] = patterns.get(pattern, 0) + 1
assert len(patterns) == 4 ** len(primes)
for pattern, actual in patterns.items():
    assert actual == prod(2 if k else p-2*len(shifts)
                          for p, k in zip(primes, pattern))
print(f"PASS: {local} prime-power counts, {collisions} shift-pair collision tests, "
      f"{len(patterns)} exact CRT patterns.")
