"""Exact local arithmetic for separating-partition rarity at order twenty-one."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def part_profiles(total, cap):
    if total == 0:
        yield ()
    for first in range(1, min(total, cap) + 1):
        for tail in part_profiles(total - first, first):
            yield (first,) + tail


def npairs(profile):
    return sum(t * (t - 1) // 2 for t in profile)


def spectrum(points):
    def square(p, q):
        a, b = (p[0] - q[0], p[1] - q[1])
        return a * a + a * b + b * b
    return sorted(Counter(square(p, q) for p, q in combinations(points, 2)).items())


def main():
    profiles = list(part_profiles(21, 20))
    maxima = [max(npairs(p) for p in profiles if p[0] == t) for t in range(10, 14)]
    assert maxima == [90, 100, 102, 106]
    print("Pair maxima for t=10,11,12,13:", *maxima)
    finalists = sorted((p, npairs(p)) for p in profiles
                       if 10 <= p[0] <= 12 and 89 <= npairs(p) <= 100)
    assert finalists == [((10, 10, 1), 90), ((11, 9, 1), 91), ((11, 10), 100), ((12, 8, 1), 94)]
    for p, m in finalists:
        print("Admissible pair-budget profile:", p, m)

    u = {(a, b) for a in range(5) for b in range(5 - a)} - {(0, 0), (0, 4), (4, 0)}
    counts = [(24, 15, 12, 12, 3), (21, 13, 10, 9, 2), (20, 12, 10, 10, 3), (18, 12, 10, 12, 3)]
    assert len(u) == 12
    assert len({tuple(sorted(v)) for v in counts[1:]}) == 3
    for omit, expected in zip([None, (0, 1), (0, 2), (1, 1)], counts):
        spec = spectrum(u if omit is None else u - {omit})
        assert spec == list(zip([1, 3, 4, 7, 9], expected))
        print("Lattice omitted site", omit, "multiplicities", expected)

    cos = [7, 5, 4, 1, -1]
    dets = [512 + 2 * a * b * c - 8 * (a * a + b * b + c * c)
            for a, b, c in product(cos, repeat=3)]
    assert len(dets) == 125 and all(dets)
    print("Gram determinant checks:", len(dets), "nonzero")

    assert 97 * 97 > 3 * 56 * 56
    assert 7 - 4 * Fraction(97, 56) == Fraction(1, 14)
    assert Fraction(1, 7) > Fraction(1, 14) > Fraction(11, 42) ** 2
    print("Rational angular comparisons: pass")


if __name__ == "__main__":
    main()
