"""Check 73 disjoint left cosets by permutation multiplication. Python 3.8+."""

from collections import Counter
from itertools import combinations, permutations, product
from math import gcd


def require(condition, message):
    if not condition:
        raise ValueError(message)


def cycle(n, b):
    return tuple((x + b) % n for x in range(n))


def alpha(i, h):
    """The i-th power of (1 2 3) on the four elements of the Klein group."""
    return 0 if h == 0 else (h - 1 + i) % 3 + 1


# Elements act on four separate sets of sizes 3, 2, 4, 3.
H = [(s, cycle(2, b)) for s in permutations(range(3)) for b in range(2)]
K = [(tuple(alpha(-i, h) ^ alpha(i, x) for x in range(4)), cycle(3, z))
     for i, h, z in product(range(3), range(4), range(3))]
G = {a + b for a, b in product(H, K)}
identity = H[0] + K[0]


def mul(a, b):
    return tuple(tuple(p[i] for i in q) for p, q in zip(a, b))


def inv(a):
    return tuple(tuple(p.index(i) for i in range(len(p))) for p in a)


def check_group(table, size):
    elements = set(table)
    require(len(elements) == size, "Incorrect group size")
    require(all(mul(x, y) in elements for x, y in product(elements, repeat=2)),
            "Factor is not closed")


def check_coset(c):
    """Translate back by any member, then test the subgroup directly."""
    require(c and c <= G, "Coset outside the group")
    b = inv(min(c))
    subgroup = {mul(b, x) for x in c}
    require(identity in subgroup, "Missing identity")
    require(all(inv(x) in subgroup for x in subgroup), "Inverses missing")
    require(all(mul(x, y) in subgroup for x, y in product(subgroup, repeat=2)),
            "Translated set is not closed")
    return len(G) // len(subgroup)


def rectangle(rows, columns):
    return {H[i] + K[j] for i, j in product(rows, columns)}


def main():
    check_group(H, 12)
    check_group(K, 36)
    require(len(G) == 432, "Incorrect product size")

    # The four lists of pairs, in the order R, S, P union R, P union S.
    r = [(2, 3), (4, 5)]
    s = [(6, 10), (8, 11)]
    pr = [(0, 1), (2, 3), (4, 9), (5, 7)]
    ps = [(0, 1), (6, 7), (8, 9), (10, 11)]

    b = [(0, 15, 27), (8, 17, 35), (2, 19, 30), (1, 22, 34)]
    c = [(10, 16, 31), (11, 18, 28), (4, 20, 33), (7, 21, 29),
         (5, 23, 32), (12, 13, 14), (24, 25, 26)]
    bq = [(3, 19, 35), (0, 1, 2), (6, 17, 34), (8, 22, 27), (9, 15, 30)]
    cq = [(6, 13, 32), (7, 18, 26), (3, 14, 28), (5, 21, 31),
          (4, 16, 25), (9, 12, 33), (10, 23, 24), (11, 20, 29)]

    cosets = [rectangle(pair, triple)
              for rows, cols in [(pr, b), (ps, c), (r, cq), (s, bq)]
              for pair, triple in product(rows, cols)]
    cosets.extend([rectangle([1, 7, 9], [3, 6]),
                   rectangle([1, 7, 9], [9]),
                   rectangle([0], [3, 6])])

    indices = [check_coset(x) for x in cosets]
    require(Counter(indices) == {72: 71, 144: 1, 216: 1}, "Wrong indices")
    require(all(x.isdisjoint(y) for x, y in combinations(cosets, 2)), "Overlap")
    covered = set.union(*cosets)
    require(G - covered == rectangle([0], [9]), "Wrong missing point")
    counts = Counter(gcd(a, b) for a, b in combinations(indices, 2))
    require(counts == {72: 2628}, "Wrong gcds")
    print(f"Group order {len(G)}. Verified {len(cosets)} disjoint left cosets.")
    print(f"Covered {len(covered)} elements. Only (0, 9) is missing.")
    print("Indices 72 (71 times), 144 (once), 216 (once).")
    print(f"All {counts[72]} pairs have gcd 72 < {len(cosets)}.")


if __name__ == "__main__":
    main()
