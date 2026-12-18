#!/usr/bin/env python3
"""Finite cross-check of the order and parity sieve, not an irreducibility proof."""
from math import gcd

def isprime(x):
    return x >= 2 and all(x % d for d in range(2, 1 + int(x ** .5)))

def order(a, p):
    assert gcd(a, p) == 1
    j, x = 1, a % p
    while x != 1:
        j, x = j + 1, (x * a) % p
    return j

checked = 0
for p in range(5, 501):
    if not isprime(p):
        continue
    odd_classes = 0
    exceptions = {3, 3 * pow(2, -1, p) % p} if p % 3 == 1 else {-3 % p}
    for a in range(1, p):
        B = -pow(a, -1, p) % p
        odd_classes += B % 2
        if order(a, p) != p - 1:
            continue
        for mod3 in (1, 2):
            packets = [p - 1] * 3 + ([1, 1] if mod3 == 1 else [2])
            subset_sums = {0}
            for t in packets:
                subset_sums |= {j + t for j in subset_sums}
            survives = B % 2 == 0 and 3 * B in subset_sums
            assert survives == (a in exceptions), (p, a, mod3, B)
            checked += 1
    assert odd_classes == (p - 1) // 2
print(f"{checked:,} primitive-residue checks; parity counts exact for primes p <= 500.")
