"""Independent small checks of the signed seed, join, and progression.
Python 3 standard library only. None of these computations enters Lean.
"""
from collections import Counter
from itertools import combinations, product
from math import gcd


def pattern():
    labels = (3, 6, 11, 12, 22, 24, 44, 48)
    for parity in (0, 1):
        values = [2 * a + 99 * parity for a in labels]
        points = {s * a % 198 for s in (-1, 1) for a in values}
        assert len(points) == 16 and all(x % 2 == parity for x in points)
        counts = Counter((s * a + t * b) % 198
                         for a, b in combinations(values, 2)
                         for s, t in product((-1, 1), repeat=2))
        assert set(counts) == set(range(2, 198, 2))
        # Test the need for the special pair over label zero.
        assert 0 not in counts
        print("parity", parity, "nonzero even targets", len(counts),
              "representations", sorted(Counter(counts.values()).items()))


def sums(X, Y, mods):
    return {tuple((a + b) % m for a, b, m in zip(x, y, mods))
            for x in X for y in Y}


def small_join():
    # A real cyclic product. Use a direct product for each wing here.
    mods = (198, 5, 7)
    full = set(product(*(range(m) for m in mods)))
    s = (3, 6, 11, 12, 22, 24, 44, 48)
    A = {((2 * z * x) % 198, i, 0)
         for z in (-1, 1) for x in s for i in range(5)}
    B = {((2 * z * x + 99) % 198, 0, j)
         for z in (-1, 1) for x in s for j in range(7)}
    assert all(tuple(-v % m for v, m in zip(x, mods)) in A | B for x in A | B)
    X = sums(A, sums(B, B, mods), mods)
    Y = sums(B, sums(A, A, mods), mods)
    assert not X & Y and X | Y == full
    assert all(x % 2 == 0 for x, _, _ in X)
    print("joined targets", len(X), len(Y), "of", len(full))
    # Break the parity condition by using two even sets.
    C = {((x + 99) % 198, i, j) for x, i, j in B}
    fail = full - sums(A | C, sums(A | C, A | C, mods), mods)
    assert len(fail) == len(full) // 2
    print("same-parity control misses", len(fail))


def progression():
    # Test only the CRT arithmetic. These are far below the scale estimates.
    w, p, t, d, L = 198, 17, 19, 16, 2 * 198 * 17 * 19
    q, j, R = L + 1, 2 * L + 1, 3 * L + 1
    M = w * R * q * j
    from math import factorial
    M *= factorial(d)
    for n in range(20):
        H = M + p * t * (1 + M * n)
        r, s = p * H - M, t * H - M
        mods = (w, R, H, q, r, p, j, s, t)
        assert all(gcd(a, b) == 1 for a, b in combinations(mods, 2))
    print("CRT, 20 terms checked for all 36 pairs")


if __name__ == "__main__":
    pattern()
    small_join()
    progression()
