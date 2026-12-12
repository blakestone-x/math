#!/usr/bin/env python3
"""Exact finite checks for ternary.md. Uses only Python 3.8+."""
from collections import Counter
from itertools import combinations, product


def check(condition, label):
    if not condition:
        raise ArithmeticError(label)


def points(k):
    return (3**k - 1) // 2


def normalize(x):
    lead = next((a for a in x if a), 0)
    return x if lead == 1 else tuple(lead * a % 3 for a in x)


def phi(x):
    return (-x[1] % 3, x[0], -x[3] % 3, x[2], -x[5] % 3, x[4], 0)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y)) % 3


def verify_spaces():
    pts = [v for v in product(range(3), repeat=7) if any(v) and normalize(v) == v]
    check(len(pts) == points(7), "projective points")
    radical = (0, 0, 0, 0, 0, 0, 1)
    check([x for x in pts if not any(phi(x))] == [radical], "radical")
    fibers = Counter(normalize(phi(x)) for x in pts if x != radical)
    check(len(fibers) == points(6) and set(fibers.values()) == {3}, "preimage fibers")
    print(len(pts), "projective points,", len(fibers), "image points with three preimages each")

    # Each pair of independent directions gives four projective points.
    # Deduplicate the six pairs generating each line, excluding the radical.
    planes = Counter()
    for x, y in combinations(pts, 2):
        if dot(phi(x), y):
            continue
        rest = [normalize(tuple((a + c*b) % 3 for a, b in zip(x, y))) for c in (1, 2)]
        H = frozenset((x, y, *rest))
        check(len(H) == 4, "line size")
        if radical not in H:
            planes[H] += 1
    check(len(planes) == 32760 and set(planes.values()) == {6}, "isotropic planes")
    degree = Counter(x for H in planes for x in H)
    check(len(degree) == 1092 and set(degree.values()) == {120}, "line incidences")
    print(len(planes), "isotropic two-spaces avoiding the radical, 120 through each nonradical point")


def union_checks():
    check((3**6 - 2**6 - 1)//2 == 332 <= 360, "ambient six")
    lower4 = 4*points(5) - points(4) - 5*points(3)
    check(lower4 == 379 > 360, "four-edge union")
    # For each direction of the restriction to W, count the choices on the
    # five free coordinates by enumerating ternary words directly.
    words = list(product(range(3), repeat=5))
    counts = [sum(0 in word[:m] for word in words) for m in range(6)]
    base = (counts[-1] - 1)//2
    check(base == 105, "zero restriction")
    unions = Counter()
    for assignment in product(range(4), repeat=5):
        if len(set(assignment)) == 1:
            continue
        unions[base + sum(counts[assignment.count(j)] for j in range(4))] += 1
    check(min(unions) == 381 > 360 and sum(unions.values()) == 1020, "five-edge union")
    print("Four-edge lower bound", lower4)
    print("Five-edge union sizes and multiplicities", sorted(unions.items()))


def moment_checks():
    total = 12*11*points(5) - 15*12*points(6) + 48*points(7)
    values = [(t-4)*(t-12) for t in range(13)]
    check(max(values[4:]) == 0 and max(values) == 48 and total == 2916, "incidence moments")
    candidates = (total + max(values) - 1)//max(values)
    excluded = 1 + 3*12
    remaining = 3**6 - 3**5 - 2*(3**5 - 3**4)
    check(candidates == 61 > excluded == 37 and remaining == 162 > 9, "avoidance")
    print("Moment sum", total, "eligible first directions at least", candidates, "excluded at most", excluded)
    print("Second-vector choices before excluding the nine-vector span, at least", remaining)


if __name__ == "__main__":
    verify_spaces()
    union_checks()
    moment_checks()
    print("All exact checks passed.")
