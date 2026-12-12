#!/usr/bin/env python3
"""Exact arithmetic checks for the least periods of scaled A386381 terms.

Run with Python 3.10+ from any directory. All comparisons are explicit.
The full proof, including the all-orders induction, is in README.md.
"""

from fractions import Fraction
from math import factorial
from pathlib import Path


def check(condition, label):
    if not condition:
        raise AssertionError(label)


def original_diagonal(limit):
    """Evaluate A386381 directly from Kurkov's triangle."""
    row = [1]
    diagonal = [1]
    for n in range(1, limit + 1):
        previous = row
        row = [0, previous[-1]]
        for k in range(2, n + 1):
            row.append(row[-1] + (n - 2) * previous[n - k])
        diagonal.append(row[-1])
    return diagonal


def valuation(value):
    check(value > 0, "nonpositive argument to valuation")
    return (value & -value).bit_length() - 1


def target(n):
    if n == 0:
        return 0
    if n % 2:
        return n - n.bit_count()
    return n + (-2, -2, -1, 1, -2, -2, -1, 0)[(n % 16) // 2]


def tangent_terms(limit):
    t = [Fraction(0), Fraction(1)]
    for j in range(2, limit + 1):
        t.append(sum(t[k] * t[j - k] for k in range(1, j)) / (2 * j - 1))
    return t


def coefficients(m, t, count):
    """Compute (2) via (3), including its extension to 1 <= m < j."""
    yield Fraction(m * ((2 * m - 1) ** 2 + 1))
    product = 1
    for j in range(2, count + 1):
        r = m - j
        product *= (r + 1) * (2 * r + 3)
        bracket = (2 * r + 1) ** 2 * (4 * r + 3) * t[j] - t[j - 1]
        yield product**2 * bracket / 4


def residue(value, modulus):
    check(value.denominator % 2, ("even denominator", value))
    return value.numerator * pow(value.denominator, -1, modulus) % modulus


def manuscript_rows():
    source = Path(__file__).with_name("README.md").read_text(encoding="utf-8")
    rows = []
    for line in source.splitlines():
        fields = [a.strip() for a in line.strip().strip("|").split("|")]
        if len(fields) == 6 and all(a.isdecimal() for a in fields):
            rows.append(tuple(map(int, fields)))
    check([row[0] for row in rows] == list(range(16)), "table indices")
    return rows


def check_table(t):
    rows = manuscript_rows()
    cycle = [row[-1] for row in rows]
    check(cycle[0] == 1, "cycle initial value")
    for i, *fields in rows:
        q = fields[:4]
        actual = [residue(x, 16) for x in coefficients(i + 16, t, 4)]
        check(q == actual, ("coefficient table", i, q, actual))
        dot = sum(c * cycle[i - j] for j, c in enumerate(q, 1))
        check(dot % 16 == cycle[i], ("cyclic identity", i))
    return cycle


def check_recurrence(u, t):
    # Recover each coefficient also from the unsimplified factorial ratio.
    for m in range(1, len(t)):
        value = Fraction(0)
        for j, c in enumerate(coefficients(m, t, m), 1):
            r = m - j
            f = factorial(2 * m - 1)
            d = f // factorial(2 * r)
            b = f // factorial(2 * r + 1)
            raw = (4 * r + 3) * t[j] * d**2 - t[j - 1] * b**2
            if j == 1:
                raw += d**2 + 4 * m
            check(c * 4**j == raw, ("factorial reduction", m, j))
            if j >= 5:
                check(residue(c, 16) == 0, ("vanishing lag", m, j))
            value += c * u[r]
        check(value == u[m], ("exact recurrence", m))


def check_lift(u, t, max_h):
    for h in range(3, max_h + 1):
        size = 2**h
        w = [0]
        for r in range(1, size + 1):
            qr = list(coefficients(r, t, 10))
            shifted = list(coefficients(size + r, t, 10))
            for j, (x, y) in enumerate(zip(qr, shifted), 1):
                check(residue(y - (1 + size) * x, 2 * size) == 0,
                      ("coefficient lift", h, r, j))
            w.append((u[r] + sum(residue(qr[j - 1], 2) * w[r - j]
                                 for j in range(1, min(4, r) + 1))) % 2)
            delta = u[size + r] - u[size] * u[r] - size * w[r]
            check(delta % (2 * size) == 0, ("sequence lift", h, r))
        check(w[size] == 0 and w[3] == 1, ("lift parity", h))


def main():
    max_h = 8
    limit = 2 ** (max_h + 2) + 2
    a = original_diagonal(limit)
    check(a[:11] == [1, 1, 1, 2, 8, 56, 640, 10960, 264640, 8581760, 360331520],
          "OEIS initial values")
    t = tangent_terms(72)
    cycle = check_table(t)
    print("PASS  64 table coefficients and 16 cyclic dot products")
    u = []
    exceptional = []
    for n, value in enumerate(a):
        check(valuation(value) == target(n), ("valuation", n))
        divisor = 1 << (n - n.bit_count())
        check((2 * value) % divisor == 0, ("A060818", n))
        if value % divisor:
            exceptional.append(n)
        if n > 0 and n % 2 == 0:
            m = n // 2 - 1
            scaled, rem = divmod(value, 4**m)
            check(rem == 0, ("integrality", m))
            check(scaled % 16 == cycle[m % 16], ("cycle", m))
            u.append(scaled)
    check(exceptional == [2] + [1 << k for k in range(3, limit.bit_length())],
          "sharp divisibility")
    print(f"PASS  source triangle, valuations and divisibility, 0 <= n <= {limit}")
    check_recurrence(u, t)
    print(f"PASS  exact rational recurrence for 1 <= m <= {len(t) - 1}")
    check_lift(u, t, max_h)
    print(f"PASS  coefficient lift for ten lags and sequence lift through h = {max_h}")
    for h in range(1, max_h + 1):
        period = 2**max(2, h)
        v = [x % (2**h) for x in u]
        check(v[period:] == v[:-period], ("period", h))
        check(all(v[:period] != v[k:k+period] for k in range(1, period)),
              ("minimality", h))
    print(f"PASS  sampled periods and exclusion of smaller shifts, 1 <= h <= {max_h}")
    print("These finite checks supplement the proofs in README.md.")


if __name__ == "__main__":
    main()
