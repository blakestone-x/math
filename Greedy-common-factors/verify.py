"""Finite diagnostics for three greedy permutations. Python 3.10+, no packages."""

from functools import cache
from hashlib import sha256
from itertools import count
from math import gcd


@cache
def blocks(n, b, r):
    digits = []
    while n:
        n, digit = divmod(n, b)
        digits.append(digit)
    digits.reverse()
    return {tuple(digits[j:j + r]) for j in range(len(digits) - r + 1)}


def digit_rule(b, r, length):
    start = max(2, b ** (r - 1))
    a = [start]
    used = {start}
    while len(a) < length:
        prev = a[-1]
        for x in count(start):
            if (x not in used and gcd(prev, x) > 1
                    and blocks(prev, b, r) & blocks(x, b, r)):
                a.append(x)
                used.add(x)
                break
    return a


def poly_rem(x, y):
    assert y > 0
    while x.bit_length() >= y.bit_length():
        x ^= y << (x.bit_length() - y.bit_length())
    return x


def poly_gcd(x, y):
    while y:
        x, y = y, poly_rem(x, y)
    return x


def product(x, y):
    value = 0
    while y:
        if y & 1:
            value ^= x
        x <<= 1
        y >>= 1
    return value


def check_gcd(limit):
    # Independent table from pairs of factors and products without carries.
    factors = [set() for _ in range(limit)]
    for a in range(1, limit):
        for b in range(2, limit):
            ab = product(a, b)
            if ab < limit:
                factors[ab].add(b)
    for x in range(1, limit):
        for y in range(1, limit):
            assert poly_gcd(x, y) == max(factors[x] & factors[y], default=1)
    print(f"Polynomial gcd by products and remainders: {(limit - 1)**2} pairs")


def polynomial_rule(lag, length):
    a = [1, 2] if lag == 1 else [1, 2, 3]
    used = set(a)
    while len(a) < length:
        for x in count(2):
            if x in used or poly_gcd(x, a[-lag]) == 1:
                continue
            if lag == 2 and poly_gcd(x, a[-1]) != 1:
                continue
            a.append(x)
            used.add(x)
            break
    return a


def describe(name, a, start, reference):
    assert a[:len(reference)] == reference
    used = set(a)
    assert len(used) == len(a)
    missing = next(x for x in count(start) if x not in used)
    digest = sha256("".join(f"{x}\n" for x in a).encode("ascii")).hexdigest()
    print(f"{name}: {len(a)} terms, maximum {max(a)}, first missing {missing}")
    print("SHA256 of decimal terms with LF:", digest)


if __name__ == "__main__":
    check_gcd(256)
    # Short initial values from the respective OEIS entries.
    describe("A245281", digit_rule(10, 1, 2000), 2,
             [2, 12, 10, 14, 4, 24, 20, 22, 26, 6, 16, 18, 8, 28, 21, 15])
    describe("A369293", polynomial_rule(1, 2000), 1,
             [1, 2, 4, 6, 3, 5, 9, 7, 14, 8, 10, 12, 15, 17, 18, 16])
    describe("A369294", polynomial_rule(2, 2000), 1,
             [1, 2, 3, 4, 5, 8, 9, 16, 7, 6, 21, 10, 35, 12, 13, 14])
    for b in range(2, 11):
        for r in range(1, 4):
            a = digit_rule(b, r, 200)
            assert len(set(a)) == 200
            v = next(x for x in count(min(a)) if x not in a)
            C = 8 * b ** (3 * r + 2) * v ** 2
            assert max(a) <= C ** 3
            for x, y in zip(a, a[1:]):
                p = next(i for i in count(2) if x % i == 0)
                assert y <= C * p
    print("Digit rules checked through 200 terms, bases 2 to 10, block lengths 1 to 3.")
