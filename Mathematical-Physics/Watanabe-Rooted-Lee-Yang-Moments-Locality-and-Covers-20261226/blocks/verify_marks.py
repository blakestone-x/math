"""Independent exact zero-field checks for marks.md. Standard library only."""
from fractions import Fraction as Q
from functools import cache
from itertools import combinations, combinations_with_replacement, product


def moments(n, m, edges):
    # Weight numerators after clearing all denominators simultaneously.
    expanded = [(1 << (m*u+s), 1 << (m*v+perm[s]), p.numerator, p.denominator)
                for u, v, p, perm in edges for s in range(m)]
    sums = [1]*(1 << (n*m))
    for state in range(len(sums)):
        for u, v, a, b in expanded:
            sums[state] *= a if bool(state & u) != bool(state & v) else b
    # Walsh transform. Entry j now sums the spin product on subset j.
    for k in range(n*m):
        step = 1 << k
        for x in range(len(sums)):
            if x & step:
                continue
            a, b = sums[x], sums[x+step]
            sums[x], sums[x+step] = a+b, a-b

    @cache
    def moment(root, sites):
        if (int(root is not None)+len(sites)) % 2:
            return Q(0)
        total = 0
        for sheets in product(range(m), repeat=len(sites)):
            mask = 0 if root is None else 1 << root
            for v, s in zip(sites, sheets):
                mask ^= 1 << (m*v+s)
            total += sums[mask]
        return Q(total, sums[0])

    @cache
    def cumulant(root, sites):
        value = moment(root, sites)
        for k in range(1, len(sites), 2):
            for I in combinations(range(len(sites)), k):
                A = tuple(sites[i] for i in I)
                B = tuple(s for j, s in enumerate(sites) if j not in I)
                value -= cumulant(root, A) * moment(None, B)
        return value
    return cumulant


def check(name, n, m, edges, order):
    base = moments(n, 1, [(u, v, p, (0,)) for u, v, p, _ in edges])
    lifted = moments(n, m, edges)
    strict = repeated = 0
    for r in range(1, order//2+1):
        for root in range(n*m):
            for sites in combinations_with_replacement(range(n), 2*r-1):
                gap = lifted(root, sites) - base(root//m, sites)
                assert (-1)**(r-1)*gap > 0
                strict += 1
                repeated += int(len(set((root//m,)+sites)) < 2*r)
    print(name, "through order", order, "strict tests", strict,
          "including repeated lists", repeated)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    # A simple 2-connected base with two disjoint negative triangles.
    # Each added path has tanh J_eff = (1/3)^2, below its mate's 1/3.
    G = [(u, v, Q(1, 2), (0, 1)) for u, v in combinations(range(4), 2)]
    for u, v, w in ((0, 1, 4), (2, 3, 5)):
        G += [(u, w, Q(1, 2), (1, 0)), (v, w, Q(1, 2), (0, 1))]
    check("subdivided matching on K4", 6, 2, G, 6)

    # No deck transitivity. The two independent transpositions generate S3.
    identity = (0, 1, 2)
    F = [(0, 1, Q(1, 2), identity), (0, 1, Q(1, 3), (1, 0, 2)),
         (1, 2, Q(2, 3), identity), (2, 0, Q(3, 5), (0, 2, 1))]
    check("three-sheet nonregular cover", 3, 3, F, 8)
