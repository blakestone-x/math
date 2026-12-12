"""Exact content sets via first-row DP and literal partitions."""
from math import isqrt

def b(n):
    return n*(n-1)//2

N = 256
# Bit slot t+b(n) represents total content t. Loop over increasing
# maximum allowed row length; smaller subproblems are already updated.
D = [1]+[0]*N
for a in range(1, N+1):
    for n in range(a, N+1):
        k = n-a
        D[n] |= D[k] << (b(n) + b(a) - k - b(k))


def diagrams(n, cap, rows=()):
    if not n:
        yield rows
    else:
        for a in range(1, min(n, cap)+1):
            yield from diagrams(n-a, a, rows+(a,))


def first(n, k):
    return b(n-k)-k


G = []
total = 0
checks = 0
for n, bits in enumerate(D):
    assert bits.bit_length() == 2*b(n)+1
    assert bits == int(bin(bits)[2:][::-1], 2)
    G.append(2*b(n)+1-bits.bit_count())
    if n <= 28:
        direct = 0
        for rows in diagrams(n, n):
            val = sum(j-i for i, a in enumerate(rows) for j in range(a))
            direct |= 1 << (val+b(n))
            total += 1
        assert direct == bits
    if n >= 76:
        ku = b((2*n+1)//3)
        assert ((bits >> (b(n)-ku)) & ((1 << (2*ku+1))-1)).bit_count() == 2*ku+1
    if n >= 36:
        holes = 0
        K = isqrt(n)-2
        for k in range(K+1):
            shift = b(n)+first(n, k)-b(k)
            mask = (1 << (2*b(k)+1))-1
            assert (bits >> shift) & mask == D[k]
            gap = n-k-k*k-1
            assert gap > 0
            assert (bits >> (shift-gap)) & ((1 << gap)-1) == 0
            holes += gap + G[k]
            checks += 1
        assert G[n] >= 2*holes
    if n in (32, 64, 128, 256):
        positive = bits >> b(n)
        L = (positive ^ (positive+1)).bit_length()-2
        print("n =", n, "distinct =", bits.bit_count(), "missing =", G[n],
              "central radius =", L)
print("PASS: literal partitions:", total, "isolated band/gap checks:", checks)
