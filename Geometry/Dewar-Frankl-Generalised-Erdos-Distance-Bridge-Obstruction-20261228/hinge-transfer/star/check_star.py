"""Exact finite checks for the three-arm notes. Python 3.10+, no dependencies.

Uses squared lengths. These tests do not verify asymptotic estimates.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import prod


def margins():
    # ln(2) = 2 atanh(1/3), with a geometric upper tail
    lo = sum(Q(2, (2*i+1)*3**(2*i+1)) for i in range(12))
    hi = lo + Q(2, 25*3**25)*Q(9, 8)
    assert Q(".6931471805") < lo < hi < Q(".6931471806") < Q(".7")
    # Divide the error by Delta. I<.154, Delta<.194, a and delta_1 <= Delta/100.
    assert (1-Q("5.59")/100-10*hi/10**7 >
            Q(".5")+(4*Q(".154")+Q(".194")/2)/100)
    assert (Q(4, 3)-Q(".09")/10**5-2*Q(".195"))/Q("6.006") > Q(".156") > (1-lo)/2
    assert Q("6.006")*Q(3, 5) == Q("3.6036")
    assert Q(".21")*3 + Q(".12") + Q(".45") == Q("1.20")
    assert Q(".45")-Q("6.006")*Q(".05") > 0
    assert Q(".4")-Q(".21")-Q(".04")-Q("2.02")*Q(".05") > 0
    assert 4*116 + 110 == 574
    assert 2*574 - 1200 - 9*50 == -502
    assert 3*Q("6.006")-1 == Q("17.018")
    assert Q(".02")*Q("6.006")+Q(11480, 10**8) == Q(".1202348") < Q("1.8")/13
    assert Q(1, 2)+Q(1, 4)+Q(1, 4) == 1
    assert 2*Q(1, 3)+Q(4, 3) == 2
    for k in [4, 5, 6, 25, 1000]:
        r = Q(1, 2)+Q(1, 6*(k-3))
        assert Q(k, 2)-(k-3)*r == Q(4, 3)
    print("Rational margins passed, including log 2, first-box and rectangle thresholds")


def lengths(points):
    return {(i, j): sum((a-b)**2 for a, b in zip(points[i], points[j]))
            for i, j in permutations(range(len(points)), 2)}


def projection():
    grid = list(product(range(3), repeat=2))
    cases = 0
    for n in range(4, len(grid)+1):
        for pts in combinations(grid, n):
            d = lengths(pts)
            stars = {(d[x, i], d[x, j], d[x, k])
                     for x, i, j, k in permutations(range(n), 4)}
            radial = [{d[x, i] for i in range(n) if i != x} for x in range(n)]
            relaxed = set().union(*(set(product(a, repeat=3)) for a in radial))
            assert stars <= relaxed and len(relaxed) <= 27*len(stars)
            for h in range(3, n):
                pins = [x for x, row in enumerate(radial) if len(row) >= h]
                pairs = {(d[x, i], d[x, j]) for x, i, j in permutations(pins, 3)}
                assert len(stars) >= len(pairs)*(h-2)
                cases += 1
    print("Hinge projection at all thresholds on all subsets of a 3 by 3 grid:", cases)


def orientation():
    # At weights 1 in both directions, grouped lengths on each square subset
    # with equal endpoint statistics are stationary. Also try integral or
    # half-integral per-edge shifts, retaining every exact stationary point.
    pts = list(product(range(2), repeat=2))
    d = lengths(pts)
    edges = list(combinations(range(4), 2))
    accepted = 0
    # Integer numerators, common denominator 2. Omit normalizing powers of n.
    for shift in product(range(5), repeat=6):
        w = {}
        for (x, y), k in zip(edges, shift):
            w[x, y], w[y, x] = k, 4-k
        p = {r: [sum(w[x, y] for y in range(4) if d.get((x, y)) == r)
                 for x in range(4)] for r in set(d.values())}
        D = {(x, a): sum(row[x]*row[a] for row in p.values())
             for x, a in product(range(4), repeat=2)}
        K = {key: val**2 for key, val in D.items()}
        g = {(r, x): sum(K[x, a]*row[a] for a in range(4))
             for r, row in p.items() for x in range(4)}
        if any(w[x, y] and g[r, x] > g[r, y] for (x, y), r in d.items()):
            continue
        accepted += 1
        M = sum(t**3 for t in D.values())
        q = sum(sum(row)**2 for row in p.values())
        assert M == sum(row[x]*g[r, x] for r, row in p.items() for x in range(4))
        rhs = sum(w[x, y]*w[a, b]*K[x, a]*K[y, b]
                  for (x, y), r in d.items() for (a, b), s in d.items() if r == s)
        assert M**2 <= q*rhs
    assert accepted > 1
    print("Square orientation checks among 5^6 weight assignments, stationary:", accepted)


def gram(samples, d, n, colored):
    counts = [Counter() for _ in range(n)]
    for (x, y), (mass, label) in samples.items():
        counts[x][(d[x, y], label if colored else 0)] += mass
    return {(x, z): sum(value*counts[z][key] for key, value in counts[x].items())
            for x, z in product(range(n), repeat=2)}


def core_tests():
    points = list(product(range(2), range(3)))
    n = len(points)
    d = lengths(points)
    choices = [{(x, y): (1, (x+2*y+i) % 2) for x, y in d
                if (x+y+i) % 3 or y == 5} for i in range(3)]
    avg = {e: (Q(sum(e in c for c in choices), 3), 0) for e in d}
    U = gram(avg, d, n, False)
    G = [gram(c, d, n, True) for c in choices]
    # Pairing PSD domination with Hadamard cubes, as in branching.md.
    assert sum(x**4 for x in U.values()) <= 2*sum(
        U[e]**3*Q(sum(g[e] for g in G), 3) for e in U)
    assert sum(x**4 for x in U.values()) <= 16*max(sum(x**4 for x in g.values()) for g in G)
    V = G[0]
    # Mixed moment bound cubed and then squared, with all n^2 factors cancelled.
    lhs = sum(U[e]*V[e]**2 for e in U)
    rhs = (sum(U.values())**2 * 2**4 *
           max(sum(x**4 for x in g.values()) for g in G) *
           sum(x**4 for x in V.values())**3)
    assert lhs**6 <= rhs

    for terminals in [(0, 0, 0), (0, 1, 1), (0, 1, 2)]:
        by_triangle = defaultdict(list)
        full = Counter()
        injective = Counter()
        for triple in permutations(range(n), 3):
            if triple[0] >= 4:
                continue
            a, b, c = triple
            tag = (d[a, b], d[b, c], d[c, a])
            by_triangle[tag].append(triple)
            centers = [triple[j] for j in terminals]
            family = [avg, choices[0], choices[0]]
            for leaves in product(range(n), repeat=3):
                arms = list(zip(centers, leaves))
                if not all(e in f for e, f in zip(arms, family)):
                    continue
                mass = prod(f[e][0] for e, f in zip(arms, family))
                word = tag + tuple((d[e], f[e][1]) for e, f in zip(arms, family))
                full[word] += mass
                if len(set(triple + leaves)) == 6:
                    injective[word] += mass
        comparison = sum(prod(g[x[i], y[i]] for i, g in zip(terminals, [U, V, V]))
                         for group in by_triangle.values() for x, y in product(group, repeat=2))
        assert comparison == sum(z*z for z in full.values())
        assert 0 < sum(z*z for z in injective.values()) <= comparison
        assert sum(injective.values())**2 <= len(injective)*comparison
        print("Triangle attachments, colored injective records, relaxed pair mass:",
              terminals, len(injective), comparison)


if __name__ == "__main__":
    margins()
    projection()
    orientation()
    core_tests()
    print("Finite checks only. No asymptotic or arithmetic assertion was tested.")
