#!/usr/bin/env python3
"""Exact checks for the moving-offset Franel theorem; Python 3.9+, stdlib only."""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, lcm, prod

if not __debug__:
    raise RuntimeError("Assertions are part of this verifier; do not use -O")


@lru_cache(None)
def bernoulli(n):
    if n == 0:
        return Q(1)
    return -sum(comb(n + 1, j) * bernoulli(j) for j in range(n)) / (n + 1)


def coeffs(b, e, omit=0):
    # Integer coefficients in increasing order. Optionally omit one linear term.
    v = [1]
    for j in range(1, b + 1):
        for _ in range(e - (j == omit)):
            v = [j * x + y for x, y in zip(v + [0], [0] + v)]
    return v


@lru_cache(None)
def invariants(b, e):
    d, scale = b * e, factorial(b)**e
    v = coeffs(b, e)
    assert len(v) == d + 1 and sum(v) == scale * (b + 1)**e
    u = sum(bernoulli(k) * a for k, a in enumerate(v)) / scale
    c = Q(0)
    for j in range(2, b + 1):
        for k, x in enumerate(coeffs(b, e, j), start=1):
            c += Q(x * ((-1)**k - (-j)**k), k * scale)
    j1 = c - (e - 1) * u / e
    d1 = j1 + d * c
    assert j1 and d1 and ((c > 0) == (b >= 2))
    assert (u > 0) == (b % 2 == 0 or e % 4 == 2)
    if e == 2:
        assert u == Q(factorial(b)**2, factorial(2 * b + 1))
    if b >= 2 and e >= 6:
        assert Q(e * (d + 1), e - 1) * c < Q(1, 560 * b**4)
        assert abs(u) > Q(1, 972 * b**3)
    m = lcm(*range(1, d + 2))
    denom = e * scale * m
    bound = e * m * factorial(d) * (3**b + d + 1)
    for x in (j1, d1):
        assert (denom * x).denominator == 1 and abs(denom * x) <= bound
    return u, c, j1, d1


def residue(x, p):
    x = Q(x)
    return x.numerator * pow(x.denominator, -1, p) % p


def literal(n, exponents, modulus):
    # Actual binomial coefficients, no Lucas, harmonic or transfer formulas.
    sums = [0 for _ in exponents]
    choose = 1
    for k in range(n + 1):
        term = choose % modulus
        for h, exp in enumerate(exponents):
            sums[h] += pow(term, exp, modulus)
        choose, rem = divmod(choose * (n - k), k + 1)
        assert rem == 0
    assert choose == 0
    return [s % modulus for s in sums]


