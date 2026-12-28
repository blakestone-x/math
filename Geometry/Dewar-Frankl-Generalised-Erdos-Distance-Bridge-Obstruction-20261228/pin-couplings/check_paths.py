"""Exact local calculations for paths.md. Run with assertions enabled."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod


def projected(law, side):
    mass, width = Counter(), Counter()
    for s, (prob, weight) in law.items():
        assert prob > 0 and 0 <= weight <= 1
        key = s if side is None else s[side]
        mass[key] += prob * weight
        width[key] = max(width[key], weight)
    return max(mass.values()), sum(width.values())


def laws(d):
    plane = list(product(range(d), repeat=2))
    # The last law is nonuniform with some zero weights.
    den = sum(1 + (i + 3*j) % 7 for i, j in plane)
    return [
        {s: (F(1, d*d), F(1)) for s in plane},
        {(i, (2*i+1) % d): (F(1, d), F(1)) for i in range(d)},
        {(0, j): (F(1, d), F(1)) for j in range(d)},
        {(i, 0): (F(1, d), F(1)) for i in range(d)},
        {(i, j): (F(1+(i+3*j) % 7, den), F((3*i+j) % 5, 4))
         for i, j in plane},
    ]


def lifts(p, k, r, side, unit):
    d, step = p**k, p**r
    inverse = pow(unit, -1, d)
    ls = laws(d)
    # Permutation graph and plane have identical one-dimensional laws.
    for pi in (0, 1, None):
        vals = [projected(law, pi) for law in ls[:2]]
        assert max(v for v, w in vals)*max(w for v, w in vals) == (
            d if pi is None else 1)
    stats = Counter()
    for y in [(0, 0), (p+2, step+1), (2*d+1, d-1)]:
        # There are step lifts of the expanding input per symbol.
        # Contracting-side lift digits have no effect. All other
        # expanding inputs fail integrality and contribute zero.
        moves = []
        for i in range(y[side] % step, d*step, step):
            for j in range(d):
                a = (i+unit*((y[side]-i)//step)) % d
                b = (j+step*inverse*(y[1-side]-j)) % d
                x, z = (i % d, j), (a, b)
                moves.append((x[::-1], z[::-1]) if side else (x, z))
        assert len(moves) == d*d == len({z for x, z in moves})
        for g, h in product(ls, repeat=2):
            cost = sum(g[x][0]*g[x][1]*h[z][1]/step
                       for x, z in moves if x in g and z in h)
            for pi in (side, None, 1-side):
                bound = projected(g, pi)[0]*projected(h, pi)[1]/step
                if pi == 1-side:
                    stats["wrong side fails"] += int(cost > bound)
                    continue
                assert cost <= bound
                stats["bounds"] += 1
                stats["nonzero equality"] += int(0 < cost == bound)
            if g is ls[0] and h is ls[0]:
                assert cost == F(1, step)
    return stats


def budgets():
    # Exact stand-ins for p^(e/2), no floating point logarithms.
    checks = 0
    for d, scale, rate in product((5, 13), (F(1, 17), F(1, 3), F(1)),
                                  (F(1), F(9, 8), F(2))):
        for law in laws(d):
            weighted = {s: (f, min(F(1), f*rate/scale, scale*rate/f))
                        for s, (f, _) in law.items()}
            v, w = projected(weighted, None)
            assert v <= scale*rate and w <= rate/scale
            checks += 1
    paths = list(product((F(1), F(3, 4), F(1, 5)), repeat=4))
    cases = 0
    # For each scale and subset the pin and output each cost at most
    # their prefix product in increasing prime order.
    for size in range(1, 5):
        for bits in product((0, 1), repeat=size-1):
            changed = [i for i, b in enumerate(bits + (1,)) if b]
            for row in paths:
                assert prod(row[i] for i in changed) >= prod(row[:size])
                cases += 1
    print("baseline bounds", checks, "changed subsets on paths", cases)


def scales():
    a, tau, b, beta = F(1, 8), F(1, 16), F(1, 40), F(4, 5)
    e, budget, loss = F(1, 10**5), F(9, 500), F(1, 400)
    cutoff, tail = F(9, 50), F(9, 20)
    assert tau > b and 6*(b-budget) > b and beta + budget < 1
    assert beta > cutoff+b and cutoff/2 - 3*b == F(3, 200)
    assert tail - cutoff == F(27, 100) > max(cutoff, 6*e)
    assert tail < beta - 2*a - b == F(21, 40)
    assert tail < beta - 2*b == F(3, 4)
    assert min(1-beta, b-loss, tau)/4 == F(9, 1600)
    for c, lam, t in [(F(4, 1000), e, F(12, 1000)),
                      (F(992, 1000), F(8, 1000), F(20, 1000))]:
        raw = 2*e + 2*lam - t*c
        assert raw < 0 < raw+t < budget
    print("threshold", (b-loss)/4, "tail", tail-cutoff,
          "mismatch", beta-2*a-b, "gain", cutoff/2-3*b)


if __name__ == "__main__":
    totals = Counter()
    for k, r in [(1, 1), (1, 2), (2, 1), (2, 2), (2, 3)]:
        for side, unit in product((0, 1), (1, 2, 7)):
            totals.update(lifts(5, k, r, side, unit))
    assert all(totals.values())
    print("lift comparisons", dict(sorted(totals.items())))
    budgets()
    scales()
