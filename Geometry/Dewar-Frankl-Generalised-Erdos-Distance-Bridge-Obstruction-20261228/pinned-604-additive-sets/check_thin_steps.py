"""Exact examples for the two kinds of primitive congruences."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod


def check_congruences():
    # First form needs the first input, second needs the second input.
    cases = (
        ((2, (1, 1, 0, 0)), (3, (0, 0, 1, 2)), (5, (3, 0, 0, -1))),
        ((4, (0, 2, 3, 2)), (3, (3, 2, 0, 0))),
        ((9, (3, 3, 0, 4)), (2, (1, 0, 1, 0))),
    )
    for tests in cases:
        q = prod(p for p, _ in tests)
        counts = Counter()
        for x in product(range(q), repeat=4):
            counts[tuple((1 + sum(a*b for a, b in zip(x, v))) % p
                         for p, v in tests)] += 1
        assert len(counts) == q and set(counts.values()) == {q**3}
        print("modulus", q, "size of every fiber", q**3)


def check_tail():
    primes = (2, 3, 5, 7, 11, 13)
    cutoff = 173
    passed = 0
    for orders in product(range(4), repeat=len(primes)):
        value = prod(p**r for p, r in zip(primes, orders))
        if value <= cutoff:
            continue
        divisor = 1
        for p, r in zip(primes, orders):
            for _ in range(r):
                if divisor <= cutoff:
                    divisor *= p
        assert cutoff < divisor <= max(primes)*cutoff and value % divisor == 0
        passed += 1
    print("products above cutoff with a short witness", passed)


def split_rational(t):
    assert t > 0
    d = t.numerator * t.denominator
    square = 1
    p = 2
    while p*p <= d:
        while d % (p*p) == 0:
            d //= p*p
            square *= p
        p += 1
    return d, F(square, t.denominator)


def check_basis():
    count = 0
    for a, b, c, e in product(range(-3, 4), repeat=4):
        if a*e == b*c:
            continue
        v, w = F(a, 5), F(b, 7)
        r, s = F(c, 4), F(e, 9)
        if v*s == w*r:
            continue
        norm = v*v+11*w*w
        u = (v*r+11*w*s)/norm
        t = (r*r+11*s*s)/norm-u*u
        d, coeff = split_rational(t)
        assert d == 11 and d*coeff**2 == t
        if v*s < w*r:
            coeff = -coeff
        assert (v*u-d*w*coeff, v*coeff+w*u) == (r, s)
        count += 1
    print("quadratic basis changes", count)


if __name__ == "__main__":
    check_congruences()
    check_tail()
    check_basis()
