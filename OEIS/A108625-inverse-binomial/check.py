#!/usr/bin/env python3
"""Exact sanity checks for Bala's A108625 all-index deduction."""
from functools import lru_cache
from math import comb, factorial


@lru_cache(maxsize=None)
def T(r, k):
    # Alternate direct formula, in the OEIS PARI program.
    return sum(comb(r, i)**2 * comb(r + k - i, k - i)
               for i in range(k + 1))


def inversion(r, n):
    return sum((-1)**(n+k) * comb(n, k) * T(r, k)
               for k in range(n + 1))


def main():
    for r in range(39):
        for n in range(39):
            assert inversion(r, n) == comb(r, n) * comb(r+n, n)
    for m in range(1, 20):
        for n in range(20):
            expected, remainder = divmod(factorial((m+1)*n),
                                          factorial((m-1)*n) * factorial(n)**2)
            assert remainder == 0 and inversion(m*n, n) == expected
    assert tuple(T(3, k) for k in range(7)) == (1,13,55,147,309,561,923)
    print("1,521 arbitrary rectangles and 380 m*n specializations match exactly")
    print("n=0, r=0, n>r, and m>10 included")


if __name__ == "__main__":
    main()
