"""Exact finite diagnostics for selector.md. Python 3.10+, no dependencies."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod


def split_coordinates(p):
    root = next(r for r in range(1, p) if (r*r + 1) % p == 0)
    table = {}
    for a, b in product(range(p), repeat=2):
        pair = ((a + root*b) % p, (a - root*b) % p)
        table[pair] = (a, b)
    assert len(table) == p*p
    return table


def example():
    primes = (17, 13)  # all split primes in [10,20), descending
    count = prod(2*p*p for p in primes)
    k = 0
    while 3**(2*k) < count:
        k += 1
    selector_modulus = 3**k
    moduli = (selector_modulus, *primes)
    q = prod(moduli)
    side = q*q
    crt = [(q//d)*pow(q//d, -1, d) for d in moduli]
    table = {p: split_coordinates(p) for p in primes}
    joint = Counter()
    original = [Counter() for _ in primes]
    uniform_cover = [Counter() for _ in primes]
    hits = [0, 0]
    zeros, cover_zeros = Counter(), Counter()
    partial = set()
    zero = (0, 0)
    for j in range(count):
        selector = (j % selector_modulus, j // selector_modulus)
        assert selector[1] < selector_modulus
        x, w = [], []
        n = j
        for i, p in enumerate(primes):
            n, index = divmod(n, 2*p*p)
            bit, vec = divmod(index, p*p)
            vector = (vec % p, vec // p)
            x.append(vector if bit else zero)
            w.append(vector)
            original[i][x[-1]] += 1
            uniform_cover[i][vector] += 1
        assert n == 0
        # Build an actual Gaussian residue, then recover every coordinate.
        parts = [selector] + [table[p][v] for p, v in zip(primes, x)]
        a, b = (sum(e*r for e, r in zip(crt, column)) % q for column in zip(*parts))
        assert all((a % d, b % d) == part for d, part in zip(moduli, parts))
        assert a % selector_modulus + selector_modulus*(b % selector_modulus) == j
        joint[tuple(x)] += 1
        # Two masks using the same selectors. The first forces zero always,
        # the second uses the full vector regardless of the bit.
        hits[0] += all(z == zero for z in x)
        hits[1] += x == w
        zeros[x.count(zero)] += 1
        cover_zeros[w.count(zero)] += 1
        if j % 5 == 0 or x.count(zero) == 2:
            partial.add((j, *x))

    masses = []
    for i, p in enumerate(primes):
        law = original[i]
        assert len(law) == p*p
        mass = F(1 + p*p, 2*p*p)
        masses.append(mass)
        assert F(law[zero], count) == mass
        assert all(2*p*p*v == count for key, v in law.items() if key != zero)
        for axis in (0, 1):
            marg = Counter()
            for key, v in law.items():
                marg[key[axis]] += v
            assert len(marg) == p and F(marg[0], count) == F(1+p, 2*p)
        assert len(uniform_cover[i]) == p*p
        assert max(uniform_cover[i].values())*p*p == count
    assert len(joint) == prod(p*p for p in primes)
    assert all(prod(law[v] for law, v in zip(original, key)) == count*amount
               for key, amount in joint.items())
    assert F(hits[0], count) == prod(masses)
    h = len(primes)
    assert hits[1] <= (sum(n for z, n in zeros.items() if 4*z < h)
                       + sum(n for z, n in cover_zeros.items() if 4*z >= h))
    assert sum(z*n for z, n in cover_zeros.items()) == sum(count//(p*p) for p in primes)
    print("N, k, Q, m:", count, k, q, side)
    print("Joint symbols, independent counts verified:", len(joint))
    print("Zero-pair masses:", *(str(m) for m in masses))
    print("Common fractions for zero and uniform masks:", *(F(a, count) for a in hits))
    print("Zero counts in S and uniform mask:", sorted(zeros.items()), sorted(cover_zeros.items()))

    # Try every partition of the three prime powers on a proper positive fraction.
    partitions = (((0, 1, 2),), ((0, 1), (2,)), ((0, 2), (1,)),
                  ((0,), (1, 2)), ((0,), (1,), (2,)))
    ratios = []
    for blocks in partitions:
        sizes = [len({tuple(row[i] for i in block) for row in partial}) for block in blocks]
        assert sizes[0] == len(partial)
        bound = F(len(partial), count)**2
        for i, mass in enumerate(masses, 1):
            if i not in blocks[0]:
                bound /= mass
        ratio = F(prod(sizes), count)
        assert ratio >= bound
        ratios.append(ratio)
    print("Partial selector count, partitions verified:", len(partial), len(ratios))
    print("Product ratios:", *(str(a) for a in ratios))


def law_checks():
    # Distant from every singleton is stronger than having width >= 2.
    for p in (13, 17, 97):
        tiny = F(1, p)
        assert (2*tiny)**8 * p <= 1
        assert 2*(1-tiny) < 2
        # A uniform pair of distinct symbols is far from any coset. Its
        # distance to a singleton is at least 1, to larger cosets >= 2-4/p.
        assert (2-F(4, p)) > 1
        assert (2*(1-F(1, 2)))**8 * p > 1
        # A uniform line also has no near singleton.
        assert (2*(1-F(1, p)))**8 * p > 1
    # Three adaptive binary transitions, plus two uniform line transitions.
    # A prefix-dependent prescribed child must be hit at every step.
    widths = (2, 13, 2, 17, 2)
    paths = list(product(*(range(d) for d in widths)))
    hits = sum(all(digit == (1+sum(path[:i])) % widths[i]
                   for i, digit in enumerate(path)) for path in paths)
    probability = F(hits, len(paths))
    assert probability == prod(F(1, d) for d in widths)
    print("Adaptive prescribed-path probability:", probability)


if __name__ == "__main__":
    assert __debug__
    example()
    law_checks()
