"""Exact part counts and triangular-lattice circumcenter checks for 2586."""
from collections import Counter
from fractions import Fraction
from itertools import combinations


def profiles(n, cap):
    if n == 0:
        yield ()
    for a in range(1, min(n, cap) + 1):
        for tail in profiles(n - a, a):
            yield (a,) + tail


def pair_count(profile):
    return sum(a * (a - 1) // 2 for a in profile)


def norm(v):
    a, b = v
    return a * a + a * b + b * b


def add(u, v):
    return tuple(a + b for a, b in zip(u, v))


def subtract(u, v):
    return tuple(a - b for a, b in zip(u, v))


def circumcenters(points):
    centers = set()
    for p, q, r in combinations(sorted(points), 3):
        e, f = subtract(q, p), subtract(r, p)
        a, c = norm(e), norm(f)
        b = Fraction(norm(add(e, f)) - a - c, 2)
        det = a * c - b * b
        if det != 0:
            lam, mu = c * (a - b) / (2 * det), a * (c - b) / (2 * det)
            centers.add(tuple(pj + lam * ej + mu * fj for pj, ej, fj in zip(p, e, f)))
    return centers


def summary(points, ranks, occupied=False):
    centers = circumcenters(points)
    if occupied:
        centers -= points
    coverage = {}
    for center in centers:
        counts = Counter(norm(subtract(p, center)) for p in points)
        coverage[center] = sum(sorted(counts.values(), reverse=True)[:ranks])
    above = {p for p, count in coverage.items() if count >= 14}
    return len(centers), max(coverage.values()), above


def main():
    rows = list(profiles(21, 20))
    middle = [max(pair_count(p) for p in rows if p[0] == t) for t in range(6, 10)]
    six = [max(pair_count(p) for p in rows if p[0] == 6 and p.count(6) == z)
           for z in range(1, 4)]
    assert (len(rows), middle, six) == (791, [48, 63, 66, 75], [45, 46, 48])
    print("Proper profiles (including all singletons):", len(rows))
    print("Middle maxima (t=6,7,8,9):", *middle)
    print("Six-part conditional maxima (z=1,2,3):", *six)

    # N(a,b) >= 3*a*a/4 and >= 3*b*b/4; N <= 3 forces |a|,|b| <= 2.
    h = {(a, b) for a in range(-2, 3) for b in range(-2, 3)
         if norm((a, b)) in {0, 1, 3}}
    e1 = h | {(-2, 0), (-2, 2), (0, -2)}
    e2 = h | {(-2, 0), (0, 2), (2, -2)}
    f = (h - {(-1, -1), (-2, 1)}) | {(2, 0), (0, 2), (-2, 2), (2, 1)}
    for name, sites, size, ranks, occupied, expected in [
        ("E1", e1, 16, 3, False, (165, 15, {(0, 0)})),
        ("E2", e2, 16, 3, False, (163, 15, {(0, 0)})),
        ("F", f, 15, 3, False, (163, 13, set())),
        ("H", h, 13, 4, True, (48, 12, set())),
    ]:
        assert len(sites) == size
        actual = summary(sites, ranks, occupied)
        assert actual == expected
        count, peak, above = actual
        high = "origin only" if above == {(0, 0)} else "none"
        print(f"{name}: {count} centers; top-{ranks} peak {peak}; >=14: {high}")


if __name__ == "__main__":
    main()
