"""Finite integer and rational checks for paths.md, bisectors.md and localization.md.

Use Python 3.10+ with assertions enabled. These test identities, orientations,
and the sampling laws. No numerical estimate of an asymptotic constant is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import gcd
from check_hinges import line, meet, sq, scale

if not __debug__:
    raise SystemExit("Assertions must be enabled")


def bisector(a, b):
    x, y = (2*(b[i]-a[i]) for i in (0, 1))
    c = sq(b, (0, 0)) - sq(a, (0, 0))
    g = gcd(x, y, c) * (1 if (x or y) > 0 else -1)
    return x//g, y//g, c//g


def check(P, label):
    n = len(P)
    pairs = list(product(P, repeat=2))
    arms = [(x, y) for x, y in pairs if x != y]
    fibers = defaultdict(list)
    for x, y in arms:
        fibers[x, sq(x, y)].append(y)
    weight = Counter(bisector(a, b) for a, b in arms)
    h = {l: sum(l[0]*x+l[1]*y == l[2] for x, y in P) for l in weight}
    assert max(weight.values()) <= n and sum(weight.values()) == n*(n-1)
    assert sum(len(Y)**2 for Y in fibers.values()) == len(arms) + sum(
        weight[l]*h[l] for l in weight)
    prob = defaultdict(Fraction)
    sum_sq_atoms = Fraction(0)
    for (x, r), targets in fibers.items():
        for a, b in product(targets, repeat=2):
            atom = Fraction(1, len(arms)*len(targets))
            sum_sq_atoms += atom**2
            l = None if a == b else bisector(a, b)
            prob[l] += atom
            if l is not None:
                assert l[0]*x[0]+l[1]*x[1] == l[2]
    assert sum(prob.values()) == 1
    assert prob[None] == Fraction(len(fibers), len(arms))
    assert sum_sq_atoms == Fraction(len(fibers), len(arms)**2)
    for U, V in product(range(1, n+1), repeat=2):
        bad = [l for l in weight if h[l] <= U or weight[l] <= V]
        count = len(arms) + sum(weight[l]*h[l] for l in bad)
        assert (prob[None] + sum(prob[l] for l in bad))**2 <= count*sum_sq_atoms

    # The predicted-block count uses at most k blocks per circle and
    # a total count of at most k times the number of nonempty circles.
    for size in range(1, n+1):
        sets = [set(P[j:j+size]) for j in range(0, n, size)]
        for k in range(1, 4):
            u = Counter()
            count = 0
            for Y in fibers.values():
                top = sorted(range(len(sets)), key=lambda j: -len(sets[j].intersection(Y)))[:k]
                for j in top:
                    u[j] += 1
                    count += len(sets[j].intersection(Y))
            assert sum(u.values()) <= k*len(fibers)
            assert count <= len(arms)
            assert sum(len(S)**3 for S in sets) <= n*size**2

    # A is the off-diagonal equal-distance matrix. Its row sums, total
    # and short walks admit independent counts by explicit record classes.
    A = {z: [] for z in pairs}
    for (a, c), (b, d) in product(pairs, repeat=2):
        if a != b and sq(a, b) == sq(c, d):
            A[a, c].append((b, d))
    Q = sum(map(len, A.values()))
    D2 = sum(len(v)**2 for v in A.values())
    walks = dict.fromkeys(pairs, 1)
    for steps in (1, 2, 3):
        walks = {z: sum(walks[w] for w in A[z]) for z in pairs}
        records = Counter()
        for path in product(P, repeat=steps+1):
            lengths = tuple(map(sq, path, path[1:]))
            if all(lengths):
                records[lengths] += 1
        assert sum(walks.values()) == sum(r*r for r in records.values())
        if steps == 2:
            assert sum(walks.values()) == D2
    motion = {}
    for sign in (-1, 1):
        lines = {z: line(*z, sign) for z in pairs}
        points = defaultdict(set)
        for z in pairs:
            for w in A[z]:
                x = meet(lines[z], lines[w])
                assert x is not None
                points[x].update((z, w))
        assert sum(len(s)*(len(s)-1) for s in points.values()) == Q
        profile = Counter(scale(len(s)) for s in points.values())
        raw = sum(h*h*v for h, v in profile.items())
        assert raw <= 2*Q and Q <= 4*raw
        motion[sign] = {(z, w): len(points[meet(lines[z], lines[w])])
                        for z in pairs for w in A[z]}
    different = sum(motion[-1][key] != motion[1][key] for key in motion[1])
    for level in range(1, n+1):
        uncovered = sum(min(motion[-1][key], motion[1][key]) > level for key in motion[1])
        direct = sum(v <= level for v in motion[1].values())
        reverse = sum(v <= level for v in motion[-1].values())
        assert Q <= uncovered + direct + reverse
    print(label, "n", n, "Q", Q, "D2", D2, "bisector_energy",
          sum(v*v for v in weight.values()), "different_richness", different)
    return different


if __name__ == "__main__":
    check(tuple(product(range(4), repeat=2)), "grid")
    check(tuple((i, 0) for i in range(8)), "line")
    check(tuple((i, i*i) for i in range(-4, 5)), "parabola")
    assert check(((0, 0), (1, 0), (0, 1), (1, 1), (2, 1), (3, 2),
                  (-1, 2), (4, 0), (5, 3), (2, -2), (-2, -1)), "irregular")
    print("PASS")
