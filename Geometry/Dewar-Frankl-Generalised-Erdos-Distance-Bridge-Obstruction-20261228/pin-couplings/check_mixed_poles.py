"""Exact finite checks for mixed-poles.md. Standard library, Python 3.10+."""

from collections import Counter
from itertools import product


def valuation(n, p):
    assert n
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def split_orders(a, b, den, p):
    # For (a+ib)/den of unit norm, lift both square roots of -1 mod p.
    assert a*a + b*b == den*den
    roots = [r for r in range(p) if (r*r+1) % p == 0]
    assert len(roots) == 2
    orders = []
    for r in roots:
        t = p
        while t <= p**3:
            r, = [v for v in range(r, t*p, t) if (v*v+1) % (t*p) == 0]
            t *= p
        y = (a+b*r) % t
        assert y != 0
        orders.append(valuation(y, p)-valuation(den, p))
    return tuple(orders)


def cancellations():
    points = [(3, 4, 5), (5, 12, 13), (8, 15, 17), (20, 21, 29), (12, 35, 37)]
    primes = [p for _, _, p in points]
    records = []
    for a, b, p in points:
        profile = [split_orders(a, b, p, q) for q in primes]
        assert all(sum(pair) == 0 for pair in profile)
        assert all(sorted(pair) == ([-1, 1] if p == q else [0, 0])
                   for q, pair in zip(primes, profile))
        records.append(profile)
    assert len(set(map(tuple, records))) == len(points)
    print("Unit length, distinct split order records", len(records))
    # Hold the target fixed and test its integral projection at the pins.
    pins = [5*i for i in range(100)]
    heavy, rates = [], []
    for a, b, p in points:
        frequencies = Counter(x % p for x in pins)
        if 5*max(frequencies.values()) >= len(pins):
            heavy.append(p)
        r, = [r for r in range(p*p) if (1+r*r) % (p*p) == 0 and (a+b*r) % (p*p) == 0]
        hits = sum((a+b*r-p*x) % (p*p) == 0 for x in pins)
        assert hits == frequencies[0]
        if p not in heavy:
            assert 5*hits < len(pins)
        rates.append(hits)
    assert heavy == [5]
    print("Heavy pin primes", heavy, "cancellation counts out of 100", rates)


def expansion():
    # Test p*(x-y) = 0 mod p^2 with x integral and y = (1+p*v)/p
    # or (p^2*v)/p. The second coefficient can vanish entirely.
    p = 5
    q = p*p
    count = hits = 0
    for a, b in [(1, p), (p, q), (0, 1)]:
        for x, v in product(range(q), repeat=2):
            d = p*x - a - b*v
            terms = Counter((j*d) % q for j in range(q))
            terms[0] -= q*int(d % q == 0)
            # The difference polynomial is divisible by Phi_{p^2}
            # iff its coefficients are constant in each class mod p.
            assert all(terms[i] == terms[(i+p) % q] for i in range(q))
            count += 1
            hits += d % q == 0
    print("Auxiliary character expansions, congruence hits", count, hits)


def lifts():
    # p=5, s=1, k=2. Scaled projection matrix with invariant
    # factors 1 and p^2. Both fine digits must become free above k.
    p = 5
    q = p**2
    fine = Counter(((x+y) % (q*q), (x+(q+1)*y) % (q*q))
                   for x, y in product(range(q*q), repeat=2))
    coarse = Counter((x % q, y % q) for x, y in fine)
    assert len(coarse) == q and all(x == y for x, y in coarse)
    assert set(coarse.values()) == {q*q} and set(fine.values()) == {q}
    print("Coarse pairs, lifts per pair, preimages per lift", len(coarse), q*q, q)


if __name__ == "__main__":
    cancellations()
    expansion()
    lifts()
