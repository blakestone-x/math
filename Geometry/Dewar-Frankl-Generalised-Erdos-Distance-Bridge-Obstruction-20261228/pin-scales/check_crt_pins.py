"""Finite checks for crt-pins.md. No asymptotic claim is tested by finite examples."""
from collections import Counter
from itertools import product
from random import Random
from math import gcd
from fractions import Fraction


def transform_test(p, k, r, S, a, swap):
    # First coordinate expanded by p^r and second contracted, or vice versa.
    n = p**k
    t = p**r
    assert gcd(a, p) == 1
    if swap:
        S = {(y, x) for x, y in S}
    inv_a = pow(a, -1, n)
    # Compare the entire distribution of residue triples, not just the mean.
    forward, backward = Counter(), Counter()
    for x, y in product(S, repeat=2):
        d = y[0]-x[0]
        if d % t:
            continue
        for j in range(t):  # difference of the extra r digits
            z = ((x[0]+a*((d+j*n)//t)) % n,
                 (x[1]+t*inv_a*(y[1]-x[1])) % n)
            if z in S:
                forward[x, y, z] += 1
    # If r>k the divisibility check must be performed on the lift.
    assert r <= k
    for y, z in product(S, repeat=2):
        x = ((t*z[0]-a*y[0])*pow(t-a, -1, n) % n,
             (a*z[1]-t*y[1])*pow(a-t, -1, n) % n)
        if x in S:
            backward[x, y, z] += 1
    assert forward == backward
    assert sum(forward.values()) <= len(S)**2
    return len(S)**2*t, len(backward)


def local():
    rng = Random(604)
    trials = lifts = transitions = unit_checks = 0
    for p, k in [(5, 1), (5, 2), (13, 1)]:
        n = p**k
        full = list(product(range(n), repeat=2))
        masks = [{(i, (i*b+1) % n) for i in range(n)} for b in (0, 1, p)]
        masks += [set(rng.sample(full, rng.randrange(2, min(75, len(full))))) for _ in range(18)]
        for S in masks:
            for r, a, swap in product(range(1, k+1), (1, 2, 3, 4), (False, True)):
                count, hits = transform_test(p, k, r, S, a, swap)
                trials += 1
                lifts += count
                transitions += hits
            differences = Counter(((x[0]-y[0]) % n, (x[1]-y[1]) % n)
                                  for x, y in product(S, repeat=2))
            energy = sum(v*v for v in differences.values())
            for a in range(2, p):
                b = pow(a, -1, n)
                hits = sum(((x[0]+a*(y[0]-x[0])) % n, (x[1]+b*(y[1]-x[1])) % n) in S
                           for x, y in product(S, repeat=2))
                assert hits**2 <= energy*len(S)
                unit_checks += 1
    print(f"Local maps {trials}, lift cases {lifts}, successful triples {transitions}")
    print(f"Unit interpolation energy comparisons {unit_checks}")


def valuation(a, p):
    assert a > 0
    v = 0
    while a % p == 0:
        v += 1
        a //= p
    return v


def split_order(x, y, p, root):
    # Hensel lift, even when x and y have a common factor.
    bound = x*x+y*y
    h, k = p, 1
    while (x + root*y) % h == 0:
        assert h <= bound
        root += h * ((-((root*root+1)//h)*pow(2*root, -1, p)) % p)
        h *= p
        k += 1
    return k-1


def gaussian():
    primes = [(5, 2), (13, 5), (17, 4), (29, 12), (37, 6), (41, 9)]
    classes = {}
    for x, y in product(range(-32, 33), repeat=2):
        t = x*x+y*y
        if not t:
            continue
        for p, r in primes:
            assert (1+r*r) % p == 0
            assert split_order(x, y, p, r)+split_order(x, y, p, p-r) == valuation(t, p)
        classes.setdefault(t, []).append((x, y))
    rotations = {}
    comparisons = 0
    for t, pairs in classes.items():
        for (x, y), (a, b) in product(pairs, repeat=2):
            c, s = a*x+b*y, b*x-a*y
            q = t // gcd(t, gcd(c, s))
            rotations.setdefault(q, set()).add((Fraction(c,t), Fraction(s,t)))
            for p, r in primes:
                j = abs(split_order(x, y, p, r)-split_order(a, b, p, r))
                assert j == valuation(q,p)
            comparisons += 1
    for q, U in rotations.items():
        factors = {p for p in range(2,q+1) if q % p == 0 and
                   all(p % j for j in range(2, int(p**0.5)+1))}
        assert all(p % 4 == 1 for p in factors)
        assert len(U) <= 4*2**len(factors)
    print(f"Gaussian ordered comparisons {comparisons}, denominator norms {len(rotations)}")


if __name__ == "__main__":
    local()
    gaussian()
    print("PASS")

