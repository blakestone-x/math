"""Check the asymmetric local comparisons on finite distributions."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import prod


def test_asymmetry():
    primes = (2, 3, 5, 7)
    a = (0, 1, 1, 3)
    b = (1, 0, 2, 4)
    x = list(product(*(range(p) for p in primes)))
    y = [t for t in x if t[0] or t[3] < 2]
    x = [t for t in x if t[1] != 2 or t[2] == 0]
    sets = [s for i in range(5) for s in combinations(range(4), i)]
    scale = F(11, 10)

    def profile(points, opposite):
        tables = {}
        for s in sets:
            weight = F(prod(primes[i] for i in s), len(points))
            counts = Counter(tuple(t[i] for i in s) for t in points)
            tables[s] = {t: counts[tuple(t[i] for i in s)]*weight
                         for t in points}
        records = {}
        for t in points:
            records[t] = {s for s in sets[1:] if all(
                tables[s][t] > scale*tables[r][t]
                for r in sets if set(r) < set(s))}
        kept = [t for t in points if all(opposite[i] for s in records[t] for i in s)]
        assert kept and len(kept) < len(points)
        return records, kept

    rx, xx = profile(x, b)
    ry, yy = profile(y, a)
    counts = Counter()
    for u, v in product(xx, yy):
        if rx[u] & ry[v]:
            continue
        counts[tuple((a[i]*u[i]-b[i]*v[i]) % p
                     for i, p in enumerate(primes))] += 1
    peak = F(max(counts.values())*prod(primes), len(x)*len(y))
    assert peak <= scale**8
    print("inputs before and after step exclusions", len(x), len(y), len(xx), len(yy))
    print("allowed pairs", sum(counts.values()), "maximum relative atom", peak)


def test_frozen():
    moduli = (4, 9, 5)
    linear = ((1, 2), (1, 0), (0, 3))
    relative = []
    for p, (a, b) in zip(moduli, linear):
        full = Counter((a*s+b*t) % p for s, t in product(range(p), repeat=2))
        assert sorted(full.values()) == [p]*p
        frozen = Counter((a+b*t) % p for t in range(p))
        relative.append(max(frozen.values()))
    cost = prod(p for p, (_, b) in zip(moduli, linear) if b % (2 if p == 4 else p) == 0)
    assert 1 < prod(relative) <= cost
    print("density ratio after freezing", prod(relative), "trivial cost", cost)


def test_weight():
    orders = (3, 2, 2, 1, 0)
    populations = (1, 1, 1, 90, 7)

    def popular(weights):
        return max(j for j in range(4) if 4*sum(
            w for w, e in zip(weights, orders) if e >= j) >= sum(weights))

    by_site = popular(populations)
    by_index = popular((1,)*5)
    assert (by_site, by_index) == (1, 2)
    print("popular order by site and by piece", by_site, by_index)


def test_layers():
    # In (3), let height use exponent 1/2 with factors logarithmic in L.
    cost = F(1, 8) + F(3, 4)
    middle = F(1, 2) - F(1, 8) - F(1, 2)*F(7, 8)
    last = F(1, 2) - F(3, 4)*F(7, 8)
    assert cost < 1 and max(middle, last) < 0
    print("cost and moment exponents", cost, middle, last)

    # L_0 = 2**8. The extra layers clear 17, leave one layer at
    # 19, and leave both layers at 67. Small primes clear entirely.
    initial = {2: 10, 13: 7, 17: 1, 19: 3, 67: 2}
    remains = {p: max(0, r-(r if p <= 16 else 2 if p <= 64 else 0))
               for p, r in initial.items()}
    assert remains == {2: 0, 13: 0, 17: 0, 19: 1, 67: 2}
    print("remaining factors", prod(p**r for p, r in remains.items()))


def test_spacing():
    primes = (53, 59, 61, 67, 71, 73, 79, 83, 89, 97)
    shift = F(13, 99)
    freqs = sorted((shift + F(7*r, p)) % 1 for p in primes for r in range(1, p))
    gap = min(y-x for x, y in zip(freqs, freqs[1:]+[1+freqs[0]]))
    assert gap >= F(1, 4*50**2)
    print("projected frequencies", len(freqs), "circular gap", gap)


if __name__ == "__main__":
    test_asymmetry()
    test_frozen()
    test_weight()
    test_layers()
    test_spacing()
