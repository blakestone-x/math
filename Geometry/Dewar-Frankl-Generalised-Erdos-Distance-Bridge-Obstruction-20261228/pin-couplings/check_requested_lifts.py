"""Finite checks for requested-lifts.md. Standard library only."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import floor, log


def schedules():
    cases, largest = 0, Q(0)
    for depth in range(1, 6):
        for rates in combinations_with_replacement(range(1, 7), depth):
            rates = [Q(2*i, 7) for i in reversed(rates)]
            for b in range(depth + 1):
                step = b + sum(rates)
                counts = defaultdict(Counter)
                charges = Counter()
                low = set()
                for t in range(18):
                    k = depth + floor(t*step)
                    assert k+b <= depth + floor((t+1)*step)
                    for i, rate in enumerate(rates, 1):
                        d = k+i
                        charges[d] += rate
                        counts[d][i] += 1
                        if i <= b:
                            assert d not in low
                            low.add(d)
                for row in counts.values():
                    hits = 0
                    for i in range(1, depth+1):
                        hits += row[i]
                        assert hits <= 1 + Q(i)/step
                assert max(charges.values()) <= rates[0] + sum(rates)/step <= 3
                largest = max(largest, max(charges.values()))
                cases += 1
    print("Schedules checked", cases, "largest accumulated multiplier", largest)


def adaptive():
    # Two high primes represented by binary prefix trees. Conditional
    # laws are coupled across primes even after fixing the piece.
    # Order: coarse c, low bit, then high bits a1, b1, a2, b2.
    masses = Counter()
    for x in product((0, 1), repeat=10):
        piece, a, b, aa, bb, low, i, j, ii, jj = x
        masses[x] = (1+3*(a == b == piece)) * (1+4*(low == i == j)) * (
            1+6*(ii == low != jj)) * (1+2*(aa == i and bb == j))
    total = sum(masses.values())
    full = tuple(range(10))
    coarse = full[:5]

    def proj(x, coords):
        return tuple(x[t] for t in coords)

    cache = {}
    def marginal(coords):
        if coords not in cache:
            out = Counter()
            for x, v in masses.items():
                out[proj(x, coords)] += v
            cache[coords] = out
        return cache[coords]

    def ratio(x, before, obs):
        den = marginal(before)[proj(x, before)]
        num = marginal(before+obs)[proj(x, before+obs)]
        return Q((2**len(obs))*num, den)

    increments = {}
    for t in range(5, 10):
        increments[t] = sum(v*log(ratio(x, full[:t], (t,))) for x, v in
                            masses.items())/total
    trees = ((1,), (2,), (1, 3), (2, 4))
    maxima = {i: max(marginal(idx).values())/total for i, idx in
              enumerate(trees, 6)}
    high = unconditional = 0.
    good = bad = 0
    for x, v in masses.items():
        lr = ratio(x, coarse, (5,))
        for y, u in marginal(coarse).items():
            req = tuple(i for i, idx in enumerate(trees, 6)
                        if proj(x, idx) == proj(y, idx))
            hr = ratio(x, full[:6], req)
            gr = ratio(x, coarse, req)
            assert lr*hr == ratio(x, coarse, (5,)+req)
            high += v*u*log(hr)/total**2
            unconditional += v*u*log(gr)/total**2
            if lr <= Q(3, 2) and hr <= 2:
                assert ratio(x, coarse, (5,)+req) <= 3
                good += v*u
            else:
                bad += v*u
    charge = sum(maxima[i]*increments[i] for i in range(6, 10))
    assert 0 < good < good+bad == total**2
    assert max(high, unconditional) <= charge + 1e-12
    print("Requested conditional, marginal KL and upper charge",
          *(f"{z:.6f}" for z in (high, unconditional, charge)))


def row():
    # Nonuniform low symbol laws depend on the high prefix.
    def mass(a, b):
        return Q(1 + ((a+b) % 3), 6)
    def clip(x):
        return min(1, Q(2, 3)/(1-x))
    def kernel(a, i, b, j):
        return int(i != j)*Q(3, 2)*clip(mass(b, i))*clip(mass(a, j))
    largest = Q(0)
    for a, i, mask in product(range(5), range(3), range(1, 32)):
        events = [b for b in range(5) if mask & 1 << b]
        for cutoff in (0, 1, 2):
            loss = Q(0)
            for b in events:
                for j in range(3):
                    k = Q(1)
                    if cutoff < 2:
                        k *= int(a != b)*Q(5, 4)
                    if cutoff == 0:
                        k *= kernel(a, i, b, j)
                    loss += k*mass(b, j)/5
            ratio = loss/Q(len(events), 5)
            assert ratio <= Q(5, 4)
            largest = max(largest, ratio)
    print("High-prefix event row ratio", largest)


def differences():
    # A pair survives if either input has bounded joint likelihood.
    moduli = (4, 3, 5)
    space = list(product(*(range(p) for p in moduli)))
    def prob(i):
        weights = [(1 + 25*(x[i] == x[2] == i)) *
                   (1 + 3*((x[0]+x[1]+x[2]) % 4 == i)) for x in space]
        return [Q(w, sum(weights)) for w in weights]
    f, g = prob(0), prob(1)
    out = Counter()
    good, both_bad = Q(0), Q(0)
    for x, px in zip(space, f):
        for y, py in zip(space, g):
            if min(px, py)*len(space) > 2:
                both_bad += px*py
                continue
            diff = tuple((a-b) % p for a, b, p in zip(x, y, moduli))
            out[diff] += px*py
            good += px*py
    assert good+both_bad == 1 and both_bad > 0
    assert max(out.values())*len(space) <= 4
    print("Difference peak relative to uniform", max(out.values())*len(space),
          "discarded mass", both_bad)


if __name__ == "__main__":
    schedules()
    adaptive()
    row()
    differences()
