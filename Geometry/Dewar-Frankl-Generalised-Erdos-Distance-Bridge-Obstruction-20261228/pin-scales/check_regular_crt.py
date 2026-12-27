"""Exact local identities of regular-crt.md, not an asymptotic check."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product


def subsets(a):
    for n in range(1, len(a)+1):
        for choice in combinations(a, n):
            yield set(choice)


def transformed(p, r, multiplier, allowed):
    # At the changed prime p the local multiplier is (p,1/p).
    # At r use one unchanged coordinate. Its other coordinate may be fixed at zero.
    # The map 1-u at r may be singular, including identically zero.
    fibers = defaultdict(set)
    for g, a, b in allowed:
        fibers[g].add((a, b))
    T = list(fibers)
    size = len(allowed)
    load = F(len(T)*max(map(len, fibers.values())), size)
    graph = set()
    naive = 0
    for v, w in product(T, repeat=2):
        h = (v + multiplier*(w-v)) % r
        naive += len(fibers[w])*len(fibers[h])
        for (a, b), (c, d) in product(fibers[w], fibers[h]):
            # A = -u/(1-u) reduces to (0,1) at p.
            if (c, b) in fibers[v]:
                graph.add(((v, c, b), (w, a, b), (h, c, d)))
    assert len(graph) <= naive <= size**2*load
    return graph, load


def direct(p, r, multiplier, allowed):
    # Enumerate both extra digits in the expanding coordinate.
    # Contracting-coordinate extra digits do not affect the outcome.
    count = defaultdict(int)
    for x, y in product(allowed, repeat=2):
        v, a, b = x
        w, c, d = y
        for i, j in product(range(p), repeat=2):
            den = d+j*p-b-i*p
            if den % p:
                continue
            z = ((v+multiplier*(w-v)) % r, (a+p*(c-a)) % p, (b+den//p) % p)
            if z in allowed:
                count[x, y, z] += 1
    return count


def run():
    p, r = 5, 13
    sample = list(product(range(2), range(2), range(2)))
    total = lifts = 0
    for allowed in subsets(sample):
        for multiplier in (1, 2, 7, 12):
            graph, load = transformed(p, r, multiplier, allowed)
            count = direct(p, r, multiplier, allowed)
            assert count == {triple: p for triple in graph}
            assert F(sum(count.values()), len(allowed)**2 * p**2) <= load/p
            total += 1
            lifts += len(allowed)**2 * p**2
    print("Masks and multipliers", total, "lift pairs", lifts)

    # H has full first coordinate at 5 and full unchanged projection at 13.
    # Couple the two primes by deleting a few elements and inserting outliers.
    H = set(product(range(r), range(p), (0,)))
    extras = [(0, 0, 1), (2, 3, 2), (4, 4, 4), (0, 1, 1)]
    total = outside = 0
    for k in range(6):
        for add in subsets(extras):
            S = (H - set(sorted(H)[:k])) | add
            d = F(len(H ^ S), len(S))
            assert d <= F(1, 4)
            for u in (1, 2, 7, 12):
                graph, load = transformed(p, r, u, S)
                failures = [t for t in graph if any(x not in H for x in t)]
                outside += len(failures)
                assert len(failures) <= 4*d*load*len(S)**2
                total += 1
    assert outside
    print("Near-coset cases", total, "exceptional transformed triples", outside)
    print("PASS")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    run()
