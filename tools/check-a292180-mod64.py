#!/usr/bin/env python3
"""Exact replay for the A292180 congruence. No third-party dependencies."""
from math import comb

N = 4096
# Compute a(n) directly via the differential equation for f_d,
# without using the binomial formula in the proof.
a = [0] * (N + 1)
for d in range(1, N + 1):
    prev2, prev1 = 0, 1
    for j in range(1, N // d + 1):
        c, remainder = divmod(2*d*prev1 + (j-2)*prev2, j)
        assert remainder == 0
        if (d+j) % 2 == 0:
            a[d*j] += 2*c
        prev2, prev1 = prev1, c

sigma = [0] * (N + 1)
for d in range(1, N+1, 2):
    for m in range(d, N+1, 2*d):
        sigma[m] += d
for n in range(1, N+1):
    odd_part = n
    b = 0
    while odd_part % 2 == 0:
        odd_part //= 2
        b += 1
    if b == 1:
        assert a[n] == 0, n
    else:
        assert (a[n] - (1 << (b+2))*sigma[odd_part]) % 64 == 0, n

# Check the local simplification over complete residue representatives.
def choose(n, r):
    return comb(n, r) if 0 <= r <= n else 0

for d in range(1, 17):
    for j in range(1, 17):
        if (d+j) % 2:
            continue
        s = sum((1 << (r-1))*choose(d,r)*choose(j-1,r-1)
                for r in range(1, 5))
        target = d if d % 2 else (2*j if d % 4 == 2 else 0)
        assert (s-target) % 16 == 0, (d,j)

assert a[1:17] == [4,0,16,16,24,0,32,96,116,0,48,192,56,0,608,704]
assert a[8] - 32 == a[9] - 52 == 64
print("A292180: 4096 exact indices; all modulo-64 predictions agree.")
print("Local test: all 128 same-parity pairs modulo 16 agree.")
print("Modulo 128 fails: a(8)=96 vs 32; a(9)=116 vs 52.")
