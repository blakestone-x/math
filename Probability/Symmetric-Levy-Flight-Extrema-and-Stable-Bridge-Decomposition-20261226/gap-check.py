#!/usr/bin/env python3
"""Finite exact checks of the time-gap and signed rotation formulas.

Each orbit is uniform over permutations and signs of a deterministic list
of magnitudes. The first j magnitudes and the rest are dependent here.
The counting argument compares the walk with the two *blocks* on that
same orbit. In the iid theorem the two disjoint blocks are independent.
"""
from itertools import permutations, product, accumulate
from math import factorial
from collections import Counter


def check(magnitudes):
    n = len(magnitudes)
    assert all(sum(a*x for a,x in zip(mask,magnitudes)) != 0
               for mask in product((-1,0,1),repeat=n) if any(mask))
    gaps = Counter()
    rotated = Counter()
    endpoints = Counter()
    for p in permutations(magnitudes):
        for signs in product((-1,1),repeat=n):
            s = tuple(accumulate((a*b for a,b in zip(signs,p)),initial=0))
            gaps[s.index(min(s))-s.index(max(s))] += 1
            for j in range(1,n+1):
                seg = s[:j+1]
                y = s[j]
                u = max(2*max(seg)-y,y-2*min(seg))
                tail = s[j:]
                if max(tail)-min(tail)<u:
                    rotated[j] += 1
                if min(seg)==0 and max(seg)==y:
                    endpoints[j] += 1
    total = 2**n*factorial(n)
    assert sum(gaps.values()) == total
    for j in range(1,n+1):
        assert gaps[j] == gaps[-j]
        assert 2*j*gaps[j] == rotated[j]
        assert 2*j*endpoints[j] == total
    print(f"{magnitudes}   {total} signed orders   positive counts",
          [gaps[j] for j in range(1,n+1)])


if __name__ == "__main__":
    for n in range(1,7):
        check(tuple(2**j for j in range(n)))
    check((1025,1026,1028,1032,1040,1056))
    check((67,73,146,284,555,1097))
