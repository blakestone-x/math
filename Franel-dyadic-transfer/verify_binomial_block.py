#!/usr/bin/env python3
"""Independent exact checks of the centered block formulas (not their proof)."""
from fractions import Fraction
from math import comb


def trace(n, r, f):
    return sum((-1)**j * comb(n-1, j)**r * f(j-n//2) for j in range(n))


def project(f, t):
    return (f(t) - f(-1-t)) / 2


def check(m):
    n, parent = 4*m, 2*m
    factors = [1 - Fraction(n, 2*j+1) for j in range(parent)]
    products = [Fraction(1)]
    for v in factors[:-1]:
        products.append(products[-1]*v)
    for j, (u, d) in enumerate(zip(products, factors)):
        a0 = comb(n-1, 2*j)
        assert a0 == (-1)**j * comb(parent-1, j)*u
        assert comb(n-1, 2*j+1) == -a0*d

    tests = [
        lambda t: Fraction(1),
        lambda t: Fraction(t**3-4*t+1, 7),
        lambda t: Fraction(1, 2*t+1),
        lambda t: Fraction(t*t+2*t, 5+2*t*t),
    ]
    for r in (1, 3, 5, 9):
        def g(t):
            j = t+m
            return products[j]**r * (1-factors[j]**r)

        total = sum(comb(n-1, j)**r for j in range(n))
        assert total == n*trace(parent, r, lambda t: project(g, t)/n)
        for f in tests:
            def L(t):
                j = t+m
                return products[j]**r * (f(2*t)+factors[j]**r*f(2*t+1))

            assert trace(n, r, f) == trace(n, r, lambda t: project(f,t))
            assert trace(n, r, f) == 4*trace(parent, r, lambda t: project(L,t)/4)
    print(f"row {n-1}: pointwise entries and all normalized transfers passed")


if __name__ == "__main__":
    for m in [1, 2, 3, 4, 5, 7, 8, 16, 32]:
        check(m)
