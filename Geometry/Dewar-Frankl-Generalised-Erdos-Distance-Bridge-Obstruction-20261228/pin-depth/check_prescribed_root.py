"""Exact finite diagnostics for prescribed-root.md. No asymptotic inference."""
from collections import Counter
from itertools import combinations, permutations, product
from math import comb, prod


def mul(x, y):
    return x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0]


def conj(x):
    return x[0], -x[1]


def norm(x):
    return x[0]**2+x[1]**2


def diff(x, y):
    return x[0]-y[0], x[1]-y[1]


def divides(w, z):
    return all(t % norm(w) == 0 for t in mul(z, conj(w)))


def gcdnorm(x, y):
    while y != (0, 0):
        r = norm(y)
        q = tuple((2*t+r)//(2*r) for t in mul(x, conj(y)))
        x, y = y, diff(x, mul(q, y))
        assert norm(y) < norm(x)
    return norm(x)


def divisors(n):
    return sum(n % i == 0 for i in range(1, n+1))


def moments():
    checked = 0
    for e in range(1, 50):
        for s in range(1, 13):
            assert (e+1)**s <= comb(e+2**s-1, e)
            checked += 1
    circle = Counter(norm(x) for x in product(range(-32, 33), repeat=2))
    for n in range(1, 1025):
        assert circle[n] <= 4*divisors(n)
    print("Prime-power moment inequalities", checked, "circle bounds", 1024)


def triangles():
    sites = list(product(range(5), repeat=2))
    comparisons = pairs = 0
    for a in sites:
        P = [diff(x, a) for x in sites if x != a]
        def record(x, y):
            return norm(x), norm(y), norm(diff(x, y))
        counts = Counter(record(x, y) for x, y in permutations(P, 2))
        for x, y in permutations(P, 2):
            d = gcdnorm(x, y)
            assert counts[record(x, y)] <= 8*divisors(d)**2
            comparisons += counts[record(x, y)]
            pairs += 1
    print("Rooted triangle pairs", pairs, "matching comparisons", comparisons)


FACTORS = [(2, 1), (3, 2), (4, 1), (5, 2), (6, 1)]


def rotations():
    # Compute the distinct simultaneous ratio records exactly.
    alphas = [(1, 0)]
    for p in FACTORS[:3]:
        alphas = [mul(a, b) for a in alphas for b in [p, conj(p)]]
    q = prod(map(norm, FACTORS[:3]))
    assert len(set(alphas)) == 8 and all(norm(a) == q for a in alphas)
    for k in range(1, 5):
        ratios = {tuple(mul(a, conj(seq[0])) for a in seq[1:])
                  for seq in product(alphas, repeat=k)}
        assert len(ratios) == (2**k-1)**3
    Y = [(1+q*i, q*j) for i, j in product([1, 2], repeat=2)]
    cloud = [mul(a, y) for a, y in product(alphas, Y)]
    assert len(set(cloud)) == len(cloud)
    for k in [1, 2, 3]:
        def complete_record(seq):
            return tuple(map(norm, seq)) + tuple(
                norm(diff(x, y)) for x, y in combinations(seq, 2))
        found = {complete_record(seq) for seq in permutations(cloud, k)}
        bound = len(Y)**k * (2**k-1)**3
        assert len(found) <= bound
        print("Free vertices", k, "rooted complete records", len(found),
              "upper bound", bound)


def disk():
    radius = 110
    disk = [z for z in product(range(-radius, radius+1), repeat=2)
            if 0 < norm(z) <= radius**2]
    radii = Counter(map(norm, disk))
    labels = [frozenset(i for i, p in enumerate(FACTORS) if divides(p, z))
              for z in disk]
    freq = Counter(labels)
    for r in (1, 2, 3):
        subsets = [frozenset(S) for S in combinations(range(len(FACTORS)), r)]
        w = [comb(len(L), r) for L in labels]
        def hits(S):
            return sum(count for L, count in freq.items() if S <= L)
        assert sum(w) == sum(map(hits, subsets))
        assert sum(c*c for c in w) == sum(hits(A | B)
                                        for A, B in product(subsets, repeat=2))
        for z, c in zip(disk, w):
            if c:
                assert radii[norm(z)] >= 2**r
        print("Disk order", r, "positive sites", sum(c > 0 for c in w),
              "first and second sums", sum(w), sum(c*c for c in w))


if __name__ == "__main__":
    moments()
    triangles()
    rotations()
    disk()
    print("PASS")
