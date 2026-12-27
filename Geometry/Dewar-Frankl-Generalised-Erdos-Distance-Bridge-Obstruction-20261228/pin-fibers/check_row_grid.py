"""Exact finite checks for row-grid.md, Python 3.10+, standard library.

The tests cover identities and finite examples, not the asymptotic
number of ratios, algebraic specialization or the graph lemma.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product

if not __debug__:
    raise SystemExit("Enable assertions to run the checks.")


def rank(matrix):
    m = [list(map(F, row)) for row in matrix]
    i = 0
    for col in range(len(m[0])):
        j = next((j for j in range(i, len(m)) if m[j][col]), None)
        if j is None:
            continue
        m[i], m[j] = m[j], m[i]
        for j in range(i + 1, len(m)):
            factor = m[j][col] / m[i][col]
            m[j] = [v - factor*u for u, v in zip(m[i], m[j])]
        i += 1
    return i


def mixed_conic():
    # Each is a linear image of b^2 - a^2 = D. The transformed equation
    # includes a mixed term. Every five different solutions give rank 5.
    pairs = [(a, b) for a in range(-42, 43) for b in range(-42, 43)
             if b*b-a*a == 105]
    count = 0
    for r, s in ((1, 3), (3, 5), (7, 2)):
        matrix = []
        for a, b in pairs:
            u = r*a+s*b+1
            v = -s*a+r*b-4
            matrix.append((u*u, u*v, v*v, u, v, 1))
        assert rank(matrix) == 5
        for subset in combinations(matrix, 5):
            assert rank(subset) == 5
            count += 1
    assert count > 0
    print("mixed-conic ranks", count)


def special_labels():
    # When beta and gamma are roots from independent quadratic fields,
    # S=(beta-gamma)^2 and its partner have product D^2.
    count = 0
    for q, r in permutations([2, 3, 5, 7, 11, 13], 2):
        for a, b in product(range(-5, 6), repeat=2):
            if not a*b:
                continue
            t, h = q*a*a, r*b*b
            S0, S1 = t+h, -2*a*b  # S = S0 + S1 sqrt(qr)
            D = t-h
            assert S0*S0-S1*S1*q*r == D*D
            assert S0*S0+S1*S1*q*r+(2*D-4*t)*S0+D*D == 0
            assert (2*S0+2*D-4*t)*S1 == 0
            count += 1
    print("conjugate label identities", count)


def field_exception():
    # A vector represented as rational part v plus sqrt(2) times z has
    # at most one nontrivial rational displacement keeping its norm.
    count = hits = 0
    vectors = list(product(range(-3, 4), repeat=2))
    for (x, y), (a, b) in product(vectors, repeat=2):
        if a == b == 0:
            continue
        good = []
        for i, j in product(range(-9, 10), repeat=2):
            if i == j == 0:
                continue
            if (x+i)**2+(y+j)**2 == x*x+y*y and a*i+b*j == 0:
                lam = F(2*(x*b-y*a), a*a+b*b)
                assert (i, j) == (-b*lam, a*lam)
                good.append((i, j))
        assert len(good) <= 1
        count += 1
        hits += bool(good)
    assert hits
    print("conjugate-vector tests", count, "nontrivial hits", hits)


def valuation():
    count = big = 0
    for left, right, step, other in product(range(-8, 9), repeat=4):
        minimum_bound = max(0, -min(left, right))
        fixed = minimum_bound+max(0, step)+max(0, other)
        assert abs(left-right) <= fixed+max(0, left-step)+max(0, right-other)
        if left <= max(0, step) and right <= max(0, other):
            assert abs(left-right) <= fixed
            big += 1
        count += 1
    print("order tests", count, "large-prime cases", big)


def sub(x, y):
    return (x[0]-y[0], x[1]-y[1])


def mul(x, y):
    return (x[0]*y[0]-x[1]*y[1], x[1]*y[0]+x[0]*y[1])


def norm(x):
    return x[0]**2+x[1]**2


def div(x, y):
    u, v = mul(x, (y[0], -y[1]))
    return (u/norm(y), v/norm(y))


def test_grids(rows, name, common):
    B = [((h, s), [(a+t*d, h) for t in range(-4, 5)])
         for h, a, d, s in rows]
    P = {point for _, row in B for point in row}
    unit = (F(1), F(0))
    counts = Counter()
    for k, l in permutations(range(len(rows)), 2):
        Ak, Al = B[k][1], B[l][1]
        direct = defaultdict(set)
        for x, y, z in product(P, Ak, Al):
            if norm(sub(y, x)) != norm(sub(z, x)):
                continue
            u = div(sub(z, x), sub(y, x))
            if u[1] == 0:
                continue
            assert norm(u) == 1
            direct[u].add(x)
            counts["nonreal"] += 1
        for u, pins in direct.items():
            v = div(unit, sub(unit, u))
            assert v[0] == F(1, 2) and v[1] != 0
            g = set()
            for y, z in product(Ak, Al):
                x = div(sub(z, mul(u, y)), sub(unit, u))
                dx, dy = sub(z, y)
                assert x == ((y[0]+z[0])/2-v[1]*dy, (y[1]+z[1])/2+v[1]*dx)
                assert norm(sub(x, y)) == norm(sub(x, z))
                g.add(x)
            assert len(g) == len(Ak)*len(Al)
            assert P & g == pins
            if common:
                assert len({(2*x[0]) % 1 for x in g}) == 1
                assert max(Counter(x[1] for x in g).values()) <= min(len(Ak), len(Al))
            counts["grids"] += 1
            counts["occupancy"] += len(pins)
    assert counts["nonreal"] == counts["occupancy"] > 0
    print(name, "grids", counts["grids"], "nonreal comparisons", counts["nonreal"])


if __name__ == "__main__":
    mixed_conic()
    special_labels()
    field_exception()
    valuation()
    test_grids([(F(i), F(i % 3, 3), F(1), i) for i in range(5)],
               "common step", True)
    test_grids([(F(i), F(i % 2, 3), F(i+1, 3), i) for i in range(5)],
               "unequal steps", False)
