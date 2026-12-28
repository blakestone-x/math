"""Finite checks for arcs.md. Run with Python 3.10+ and assertions enabled.

All angular comparisons use determinants. The sampling checks enumerate
all subsets of the targets selected on each individual circle. They do not
test a crossing inequality or any claimed asymptotic constant.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import cmp_to_key
from itertools import permutations, product

from check_hinges import sq, sub
from check_profiles import bisector

if not __debug__:
    raise SystemExit("Assertions must be enabled")


def det(a, b):
    return a[0]*b[1] - a[1]*b[0]


def compare_rays(a, b):
    lower_a = a[1] < 0 or (a[1] == 0 and a[0] < 0)
    lower_b = b[1] < 0 or (b[1] == 0 and b[0] < 0)
    if lower_a != lower_b:
        return 1 if lower_a else -1
    return det(b, a)


def check_thinning(k, j):
    """Exact survival counts with denominator (2j)^k."""
    counts = Counter()
    for mask in range(1 << k):
        kept = [i for i in range(k) if mask >> i & 1]
        if len(kept) < 2:
            continue
        mass = (2*j-1)**(k-len(kept))
        gaps = set()
        for i, end in zip(kept, kept[1:] + kept[:1]):
            d = (end-i) % k
            if j <= d < 2*j:
                counts[i, d] += mass
                for r in range(d):
                    gap = (i+r) % k
                    assert gap not in gaps
                    gaps.add(gap)
    for i, d in product(range(k), range(j, 2*j)):
        # Both endpoints kept, d-1 intervening targets omitted.
        assert counts[i, d] == (2*j-1)**(d-1) * (2*j)**(k-d-1)
        assert counts[i, d]*16*j*j >= (2*j)**k


def check(name, X, Y, accept):
    assert len(set(X)) == len(X) and len(set(Y)) == len(Y)
    circles = defaultdict(list)
    for x, y in product(X, Y):
        if x != y and accept(x, y):
            circles[x, sq(x, y)].append(y)
    bases = defaultdict(list)
    for y, z in permutations(Y, 2):
        bases[bisector(y, z)].append((y, z))
    pins = {line: [x for x in X if a*x[0]+b*x[1] == c]
            for line in bases for a, b, c in [line]}
    h = {line: len(P) for line, P in pins.items()}

    windows = defaultdict(list)
    by_step = Counter()
    sizes = set()
    triples = set()
    for (x, r), targets in circles.items():
        targets.sort(key=cmp_to_key(
            lambda y, z: compare_rays(sub(y, x), sub(z, x))))
        k = len(targets)
        sizes.add(k)
        j = 1
        while 2*j <= k:
            for d in range(j, 2*j):
                gap_count = Counter()
                for i, y in enumerate(targets):
                    z = targets[(i+d) % k]
                    # An independent open-arc test via the oriented chord.
                    interior = {u for u in targets
                                if det(sub(z, y), sub(u, y)) < 0}
                    assert interior == {targets[(i+s) % k] for s in range(1, d)}
                    gap_count.update((i+s) % k for s in range(d))
                    line = bisector(y, z)
                    assert x in pins[line]
                    by_step[x, r, line, d] += 1
                    assert by_step[x, r, line, d] <= 2
                    triple = x, y, z
                    assert triple not in triples
                    triples.add(triple)
                    windows[j].append((line, triple))
                assert gap_count == Counter({s: d for s in range(k)})
            j *= 2

    for k in sizes:
        assert k <= 12  # Keep exhaustive sampling tests small.
        j = 1
        while 2*j <= k:
            check_thinning(k, j)
            j *= 2

    for j, window in windows.items():
        assert len(window) == j*sum(len(T) for T in circles.values() if len(T) >= 2*j)
        multiplicity = Counter((line, frozenset((y, z))) for line, (x, y, z) in window)
        for (line, _), count in multiplicity.items():
            assert count <= 2*h[line]

    moments = []
    for t in (Fraction(1, 2), Fraction(1), Fraction(2)):
        # Full domains, independent of the selected arm family.
        direct, base_count = Counter(), Counter()
        for x in X:
            for y, z in permutations(Y, 2):
                if sq(x, y) == sq(x, z) and sq(y, z) <= t*t*sq(x, y):
                    direct[bisector(y, z)] += 1
                    base_count[y, z] += 1
        used = Counter(bisector(y, z) for x, y, z in triples
                       if sq(y, z) <= t*t*sq(x, y))
        # Distinct pins in a given ordered pair and window.
        group = Counter((j, y, z) for j, window in windows.items()
                        for _, (x, y, z) in window if sq(y, z) <= t*t*sq(x, y))
        packed = Counter()
        for (j, y, z), count in group.items():
            packed[y, z] += count
        assert packed <= base_count
        moment = two_pins = 0
        for line, pairs in bases.items():
            if not h[line]:
                assert used[line] == direct[line] == 0
                continue
            short = sum(sq(y, z) <= t*t*sq(x, y)
                        for x in pins[line] for y, z in pairs)
            weight = Fraction(short, h[line])
            assert used[line] <= direct[line] == h[line]*weight
            if t == 2:
                assert weight == len(pairs)
            moment += h[line]**2 * weight
            two_pins += sum(base_count[pair]**2 for pair in pairs)
        assert moment.denominator == 1
        assert sum(h[line]*count for line, count in used.items()) <= moment
        assert sum(c*c for c in group.values()) <= two_pins <= moment
        if t == 2:
            assert two_pins == moment
        moments.append(two_pins)
    print(name, "arms", sum(map(len, circles.values())), "circles", len(circles),
          "windows", sorted((j, len(W)) for j, W in windows.items()),
          "two-pin counts", moments)


if __name__ == "__main__":
    grid = tuple(product(range(5), repeat=2))
    check("grid", grid, grid, lambda x, y: True)
    check("masked grid", grid, grid,
          lambda x, y: (2*x[0]+x[1]+y[0]-y[1]) % 4 != 1)
    ring = tuple((u, v) for u, v in product(range(-5, 6), repeat=2) if u*u+v*v == 25)
    check("separate domains", tuple(product(range(-1, 2), repeat=2)), ring,
          lambda x, y: True)
    check("line", tuple((i, 0) for i in range(9)), tuple((i, 0) for i in range(9)),
          lambda x, y: True)
    print("PASS")
