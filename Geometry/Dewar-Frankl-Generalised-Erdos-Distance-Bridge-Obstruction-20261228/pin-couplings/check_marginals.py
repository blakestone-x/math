"""Exact diagnostics for marginals.md and support.md, using no third-party modules."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, prod


def check_exponents():
    a, tau = F(1, 8), F(1, 16)
    b0, cutoff0 = F(1, 100), F(1, 10)
    loss, euler = F(1, 400), F(1, 1000)
    assert b0 - loss - euler > F(1, 200)
    assert 20 * F(1, 10**5) < euler
    assert F(1, 2) - 2*a - 4*b0 == F(21, 100)
    assert cutoff0/2 - 3*b0 == F(1, 50)
    assert F(1, 2) - 2*b0 - cutoff0 > cutoff0
    b, cutoff, tail = F(1, 40), F(9, 50), F(1, 5)
    e, budget = F(1, 10**5), F(9, 500)
    assert 6*(b-budget) > b
    assert tau > b and (b-loss)/2 > F(1, 125)
    assert cutoff/2 - 3*b == F(3, 200)
    assert cutoff + b < F(1, 2)
    assert 6*e < tail-cutoff and tail < F(1, 2)-2*a-b
    assert tail < F(1, 2)-2*b
    for role, c, lam, t in [
        ("endpoint", F(4, 1000), e, F(12, 1000)),
        ("pin", F(992, 1000), F(8, 1000), F(20, 1000)),
    ]:
        off = 2*e + 2*lam - t*c
        on = off + t
        assert off < 0 < on < budget
        print(role, "extra powers", off, on, "budget", budget)


def check_histories():
    # An unbalanced tree. The model cutoff is 1/3 so there are actual losses.
    leaves = [u for u in product(range(3), repeat=5) if sum(u) % 5 != 2]
    levels = range(1, 5)
    for shift in range(9):
        dense = [u for u in leaves if (u[0]*4 + 2*u[1] + sum(u[2:]) + shift) % 9 < 4]
        total = Counter(u[:i] for u in leaves for i in levels)
        count = Counter(u[:i] for u in dense for i in levels)
        poor = {h for h in total if 3*count[h] < total[h]}
        kept = [u for u in dense if not any(u[:i] in poor for i in levels)]
        assert 3*(len(dense)-len(kept)) <= len(leaves)
        for i in levels:
            live = set(u[:i] for u in kept)
            # Treat the most frequent next symbol as a sample core.
            hist = {h: Counter(u[i] for u in leaves if u[:i] == h) for h in live}
            labels = {h: max(row, key=row.get) for h, row in hist.items()}
            for j in range(3):
                # Only use histories where the core omits <= 1/6 in the original law.
                group = [h for h in live if labels[h] == j and
                         6*(total[h]-hist[h][j]) <= total[h]]
                assert sum(total[h] for h in group) <= 6*sum(u[i] == j for u in dense)
            # A depth match requires the same finite depth, never a far label.
            depths = [(sum(u[:i]) % 4) for u in dense]
            same = sum(d == t != 3 for d in depths for t in depths)
            masses = Counter(depths)
            assert same == sum(masses[t]**2 for t in range(3))
            assert same <= len(dense)*max(masses[t] for t in range(3))
    print("prefix pruning and mismatch identities", 9*len(levels), "levels")


def check_witnesses():
    # Arbitrary overlaps among the three marked prime sets, with unequal powers.
    powers = (5**2, 13, 17**3, 29, 37**2)
    seen = Counter()
    for masks in product(range(8), repeat=len(powers)):
        def mass(bits):
            return prod(q for mask, q in zip(masks, powers) if mask & bits)
        qd, targets = mass(7), mass(6)
        if targets**125 >= qd:
            assert max(mass(2), mass(4))**250 >= qd
            seen["endpoint"] += 1
        else:
            assert mass(1)**125 >= qd**124
            seen["pin"] += 1
    assert all(seen.values()) and len(seen) == 2
    print("mark assignments", sum(seen.values()), dict(seen))


def check_rotations():
    # Pin at the origin, all first-side classes avoiding it, including depth two.
    primes = (5, 13, 17, 29, 37)
    roots = {p: next(r for r in range(p*p) if (r*r+1) % (p*p) == 0)
             for p in primes}
    circles = defaultdict(list)
    for x, y in product(range(-20, 21), repeat=2):
        if x or y:
            circles[x*x + y*y].append((x, y))
    # A pair agreeing simultaneously at 5 and 13.
    circles[1 + 65**2].extend([(1, 65), (1, -65)])
    stats = Counter()
    for d, points in circles.items():
        for (x, y), (z, w) in combinations(points, 2):
            real, imag = x*z + y*w, x*w - y*z
            den = gcd(d, real, imag)
            q, real, imag = d//den, real//den, imag//den
            assert real**2 + imag**2 == q*q
            # N(beta-alpha) = q |1-u|^2 in reduced Gaussian terms.
            norm = 2*(q-real)
            assert 0 < norm <= 4*q and d % q == 0
            shared = 1
            for p, r in roots.items():
                first, other = x+r*y, z+r*w
                if (first-other) % p == 0 and first % p != 0:
                    shared *= p
                elif (first-other) % (p*p) == 0 and first % (p*p) != 0:
                    assert first % p == 0
                    stats["only at depth two"] += 1
                    shared *= p
            assert norm % shared == 0
            stats["comparisons"] += 1
            stats["shared"] += int(shared > 1)
            stats["multiple"] += int(shared > 1 and shared not in primes)
    assert min(stats.values()) > 0 and stats["only at depth two"]
    print("common class divisibility", dict(sorted(stats.items())))


def check_rounding():
    # All outcomes of independent selection, then greedy deletion.
    successes = [{0, 1}, {1, 2}, {2, 3}, {3, 4}, {0, 4}, {0, 1, 3}, {2, 4}]
    vertices = range(len(successes))
    weights = [F(i+1, 16) for i in vertices]
    a = min(F(len(s), 5) for s in successes)
    edges = [(i, j) for i, j in combinations(vertices, 2)
             if F(len(successes[i] & successes[j]), 5) >= a*a/2]
    expected = F(0)
    max_retained = 0
    for outcome in product((0, 1), repeat=len(vertices)):
        prob = prod(w if keep else 1-w for keep, w in zip(outcome, weights))
        alive = {i for i in vertices if outcome[i]}
        for i, j in edges:
            if i in alive and j in alive:
                alive.remove(j)
        assert all(i not in alive or j not in alive for i, j in edges)
        assert len(alive)*a*a <= 2
        max_retained = max(max_retained, len(alive))
        expected += prob*len(alive)
    lower = sum(weights) - sum(weights[i]*weights[j] for i, j in edges)
    assert expected >= lower > 0
    print("selection outcomes", 2**len(vertices), "expected", expected,
          "lower", lower, "maximum retained", max_retained)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled.")
    check_exponents()
    check_histories()
    check_witnesses()
    check_rotations()
    check_rounding()
