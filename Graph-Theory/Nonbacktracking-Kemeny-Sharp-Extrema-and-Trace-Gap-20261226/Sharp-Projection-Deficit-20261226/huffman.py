"""Check the reduction to weighted distances and the Huffman construction.

The small comparison uses explicit all-pairs tree distances. The independent
32-slot test enumerates degree multisets, then uses the generalized Huffman
algorithm, with zero internal and unit leaf weights in the prefix problem.
"""
from collections import Counter
from fractions import Fraction as Q
from heapq import heapify, heappush, heappop

import networkx as nx


def wiener_value(internal, t, terminal_only=False):
    """Unordered weighted distance sum for fixed degrees, by star merging."""
    assert t >= 2 and all(d >= 2 for d in internal)
    assert sum(d-2 for d in internal) == t-2
    mass = [1 if terminal_only else 7]*t
    N = sum(mass) + (0 if terminal_only else sum(internal))
    heapify(mass)
    if not internal:  # one edge
        return mass[0]*mass[1]
    answer = 0
    for i, d in enumerate(sorted(internal)):
        last = i == len(internal)-1
        center = 0 if terminal_only else d
        for _ in range(d if last else d-1):
            a = heappop(mass)
            center += a
            answer += a*(N-a)
        heappush(mass, center)
    assert mass == [N]
    return answer


def partitions(n, low=1):
    if not n:
        yield ()
    else:
        for x in range(low, n+1):
            for p in partitions(n-x, x):
                yield (x,)+p


def optimal_prefix(k):
    # k >= 3. Suppressing a degree-two vertex strictly lowers TW.
    best = None
    opts = []
    num = 0
    for p in partitions(k-2):
        num += 1
        d = tuple(x+2 for x in p)
        tw = wiener_value(d, k, terminal_only=True)
        b = Q(2*tw, k*k) - Q(2*(k-1), k)
        b += sum(Q((x-2)*(x-3), 6*x) for x in d)
        if best is None or b < best:
            best, opts = b, []
        if best == b:
            opts.append(Counter(d))
    return num, best, opts


def exhaustive(m):
    """Compare every degree multiset to true minima over all tree shapes."""
    minima = {}
    num = 0
    for T in nx.nonisomorphic_trees(m):
        num += 1
        d = dict(T.degree)
        internal = tuple(sorted(j for j in d.values() if j > 1))
        t = m-len(internal)
        distances = [(v, w, r) for v, row in nx.all_pairs_shortest_path_length(T)
                     for w, r in row.items() if v < w]
        for terminal_only in [True, False]:
            wt = {i: (int(j == 1) if terminal_only else (7 if j == 1 else j))
                  for i, j in d.items()}
            wi = sum(wt[v]*wt[w]*r for v, w, r in distances)
            key = (internal, t, terminal_only)
            minima[key] = min(wi, minima.get(key, wi))
    for key, actual in minima.items():
        assert wiener_value(*key) == actual
    return num, len(minima)//2


if __name__ == '__main__':
    cases = [exhaustive(m) for m in range(2, 16)]
    print("all trees of orders 2 through 15", sum(a for a, b in cases))
    print("degree multisets across orders, each tested with both laws",
          sum(b for a, b in cases))
    num, best, opts = optimal_prefix(32)
    assert num == 5604 and best == Q(31601, 8448)
    assert opts == [Counter({11: 1, 4: 10, 3: 1})]
    print("32-slot degree multisets", num, "optimum", best, "degrees", opts)
