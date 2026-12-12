#!/usr/bin/env python3
"""Replay the finite exponent-pair and exceptional-root residue checks."""
from math import comb


def main():
    for q in range(2, 6):
        n = (1 << q) - 1
        row = [comb(n, k) for k in range(n + 1)]
        assert all(a % 2 == 1 for a in row)
        p = 1 << (3*q - 1)
        residues = [sum(a * ((a*a-1)**j // (1 << (j.bit_length()-1)))
                        for a in row) % p for j in range(1, 5)]
        assert residues == [p//2, 0, 0, 0]
        print(f"Pair base q={q}: {residues}")

    for q, m, expected in [(3, 1, [384, 512]), (4, 6, [98304, 0])]:
        n = (1 << q) - 1
        row = [comb(n, k) for k in range(n + 1)]
        p = 1 << (n + 3)
        bp = [(a, (pow(a, 1 << m, p) - 1) % p) for a in row]
        residues = [sum(a*b**j for a,b in bp) % p for j in (1, 2)]
        assert residues == expected
        print(f"Tie coefficients q={q} mod {p}: {residues}")

        # Direct modular interpolation for the eight parameters mod 8.
        u = [sum(a*pow((b+1) % p,d,p) for a,b in bp) % p for d in range(8)]
        predicted = [(1 + (d + 2*(d % 2) if q == 3 else 3*d)) % 8
                     for d in range(8)]
        assert u == [x*(1 << n) for x in predicted]
        print(f"Tie normalized residues q={q}: {predicted}")


if __name__ == "__main__":
    main()
