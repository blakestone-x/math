#!/usr/bin/env python3
"""Check all finite residues in the dyadic binomial-power transfer manuscript."""
from math import comb


def signed_moment(degree, exponent, two_part):
    n = 15
    return (1 << ((degree + 1) // 2)) * sum(
        (-1) ** k * a * (k - 8) ** degree * (((a * a - 1) ** exponent) // two_part)
        for k in range(n + 1)
        for a in [comb(n, k)]
    ) % 512


def initial_moment(q, exponent, two_part):
    n = (1 << q) - 1
    modulus = 1 << (3 * q - 1)
    return sum(
        a * (((a * a - 1) ** exponent) // two_part)
        for k in range(n + 1)
        for a in [comb(n, k)]
    ) % modulus


def main():
    assert all(comb(15, k) % 2 == 1 for k in range(16))
    u = [signed_moment(d, 1, 1) for d in range(9)]
    w = [signed_moment(d, 2, 2) for d in range(9)]
    assert u == [0, 256, 256, 256, 0, 0, 0, 0, 0]
    assert w == [0] * 9
    print(f"U mod 512: {u}")
    print(f"W mod 512: {w}")
    for q in range(2, 6):
        n = (1 << q) - 1
        assert all(comb(n, k) % 2 == 1 for k in range(n + 1))
        p = 1 << (3 * q - 1)
        residues = [initial_moment(q, h, h & -h) for h in range(1, 5)]
        assert residues == [p // 2, 0, 0, 0]
        print(f"q={q}: mod {p}, {residues}")


if __name__ == "__main__":
    main()
