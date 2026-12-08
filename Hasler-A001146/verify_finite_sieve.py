#!/usr/bin/env python3
"""Exact arithmetic illustration for the A001146 sieve; stdlib only."""
from fractions import Fraction
from math import gcd, isqrt, prod


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def order_of_two(p):
    r, x = 1, 2 % p
    while x != 1:
        r, x = r + 1, 2 * x % p
    return r


def selected(p, ell, a, j):
    if (p - 1) % ell ** (a + j):
        return False
    ratio = pow(2, (p - 1) // ell ** (j + 1), p)
    return ratio != 1 and pow(ratio, ell, p) == 1


def roots(p, exponent):
    return tuple(n for n in range(p) if pow(n, exponent, p) == 1)


def finite_bound(ell, a, J, prime_cap, N):
    d = ell ** a
    families = {
        j: [p for p in range(3, prime_cap + 1)
            if is_prime(p) and selected(p, ell, a, j)]
        for j in range(J + 1)
    }
    primes = sorted(p for group in families.values() for p in group)
    assert len(primes) == len(set(primes))
    assert all(order_of_two(p) % d == 0 for p in primes)
    assert roots(13, 4) == (1, 5, 8, 12)
    B = d * prod(primes)

    print(f"d={d}, J={J}, selected primes up to {prime_cap}: "
          f"{[len(families[j]) for j in families]}")
    assert primes
    for exponent in (1, 4):
        nu = {p: len(roots(p, exponent)) for p in primes}
        assert all(nu[p] == gcd(exponent, p - 1) for p in primes)
        R = (d - 1) * prod(p - nu[p] for p in primes)
        bound = R * (N // B) + min(R, N % B)
        survivor = sum(
            n % d != 0 and all(pow(n, exponent, p) != 1 for p in primes)
            for n in range(1, N + 1)
        )
        actual = [
            n for n in range(2, N + 1)
            if n % d != 0 and (pow(2, n, n**exponent - 1) - 1) % (n**exponent - 1) == 0
        ]
        assert all(
            all(pow(n, exponent, p) != 1 for p in primes) for n in actual
        )
        assert len(actual) <= survivor <= bound
        print(f"S_{exponent}: finite survivor proportion {float(Fraction(R,B)):.8f}, "
              f"counted {survivor}/{N}, true sequence hits {len(actual)}")
        if B <= 100_000:
            brute = sum(
                n % d != 0 and all(pow(n, exponent, p) != 1 for p in primes)
                for n in range(B)
            )
            assert brute == R
            print(f"  exact CRT class count {R} modulo {B}")


if __name__ == "__main__":
    finite_bound(ell=3, a=1, J=1, prime_cap=19, N=20_000)
    finite_bound(ell=3, a=1, J=1, prime_cap=500, N=20_000)
    fractional_density = sum(Fraction(1, 3 ** (1 + 2*j)) for j in (0, 1))
    assert 3 * fractional_density == Fraction(10, 9)
    print("Verified d=3, J=1 weighted sieve exponent: 10/9")
