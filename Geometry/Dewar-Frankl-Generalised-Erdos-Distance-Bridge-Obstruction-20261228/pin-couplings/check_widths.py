"""Reproducible exact diagnostics for widths.md, with assertions enabled."""

from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt, prod

PRIMES = (5, 13, 17, 29)
ROOTS = {p: next(i for i in range(p) if (i*i+1) % p == 0) for p in PRIMES}


def subsets(values):
    values = tuple(values)
    for k in range(len(values)+1):
        yield from combinations(values, k)


def rational_rotations(limit):
    # First-quadrant denominator, including the positive real axis.
    for x in range(1, isqrt(limit)+1):
        for y in range(isqrt(limit-x*x)+1):
            q = x*x+y*y
            if gcd(x, y) != 1 or q % 2 == 0:
                continue
            sides = [(p, (x+r*y) % p == 0) for p, r in ROOTS.items() if q % p == 0]
            a, b = x*x-y*y, -2*x*y
            for _ in range(4):
                if a != q:
                    assert a*a+b*b == q*q and gcd(a, b, q) == 1
                    yield q, a, b, sides
                a, b = -b, a


def spacing(rotations):
    buckets = defaultdict(list)
    for q, a, b, signs in rotations:
        D = 2*(q-a)
        singular = [p for p in PRIMES if D % p == 0]
        for p in singular:
            assert q % p and D % (p*p) == 0 and (q-a) % p == b % p == 0
        for chosen in subsets(signs):
            for congruence in subsets(singular):
                if not congruence:
                    continue
                buckets[q.bit_length(), chosen, prod(congruence)].append((q, a, b))
    comparisons = peeled = 0
    for (_, signs, f), group in buckets.items():
        d = prod(p for p, _ in signs)
        for (q, a, b), (r, c, e) in combinations(group, 2):
            assert d*d*f*f*q*r <= (a*r-c*q)**2+(b*r-e*q)**2
            comparisons += 1
            peeled += bool(signs)
    assert peeled > 0
    print("nonidentity rotations", len(rotations), "spacing pairs", comparisons,
          "with nonempty common signed part", peeled)


def expansion(rotations):
    cases = 0
    profiles = [(1, 169, 3, 4), (25, 1, 67, 3), (5, 13, 17, 29)]
    for left, right in product(profiles, repeat=2):
        m, n = dict(zip(PRIMES, left)), dict(zip(PRIMES, right))
        a = {p: min(F(p), F(n[p], m[p])) for p in PRIMES if n[p] > m[p]}
        b = {p: F(m[p], n[p]) for p in PRIMES if m[p] > n[p]}
        both = prod(b.values())
        terms = [(prod(i), prod(j), prod(a[p]-1 for p in i)*prod(b[p]-1 for p in j))
                 for i in subsets(a) for j in subsets(b)]
        for q, real, _, _ in rotations:
            D = 2*(q-real)
            lhs = prod(a[p] for p in a if q % p == 0)
            lhs *= prod(1/b[p] for p in b if D % p != 0)
            assert lhs*both == sum(c for d, f, c in terms if q % d == D % f == 0)
            cases += 1
    print("profile product expansions", cases)


def directions():
    # Rational square roots make the local factors exact. These large
    # parameters exercise inequalities as real variables, with C2=3.
    count = 0
    for root in (2**512, 2**640):
        p = root**2
        for x in (1, F(p+1, p), 2, root, p-1, p, p+1, p*p):
            v = F(min(x, p)-1)
            fhalf, fzero = 1+3*v/root, 1+3*v/p
            gone, ghalf = (1+F(x-1)/p)/x, (1+F(x-1)/root)/x
            assert (fhalf*gone)**8*x <= 1 and ghalf**8*x <= 1
            assert fzero**256 <= x
            count += 1
    choices = 0
    for tj, tl, nj, nl in product((1, 2, 5, 65, 100), repeat=4):
        if tj**512*nj >= tl**512*nl:
            assert tl**512*max(nj, nl) <= tj**512*nj**2
            choices += 1
    print("local power checks", count, "ordered endpoint costs", choices)


def local():
    p = 5
    plane = list(product(range(p), repeat=2))
    families = [
        [(0, 0)], [(a, 0) for a in range(p)], [(0, b) for b in range(p)],
        [(a, a*a % p) for a in range(p)], plane, plane[::3],
        [(a, b) for a, b in plane if a or b],
    ]
    count = free = 0
    for pin, output, endpoint in product(families, repeat=3):
        for side, r in product((0, 1), (1, 2, 3)):
            # Order r in one direction, opposite order on the other.
            # Higher digits leave a fraction p^(1-r) after agreement
            # of the low digit. Each expanded output digit then has
            # probability 1/p. Contraction fixes the other digit.
            hits = 0
            for x, z in product(pin, endpoint):
                if x[side] == z[side]:
                    hits += sum(y[1-side] == x[1-side] for y in output)
            cost = F(hits, len(pin)*len(endpoint)*p**r)
            assert cost <= min(F(len(output), len(pin)), p)/p**r
            free += cost == 1
            count += 1
        for unit in range(2, p):
            hits = 0
            for x, z in product(pin, endpoint):
                y = ((x[0]+unit*(z[0]-x[0])) % p,
                     (x[1]+pow(unit, -1, p)*(z[1]-x[1])) % p)
                hits += y in output
            assert hits <= min(len(pin), len(output))*len(endpoint)
            count += 1
    assert free > 0
    print("local conditional costs", count, "changes of cost one", free)


if __name__ == "__main__":
    rotations = list(rational_rotations(1200))
    spacing(rotations)
    expansion(rotations)
    directions()
    local()
