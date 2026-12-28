"""Finite checks of §§3–6 in rooted-path.md, using exact arithmetic."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd, isqrt, prod


PRIMES = (5, 13, 17)
ROOT = {p: next(i for i in range(p) if (i*i + 1) % p == 0) for p in PRIMES}
MODULUS = prod(PRIMES)


def norm(z):
    return z[0]**2 + z[1]**2


def subtract(z, y):
    return (z[0] - y[0], z[1] - y[1])


def hit(z, p, sign):
    return (z[0] + sign*ROOT[p]*z[1]) % p == 0


def majorant(z, r, sign):
    return comb(sum(hit(z, p, sign) for p in PRIMES), r)


def spectrum(r, sign):
    # One coefficient per exact prime support, with all characters of
    # that support having the same coefficient.
    coefficient = Counter()
    for selected in combinations(PRIMES, r):
        for size in range(r + 1):
            for support in combinations(selected, size):
                coefficient[support] += Fraction(1, prod(selected))
    freq = {}
    for support, value in coefficient.items():
        for choices in product(*(range(1, p) for p in support)):
            parts = [u*(MODULUS//p) for u, p in zip(choices, support)]
            a = sum(parts) % MODULUS
            b = sum(sign*ROOT[p]*u for u, p in zip(parts, support)) % MODULUS
            assert (a, b) not in freq
            assert MODULUS//gcd(a, b, MODULUS) == prod(support)
            freq[a, b] = support
    # Parseval against the independent hit model.
    square_mean = sum(Fraction(prod(p-1 for p in PRIMES if p not in s),
                               MODULUS)*comb(len(s), r)**2
                      for i in range(4) for s in combinations(PRIMES, i))
    assert sum(coefficient[s]**2 for s in freq.values()) == square_mean
    return coefficient, freq


def chords(points, m):
    rings = defaultdict(list)
    for y in points:
        rings[norm(y)].append(y)
    nu, directions, lengths = Counter(), set(), set()
    params = set()
    for ring in rings.values():
        for y, other in product(ring, repeat=2):
            if y == other:
                continue
            v = subtract(other, y)
            k = gcd(*v)
            if (v[0] or v[1]) < 0:
                k = -k
            a = v[0]//k, v[1]//k
            l = ((other[1]+y[1])//a[0] if a[0] else
                 -(other[0]+y[0])//a[1])
            assert (2*y[0], 2*y[1]) == (-k*a[0]-l*a[1], -k*a[1]+l*a[0])
            assert (a, k, l) not in params
            params.add((a, k, l))
            nu[v] += 1
            scale = 1 << (isqrt(norm(a)).bit_length()-1)
            if scale**2 <= m:
                directions.add(a)
            else:
                lengths.add(k)
    assert directions and lengths and any(l == 0 for a, k, l in params)
    return nu, directions, lengths


def projections(freq, sign, directions, lengths):
    excluded = [0, 0]
    for a in directions:
        kept = set()
        for (x, y), support in freq.items():
            if any(hit(a, p, sign) for p in support):
                excluded[0] += 1
                continue
            key = (x*a[0]+y*a[1]) % MODULUS
            assert key not in kept
            kept.add(key)
    for k in lengths:
        kept = set()
        for (x, y), support in freq.items():
            if any(k % p == 0 for p in support):
                excluded[1] += 1
                continue
            key = (k*x % MODULUS, k*y % MODULUS)
            assert key not in kept
            kept.add(key)
    return excluded


def check(radius, r):
    signs = (1, -1)
    points = {z for z in product(range(-radius, radius+1), repeat=2)
              if norm(z) and any(majorant(z, r, s) for s in signs)}
    nu, directions, lengths = chords(points, 2*radius+1)
    translated = Counter()
    for (i, j), count in nu.items():
        for u, v in points:
            translated[u+i, v+j] += count
    off = sum(translated[z] for z in points)
    vectors, records = Counter(), set()
    for y, z in product(points, repeat=2):
        w = subtract(z, y)
        vectors[norm(y), w] += 1
        if norm(w):
            records.add((norm(y), norm(w)))
    assert sum(x*x for x in vectors.values()) == len(points)**2 + off
    assert len(records) <= len(vectors) - len({norm(y) for y in points})
    total, removed = 0, [0, 0]
    for sign in signs:
        coefficient, freq = spectrum(r, sign)
        cuts = projections(freq, sign, directions, lengths)
        removed = [a+b for a, b in zip(removed, cuts)]
        direct = sum(count*majorant(t, r, sign) for t, count in translated.items())
        # Sum nontrivial local characters exactly. For each support
        # CRT factors the trace into p-1 on hits and -1 on misses.
        rhs = sum(c*sum(count*prod(p-1 if hit(t, p, sign) else -1
                                  for p in support)
                        for t, count in translated.items())
                  for support, c in coefficient.items())
        assert direct == rhs
        total += direct
    assert total >= off > 0
    print("r", r, "points", len(points), "chords", sum(nu.values()),
          "vectors incl diagonal", len(vectors), "injective lengths", len(records))
    print("off-diagonal", off, "majorant", total, "excluded frequencies", removed)
    return removed


if __name__ == "__main__":
    excluded = [check(24, 1), check(24, 2)]
    assert all(map(sum, zip(*excluded)))
