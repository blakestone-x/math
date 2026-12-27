"""Finite identities in rows-real.md. Python 3.10+, standard library only.

These checks do not establish path-count asymptotics or sieve constants.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, product
from math import isqrt


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def mul(x, y):
    # Q(sqrt(2))
    return x[0]*y[0]+2*x[1]*y[1], x[0]*y[1]+x[1]*y[0]


def sq(x):
    return mul(x, x)


def integer(d):
    return Fraction(d), Fraction(0)


def check(rows):
    assert len(set(rows)) == len(rows)
    edges, left, right = [], Counter(), Counter()
    exceptions = Counter()
    for j, k, l in permutations(rows, 3):
        t = sq(sub(k, j))
        v = sq(sub(l, j))
        s = sq(sub(k, l))
        D = sub(t, v)
        if D[1] or D[0].denominator != 1 or not D[0]:
            continue
        assert sq(add(s, D)) == mul(integer(4), mul(s, t))
        assert sub(mul(integer(2), mul(sub(k, j), sub(l, j))), t) == sub(v, s)
        left[j, k, D] += 1
        right[k, l, D] += 1
        if s[1] and not t[1]:
            exceptions[k, l] += 1
            # The conjugate image of s must give the same rational t.
            assert mul(s, (s[0], -s[1])) == sq(D)
        edges.append((j, k, l, t, D))
    assert max(left.values()) <= 2 and max(right.values()) <= 1
    assert max(exceptions.values()) <= 2
    # Check all relevant horizontal differences and the divisor charge.
    matches = 0
    for j, k, l, t, D in edges:
        seen = set()
        for a, c in product(range(-12, 13), repeat=2):
            if D[0] == c*c-a*a:
                matches += 1
                assert (c-a)*(c+a) == D[0]
                assert add(t, integer(a*a)) == add(sq(sub(l, j)), integer(c*c))
                seen.add(a)
        divisors = sum(abs(int(D[0])) % i == 0 for i in range(1, abs(int(D[0]))+1))
        assert len(seen) <= 2*divisors
    assert matches > 0 and exceptions
    print("rows", len(rows), "triples", len(edges), "degree_exceptions",
          sum(exceptions.values()), "horizontal_matches", matches)


def test_maps():
    # f_E(s)=f_E(s') iff E^2=ss' for distinct nonzero s,s'.
    S = sorted({Fraction(i, j) for i in range(1, 13) for j in range(1, 5)})
    count = hits = 0
    for s, t in permutations(S, 2):
        for D in list(range(-8, 0)) + list(range(1, 9)):
            a, b = (s+D)**2/(4*s), (t+D)**2/(4*t)
            assert (a == b) == (s*t == D*D)
            assert s*s+(2*D-4*a)*s+D*D == 0
            assert (2*D-4*a)**2-4*D*D == 16*a*(a-D)
            count += 1
            hits += (a == b)
    print("map_checks", count, "label_collisions", hits)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    for step in (1, 2):
        check([(Fraction(a, step), Fraction(b, step)) for a, b in product(range(-3, 4), repeat=2)])
    test_maps()
    print("PASS")
