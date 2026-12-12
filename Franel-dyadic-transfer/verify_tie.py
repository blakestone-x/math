#!/usr/bin/env python3
"""Independent exact methods for the residue checks in the equality-case addendum."""
from math import comb


def norm_sq(a, m, modulus):
    if m == 1:
        return (a * a - 1) % modulus
    value = (a**4 - 1) // 2 % modulus
    # The m -> m+1 increment has order >= m+4, since each value is 0 mod 8.
    for j in range(2, min(m, modulus.bit_length() - 5)):
        value = (value + (1 << (j - 2)) * value**2) % modulus
    return value


def weights_binomial(m, modulus):
    s = 1 << (m - 1)
    # Beyond h=modulus.bit_length(), 3h-v2(h) exceeds the precision.
    for h in range(1, min(s, modulus.bit_length()) + 1):
        twopart = h & -h
        oddpart = h // twopart
        yield h, twopart, comb(s - 1, h - 1) * pow(oddpart, -1, modulus) % modulus


def main():
    for q in range(3, 11):
        n = (1 << q) - 1
        m = n - 3 * q + 3
        unit_denominator = 1 << (3 * q - 2)
        modulus = 8 * unit_denominator
        row = [comb(n, k) for k in range(n + 1)]
        assert all(a % 2 == 1 for a in row)
        sq_res = sum(a * norm_sq(a, m, modulus) for a in row) % modulus
        bin_res = sum(
            multiplier * sum(a * ((a*a-1)**h // twopart) for a in row)
            for h, twopart, multiplier in weights_binomial(m, modulus)
        ) % modulus
        assert sq_res == bin_res == 3 * unit_denominator
        print(f"q={q:2}, m={m:3}, signed-normalized residue modulo 8 = {sq_res//unit_denominator}")


if __name__ == "__main__":
    main()
