#!/usr/bin/env python3
"""Independent direct-row checks for the uniform-small-row Lean result."""
from math import comb
from random import Random


def main():
    rng = Random(496222)
    for q in range(2, 6):
        n = (1 << q) - 1
        row = [comb(n, j) for j in range(n + 1)]
        p = 1 << (3*q - 2)
        assert row == row[:len(row)//2] + row[:len(row)//2][::-1]
        half = row[:len(row)//2]
        assert all((a*a - 1) % 8 == 0 for a in half)
        residues = [
            sum(a*c*((a*a - 1)//8)**j for a in half) % p
            for j, c in enumerate([8, 32, 256, 1024], 1)
        ]
        assert residues == [p//2, 0, 0, 0]
        probes = [(0,1,0), (1,1,1), (4,17,3),
                  (32,2**67+1,2**67-1), (256,2**500+1,2**333-1)]
        probes += [(rng.randrange(32), rng.randrange(1, 100, 2),
                    rng.randrange(300)) for _ in range(40)]
        for k, d, s in probes:
            high = 2*(s+(1 << k)*d)+1
            low = 2*s+1
            order = 3*q-2+k
            mod = 1 << (order+1)
            diff = sum(pow(a,high,mod)-pow(a,low,mod) for a in row) % mod
            assert diff == (1 << order), (q,k,d,s)
        print(f"q={q}: moments {residues} modulo {p}; {len(probes)} direct exponent pairs passed")


if __name__ == "__main__":
    main()