def normalized(p, a, q, exponents, precision):
    # Digits of L_q obtained by literal arithmetic modulo p^(precision+q).
    pp = p**q
    n = a * pp
    mod = p**precision
    raw = literal(n - 1, exponents, pp * mod)
    assert all(x % pp == 0 for x in raw)
    return [(1 - n * r) * (x // pp) % mod for r, x in zip(exponents, raw)]


def select(p, e, r, depth):
    # Nonnegative exponent on the prescribed class, r modulo p^depth.
    m = p**depth
    return e + (p - 1) * ((r - e) * pow(p - 1, -1, m) % m)


def prime(p):
    return p >= 2 and all(p % x for x in range(2, p) if x * x <= p)


def signs():
    assert bernoulli(1) == -Q(1, 2)
    for e, bs, expect_j, expect_d in [
        (2, range(2, 8), "++++++", "++++++"),
        (4, range(2, 20, 2), "---++++++", "-++++++++"),
    ]:
        pairs = [invariants(b, e)[2:] for b in bs]
        js, ds = ("".join("+" if tup[i] > 0 else "-" for tup in pairs)
                  for i in (0, 1))
        assert (js, ds) == (expect_j, expect_d)
        print("finite signs", e, "b", list(bs), "J", js, "D", ds)
    assert 4**8 > 6 * 8**4 and 4**20 > 840 * 20**7
    assert 4 * 8**4 > 9**4 and 4 * 20**7 > 21**7


def small_rows():
    anchors = long_rows = values = boundaries = 0
    for p in (5, 7, 11, 13, 17, 19, 23):
        for e in range(2, p, 2):
            for b in range(1, (p - 1) // e + 1):
                a, d = p - b, b * e
                exps = [e + (p - 1) * t for t in range(p if p <= 11 else 4)]
                s = literal(a - 1, exps, p**2)
                anchors += 1
                if d == p - 1:
                    boundaries += 1
                    assert all(x % p == -pow(factorial(b), -e, p) % p for x in s)
                else:
                    u, c, j1, d1 = invariants(b, e)
                    assert all(x == p * residue(-e * c + j1 * r, p)
                               for x, r in zip(s, exps))
                    assert residue(-e * c - j1 / b, p) == residue(-d1 / b, p)
                for q in range(1, 3 if p <= 11 else 2):
                    lq = normalized(p, a, q, exps, 2)
                    assert all(x == (1 - a * r) * y % p**2
                               for r, x, y in zip(exps, lq, s))
                    long_rows += 1
                    values += len(lq)
    print("literal anchors", anchors, "boundaries", boundaries,
          "positive-level rows", long_rows, "row values", values)


def offset_three():
    assert invariants(3, 2) == (Q(1, 140), Q(13, 1080), Q(8, 945), Q(61, 756))
    assert invariants(3, 4) == (-Q(41, 60060), Q(41, 1197504),
                                Q(42517, 77837760), Q(74497, 77837760))
    assert prod([17, 41, 61]) == 42517 and prod([23, 41, 79]) == 74497
    assert all(prime(n) for n in (17, 23, 41, 61, 79))
    for p, e, value in [(5, 2, 2), (5, 4, 2), (7, 4, 3), (11, 4, 9)]:
        assert literal(p - 4, [e], p) == [value]
    print("offset 3 factorizations, small primes: pass")
    for e, p, j1, beta, roots in [(2, 61, 45, 53, [0, 30]),
                                   (4, 23, 22, 7, [0, 7]),
                                   (4, 79, 71, 56, [0, 7])]:
        a = p - 3
        assert residue(invariants(3, e)[2], p) == j1
        assert residue(invariants(3, e)[3], p) == 0
        rho = pow(a, -1, p**2)
        exps = [select(p, e, rho + p * z, 2) for z in range(p)]
        anchor = literal(a - 1, exps, p**3)
        assert anchor[0] == p**2 * beta
        assert all(x == p**2 * ((beta + j1 * z) % p) for z, x in enumerate(anchor))
        fine = normalized(p, a, 1, exps, 4)
        assert all(x == p**3 * ((-a * z * (beta + j1 * z)) % p)
                   for z, x in enumerate(fine))
        actual = [z for z, x in enumerate(fine) if x == 0]
        assert actual == roots
        print("double", e, p, "J beta", j1, beta, "literal z roots", actual)
    p, a, e = 41, 38, 4
    exps = [e + (p - 1) * t for t in range(p)]
    anchor = literal(a - 1, exps, p**3)
    assert anchor[:3] == [p**2 * x for x in (8, 4, 15)]
    assert all(x == p**2 * ((28*t*t + 9*t + 8) % p)
               for t, x in enumerate(anchor))
    fine = normalized(p, a, 1, exps, 3)
    assert all(x == (1 - a * r) * y % p**3
               for r, x, y in zip(exps, fine, anchor))
    actual = [t for t, x in enumerate(fine) if x == 0]
    assert actual == [3, 4, 18] and [exps[t] % p for t in actual] == [1, 0, 27]
    print("collapsed", e, p, "literal t roots", actual)


if __name__ == "__main__":
    signs()
    small_rows()
    offset_three()
    print("PASS: exact finite claims and direct row checks; no extrapolation")
