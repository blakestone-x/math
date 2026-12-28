"""Exact finite checks for slower-revelation.md. Run with Python 3."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import prod


def centered_score():
    # The full x law is independent on the displayed residue coordinates.
    # The y sample is correlated both across primes and across powers.
    moduli = (8, 9, 5, 7)
    sites = list(product(*(range(m) for m in moduli)))
    sample = [(u % 8, (u * u + 2) % 9, (3 * u + 1) % 5, (u + 2) % 7)
              for u in (0, 1, 4, 6, 7, 9, 12, 13, 14, 17, 22)]
    powers = [(0, r) for r in (2, 4, 8)] + [(1, r) for r in (3, 9)]
    supports = [u for j in range(3) for u in combinations((2, 3), j)]
    components = []
    # Multiply the indicators by the relevant modulus to work in integers.
    for u in supports:
        for p, r in powers:
            values = []
            for x in sites:
                values.append(sum((r * (x[p] % r == y[p] % r) - 1)
                                  * prod(moduli[i] * (x[i] == y[i]) - 1 for i in u)
                                  for y in sample))
            for i in u + (p,):
                sums = {}
                for x, v in zip(sites, values):
                    key = x[:i] + x[i+1:]
                    sums[key] = sums.get(key, 0) + v
                assert all(a == 0 for a in sums.values())
            components.append((u + (p,), values))

    killed = surviving = 0
    for ids in combinations_with_replacement(range(len(components)), 3):
        slots = sum((components[i][0] for i in ids), ())
        mixed = sum(a*b*c for a, b, c in zip(*(components[i][1] for i in ids)))
        if any(slots.count(p) == 1 for p in slots):
            assert mixed == 0
            killed += 1
        elif mixed:
            surviving += 1
    assert killed and surviving
    pair = Q(sum(a*b for a, b in zip(components[0][1], components[1][1])),
             len(sites)*len(sample)**2)
    assert pair and pair == Q(sum((2*(y[0] % 2 == z[0] % 2)-1)
                                  for y in sample for z in sample), len(sample)**2)
    print("Centered components, singleton triples, nonzero remaining triples",
          len(components), killed, surviving)
    print("Normalized mixed moment of scaled factors at 2 and 4", pair)

    # Check the constant term plus every support on a nonuniform source.
    # Weight the agreements by integers, distinct from their modulus.
    source = [i for i, x in enumerate(sites) if (x[0]+x[2]*x[3]-x[1]) % 13 < 3]
    exact = decomposed = 0
    for idx in source:
        x = sites[idx]
        base = sum((x[2] != y[2]) * (x[3] != y[3]) for y in sample)
        exact += sum((x[2] != y[2]) * (x[3] != y[3]) *
                     sum((p+2)*(x[p] % r == y[p] % r) for p, r in powers)
                     for y in sample)
        decomposed += base * sum(Q(p+2, r) for p, r in powers)
        for j, u in enumerate(supports):
            coeff = prod(Q(-1 if i in u else moduli[i]-1, moduli[i])
                         for i in (2, 3))
            for h, (p, r) in enumerate(powers):
                decomposed += coeff * Q(p+2, r) * components[j*len(powers)+h][1][idx]
    assert exact == decomposed
    print("Direct and expanded weighted score", exact, decomposed)


def digit_charges():
    count = 0
    peak = 0
    for denom in (3, 7):
        for masses in combinations_with_replacement(range(1, denom+1), 4):
            m = [Q(i, denom) for i in reversed(masses)]
            a = 2*sum(m)
            for slow, low in product((Q(1), Q(7, 3), Q(5), Q(17)), (0, 1, 4)):
                speed = a/slow + low
                starts = [len(m) + int(t*speed) for t in range(39)]
                charges = {}
                for t, k in enumerate(starts):
                    if t:
                        assert k >= starts[t-1] + low
                    for j, mass in enumerate(m, 1):
                        charges[k+j] = charges.get(k+j, 0) + 2*mass
                ratio = max(charges.values())/(2+slow)
                assert ratio <= 1
                peak = max(ratio, peak)
                count += 1
    print("Schedules, largest charge divided by 2+S", count, peak)


if __name__ == "__main__":
    centered_score()
    digit_charges()
