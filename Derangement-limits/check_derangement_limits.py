"""Finite checks for the derangement-limit construction. No external packages.

These checks test exact inequalities, letter constructions, and the counting
identities on a small model. The proof for arbitrary sizes is in the manuscript.
"""
from fractions import Fraction as Q
from itertools import permutations, product
from math import factorial


def check_bounds():
    """Certify one concrete admissible b using only coefficient bounds."""
    lo, hi, b = Q(1, 10), Q(6, 25), 4096

    def tail(z, m):
        # Sum of (1+4^(n-1))*z^n over n > m.
        return z ** (m + 1) / (1 - z) + z * (4 * z) ** m / (1 - 4 * z)

    assert sum(factorial(i) * lo**i for i in range(1, 13)) + tail(lo, 12) + lo**50 < 1
    assert factorial(11) * hi**12 > 1
    assert tail(hi, b) < lo**50
    assert 10 * lo / (1 - lo) > 1
    print("Exact root, truncation, and overlap inequalities pass for b =", b)


def reserve(n, j):
    # First n-22 positions in the path order 2,1,4,3,...
    path = [v + 1 if v % 2 else v - 1 for v in range(1, n - 21)]
    labels = []
    for v in sorted(path):
        value = v + 3 if v % 2 else v - 1
        copies = j if v == path[0] else 24 - j if v == path[-1] else 1
        labels.extend((value, i) for i in range(copies))
    rank = {p: h + 1 for h, p in enumerate(sorted(labels))}
    return tuple(rank[p] for p in labels)


def check_letters():
    seen = set()
    for n, j in product(range(50, 101), range(2, 12)):
        p = reserve(n, j)
        assert len(set(p)) == len(p) == n and p not in seen
        seen.add(p)
        graph = [set() for _ in p]
        for x in range(n):
            for y in range(x):
                if p[x] < p[y]:
                    graph[x].add(y)
                    graph[y].add(x)
        interior = {v for v in range(n) if len(graph[v]) > 1}
        assert len(interior) == n - 24
        assert all(graph[v] <= interior and len(graph[v]) == 1
                   for v in range(n) if v not in interior)
        ends = [v for v in interior if len(graph[v] & interior) == 1]
        assert len(ends) == 2
        assert sorted(len(graph[v]) - 1 for v in ends) == [j, 24 - j]
        assert all(graph[v] <= interior and len(graph[v]) == 2
                   for v in interior if v not in ends)
        reached, todo = set(), [ends[0]]
        while todo:
            v = todo.pop()
            if v not in reached:
                reached.add(v)
                todo.extend(graph[v] - reached)
        assert len(reached) == n
    print(len(seen), "reserved permutations have the prescribed inversion trees")


def direct(a, b):
    return a + tuple(x + len(a) for x in b)


def skew(a, b):
    return tuple(x + len(b) for x in a) + b


def fixed(p):
    return any(i == x for i, x in enumerate(p, 1))


def first_block(p):
    for i in range(1, len(p) + 1):
        if max(p[:i]) == i:
            return p[:i]
    raise ValueError("Expected a nonempty permutation")


def check_small_model():
    # Section 4 on a toy D with decreasing blocks of sizes 1,2,3;
    # X consists of increasing permutations. Here b=3, M=4.
    b, M, N = 3, 4, 11
    letters = {tuple(range(k, 0, -1)) for k in range(1, b + 1)}
    D = [{()}]
    X = [tuple(range(1, k + 1)) for k in range(N + 1)]
    Z = [set(permutations(X[k])) for k in range(M + 1)]
    W = [{()}] + [{p for p in Z[k] if first_block(p) not in letters}
                  for k in range(1, M + 1)]
    for n in range(1, N + 1):
        D.append({direct(a, p) for a in letters if len(a) <= n
                  for p in D[n - len(a)]})
    for n in range(M + 1, N + 1):
        direct_branch = {direct(p, q) for i in range(M + 1)
                         for p in D[n - i] for q in Z[i]}
        canonical = [direct(p, q) for i in range(M + 1)
                     for p in D[n - i] for q in W[i]]
        assert len(canonical) == len(direct_branch) and set(canonical) == direct_branch
        main_skew = [skew(p, X[i]) for i in range(1, n - b) for p in D[n - i]]
        assert len(set(main_skew)) == len(main_skew)
        assert set(main_skew).isdisjoint(direct_branch)
        for i in range(1, n - b):
            for p in D[n - i]:
                if i >= b and n - i > i:
                    assert not fixed(skew(p, X[i]))
                if i < b and p[:i+1] == tuple(range(i+1, 0, -1)):
                    assert fixed(skew(p, X[i]))
        for i in range(b + 1, n - b):
            assert all(not fixed(skew(p, q)) for p in D[n - i] for q in D[i])
    print("Toy direct and skew branch counts and fixed-point tests pass through n =", N)


if __name__ == "__main__":
    check_bounds()
    check_letters()
    check_small_model()


def check_finite_bases():
    from itertools import combinations
    for n in range(1, 8):
        inc = [tuple(range(1, k+1)) for k in range(n+1)]
        dec = [tuple(reversed(a)) for a in inc]
        for p in permutations(inc[n]):
            triples = {tuple(sorted(t).index(x)+1 for x in t)
                       for t in combinations(p, 3)}
            longest = max(k for k in range(1, n+1)
                          if any(t == tuple(sorted(t, reverse=True))
                                 for t in combinations(p, k)))
            assert (not triples & {(2,1,3),(3,2,1),(1,3,2)}) == any(
                p == skew(inc[n-i], inc[i]) for i in range(n+1))
            for k in range(n+1):
                common = not triples & {(2,1,3),(3,1,2)}
                assert (common and (1,3,2) not in triples and longest <= k+1) == any(
                    p == skew(inc[n-i], dec[i]) for i in range(k+1))
                if k:
                    assert (common and (2,3,1) not in triples and longest <= k) == any(
                        p == direct(inc[n-i], dec[i]) for i in range(k+1))
    print("All three finite forbidden-list tests pass through length 7")


if __name__ == "__main__":
    check_finite_bases()
