"""Finite checks for the two comparison costs in rational-residues.md."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, isqrt
from random import Random


def multiply(z, w):
    a, b = z
    c, d = w
    return a * c - b * d, a * d + b * c


def subtract(z, w):
    return z[0] - w[0], z[1] - w[1]


def project(z, modulus):
    return z[0] % modulus, z[1] % modulus


def divide_ramified(z):
    # Divide by 1+i for parameters with two odd entries.
    a, b = z
    return (a + b) // 2, (b - a) // 2


def test_mask(mask, modulus, a, b, events):
    assert gcd(a, b) == 1 and b > 0
    alpha, beta = (a, b), (a, -b)
    if a % 2 and b % 2:
        alpha, beta = map(divide_ramified, (alpha, beta))
    q = beta[0] ** 2 + beta[1] ** 2
    d = gcd(modulus, b)
    keep = modulus
    while gcd(keep, q) > 1:
        keep //= gcd(keep, q)
    s = len(mask)
    ordinary = Counter(project(x, d) for x in mask)
    # Try every allowed projection. The retained modulus must contain
    # all prime powers where 2b is singular, and no factor of q.
    f3_costs = []
    for retained in range(1, keep + 1):
        if keep % retained or gcd(retained, modulus // retained) != 1:
            continue
        if gcd(modulus // retained, 2*b) != 1:
            continue
        fibers = Counter(project(x, retained) for x in mask)
        f3_costs.append(Fraction(len(fibers)**2 * sum(j**3 for j in fibers.values()), s**3))
    f3sq = min(f3_costs)
    h3sq = Fraction(d**4 * sum(j**3 for j in ordinary.values()), s**3)
    h2 = Fraction(d**2 * sum(j**2 for j in ordinary.values()), s**2)
    assert h2**2 <= h3sq
    n_lifts = 0
    outcomes = Counter()
    # Count actual displacements over all q^2 lifts, with the first endpoint fixed.
    multiplier = multiply(alpha, (beta[0], -beta[1]))
    for x, y in product(mask, repeat=2):
        dx, dy = subtract(y, x)
        for r, t in product(range(q), repeat=2):
            n_lifts += 1
            i, j = multiply(multiplier, (dx + modulus*r, dy + modulus*t))
            if i % q == j % q == 0:
                z = project((x[0] + i//q, x[1] + j//q), modulus)
                if z in mask:
                    outcomes[x, y, z] += 1
    # Independently count all solutions of the congruence (5).
    predicted = Counter()
    difference = subtract(beta, alpha)
    for x, y, z in product(mask, repeat=3):
        left = multiply(beta, subtract(z, y))
        right = multiply(difference, subtract(x, y))
        if project(left, modulus) == project(right, modulus):
            assert project(y, d) == project(z, d)
            predicted[x, y, z] = q
    assert predicted == outcomes
    assert Fraction(len(predicted), s*s) <= 4*h2
    for e, f in product(events, repeat=2):
        size = sum(y in e and z in f for _, y, z in predicted)
        ratio = Fraction(size, s*s)
        event = Fraction(len(e)*len(f), s*s)
        # Fourth powers remove the fractional exponents in the endpoint estimates.
        assert ratio**4 <= f3sq**2 * event
        assert ratio**4 <= 4**4 * h3sq**2 * event
    return n_lifts, len(predicted), len(events)**2, f3sq < h3sq, h3sq < f3sq


def check_lattices():
    """Check the two parts of (13) separately on primitive vectors."""
    systems = marked = short = 0
    seen = set()
    for A, B in [(1, 1), (5, 13), (13, 5), (5, 17), (65, 7), (85, 3),
                 (13, 3), (97, 3), (109, 3), (17*13, 7)]:
        for t in range(A):
            if (t*t + 1) % A:
                continue
            systems += 1
            # The horizontal vector (A,0) supplies a finite search radius.
            best = (A*A, A, 0)
            for y in range(B, A + 1, B):
                for x in (t*y % A, t*y % A - A):
                    best = min(best, (x*x + y*y, x, y))
            norm, x, y = best
            line = set()
            for k in range(10):
                r = 1 << k
                off = 0
                for b in range(B, r + 1, B):
                    limit = isqrt(r*r-b*b)
                    for a in range(-limit + (t*b + limit) % A, limit+1, A):
                        if a*y != b*x:
                            off += 1
                        if gcd(a, b) != 1:
                            continue
                        q = (a*a + b*b) // (2 if a % 2 and b % 2 else 1)
                        assert q % A == 0 and gcd(q, b) == 1
                        if (A, B, a, b) not in seen:
                            marked += 1
                            seen.add((A, B, a, b))
                        if a*y == b*x:
                            line.add((a, b))
                            assert a*a+b*b >= max(A, B*B)
                assert off*A*B <= 6*r*r
                assert r*r >= norm or off == 0
                assert len(line) <= 1
            short += len(line)
    assert short and marked
    print("lattice_systems", systems)
    print("primitive_vectors", marked)
    print("primitive_short_line_vectors", short)


def main():
    rng = Random(270126)
    totals = Counter()
    for modulus in (5, 10, 12, 15, 20, 25, 26, 30, 45, 65):
        # A short grid, a random mask and an asymmetric union of two subgroups.
        masks = [
            set(product(range(3), repeat=2)),
            {(rng.randrange(modulus), rng.randrange(modulus)) for _ in range(13)},
            {(j, 0) for j in range(0, modulus, max(1, modulus//8))}
            | {(0, j) for j in range(0, modulus, max(1, modulus//4))},
        ]
        for mask in masks:
            events = [mask, {min(mask)}, {x for x in mask if x[0] % 2 == 0},
                      {x for x in sorted(mask) if rng.randrange(3) == 0}]
            for a, b in [(0, 1), (1, 1), (1, 2), (-2, 1), (1, 3), (2, 3),
                         (3, 4), (-1, 5), (2, 5), (5, 1), (1, 7)]:
                lifts, triples, pairs, lower_f, lower_h = test_mask(
                    mask, modulus, a, b, events)
                totals.update(cases=1, lifts=lifts, triples=triples, event_pairs=pairs,
                              smaller_fiber_cost=lower_f, smaller_residue_cost=lower_h)
    assert totals["smaller_fiber_cost"] and totals["smaller_residue_cost"]
    for name, count in totals.items():
        print(name, count)
    check_lattices()
    print("All lift identities, endpoint bounds and primitive lattice checks passed.")


if __name__ == "__main__":
    main()
