"""Finite diagnostics for interpolation.md. Python 3.9+, standard library."""
from fractions import Fraction as Q
from itertools import product
from random import Random


def require(test, context):
    if not test:
        raise ValueError(context)


def gray(x):
    return x ^ (x // 2)


def valuation(x):
    def order(a):
        return (a & -a).bit_length() - 1
    require(x != 0, "zero valuation")
    return order(x.numerator) - order(x.denominator)


def transform(x):
    # Use the expansion terminating in zeros.
    require(0 < x < 1 and x.denominator & (x.denominator-1) == 0, x)
    return Q(gray(2*x.numerator), 2*x.denominator)


def segment(x, y, p):
    rows = [x, y]
    for _ in range(1, p):
        rows.append((transform(rows[-2]) + 2*transform(rows[-1]))/4)
    require(all(Q(1, 2) <= z < Q(3, 4) for z in rows), rows)
    return tuple(rows)


def record(rows, m):
    f = [int(x*(1 << m)) for x in rows]
    e = list(map(gray, f))
    carry = tuple(4*f[i+2]-e[i]-2*e[i+1] for i in range(len(f)-2))
    require(all(-4 <= v <= 3 for v in carry), "carry range")
    return (f[0], f[-1], tuple(x & 1 for x in f[1:-1]), carry)


def last_bit_test():
    count = 0
    for n in range(1, 9):
        for x in range(1 << n):
            for y in range(x):
                for tail in (0, 1):
                    # Both words append 'tail' forever after digit n.
                    a = gray(2*x+tail)-gray(2*y+tail)
                    require(valuation(a) == valuation(x-y), (x, y, tail))
                    # The Gray difference is a / 2^(n+1).
                    count += 1
    print("Dyadic row pairs with common tails", count)


def splice_test():
    # Fixed first row. For every family with common endpoint prefixes and
    # record at a given depth, compare the actual internal prefixes.
    count = matches = 0
    for p in range(2, 7):
        for a in range(16, 24):
            segments = [segment(Q(a, 32), Q(b, 256), p) for b in range(128, 192)]
            for depth in range(2, 11):
                seen = {}
                for row in segments:
                    key = record(row, depth)
                    pref = tuple(int(x*(1 << depth)) for x in row)
                    if key in seen:
                        matches += 1
                        require(seen[key] == pref, ("spliced prefix", p, depth))
                    seen[key] = pref
                    count += 1
    print("Endpoint and carry records", count, "repeated records", matches)


def propagation_test():
    rng = Random(12)
    counts = [0, 0, 0]
    for case in range(3000):
        x, y, u, v = (Q(rng.randrange(256, 384), 512) for _ in range(4))
        if case % 3 == 0:
            u = x
        r, s = segment(x, y, 8), segment(u, v, 8)
        q = [valuation(a-b) if a != b else None for a, b in zip(r, s)]
        if x == u and y != v:
            require(all(q[j] == q[j-1]-2 for j in range(2, 9)), "first equal")
            counts[0] += 1
        for i in range(7):
            if q[i] is None or q[i+1] is None:
                continue
            a = q[i+1]-q[i]
            if a == -1:
                continue
            b = -2 if a <= -2 else -3-a
            require(q[i+2] == q[i+1]+b, ("valuation step", i))
            counts[1 if a <= -2 else 2] += 1
    print("Initial equality, descending and nondecreasing tests", *counts)


if __name__ == "__main__":
    last_bit_test()
    splice_test()
    propagation_test()
