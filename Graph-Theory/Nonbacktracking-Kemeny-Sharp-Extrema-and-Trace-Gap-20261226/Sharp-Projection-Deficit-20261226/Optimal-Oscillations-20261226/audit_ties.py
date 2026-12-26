"""Independent exact tests for optimum.py, Python 3.10+ standard library only.

Run with the directory containing optimum.py on PYTHONPATH or put this file
next to it. Use python -B audit_ties.py with assertions enabled.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import cache
from heapq import heappush, heappop
from itertools import combinations_with_replacement
from random import Random

import optimum


@cache
def rooted(n):
    """A rooted tree is a multiset of smaller rooted trees."""
    return tuple(forest(n-1, n-1))


def forest(n, cap, first=(1, ())):
    if n == 0:
        yield ()
    for s in range(first[0], min(n, cap)+1):
        for subtree in rooted(s):
            if (s, subtree) >= first:
                for rest in forest(n-s, cap, (s, subtree)):
                    yield (subtree,) + rest


def trees(n):
    """Canonical unrooted representatives by the one or two centroids."""
    yield from forest(n-1, (n-1)//2)
    if n % 2 == 0:
        for a, b in combinations_with_replacement(rooted(n//2), 2):
            # Root at the first centroid. The second is its only half-size branch.
            yield a+(b,)


def degrees_and_pairs(tree, parent):
    """Mass, weighted depth, unordered all-pairs sum, sorted degrees."""
    d = len(tree)+parent
    mass = 7 if d == 1 else d
    depth = pairs = 0
    degrees = [d]
    for branch in tree:
        m, h, a, ds = child(branch)
        h += m
        pairs += a + mass*h + m*depth
        mass += m
        depth += h
        degrees.extend(ds)
    return mass, depth, pairs, tuple(sorted(degrees))


@cache
def child(branch):
    return degrees_and_pairs(branch, 1)


def candidate(n, degrees, pairs):
    t = degrees.count(1)
    high = tuple(d for d in degrees if d > 3)
    N = 2*(n+t-1)
    charge = sum(Q(d-5, 6)+Q(1, d) for d in high)
    D = Q(2*t+4, 3) - Q(2*(n-2*t)-1, N) + Q(2*pairs-13*t, N*N) + charge
    return D, t, high


def exhaustive(end=18):
    # Independent tree counts for orders starting at 2, OEIS A000055.
    counts = [1, 1, 2, 3, 6, 11, 23, 47, 106, 235, 551, 1301, 3159,
              7741, 19320, 48629, 123867, 317955, 823065]
    total = classes = 0
    families = {}
    winners = []
    for s in range(2, end+1):
        best = {}
        seen = 0
        for tree in trees(s):
            seen += 1
            N, _, pairs, ds = degrees_and_pairs(tree, 0)
            assert N == 2*(s+3*ds.count(1)-1)
            if ds not in best or pairs < best[ds][0]:
                best[ds] = pairs, 1, tree
            elif pairs == best[ds][0]:
                best[ds] = pairs, best[ds][1]+1, tree
        assert seen == counts[s-2]
        total += seen
        classes += len(best)
        for ds, (pairs, multiplicity, tree) in best.items():
            assert multiplicity == 1, (s, ds, multiplicity)
            n = s+2*ds.count(1)
            D, t, high = candidate(n, ds, pairs)
            assert D == optimum.cost(n, t, high), (n, t, high)
            families.setdefault(n, []).append((D, t, high))
            if s <= 9:
                winners.append((tree, D))
    print("Unlabelled trees:", total, "through order", end)
    print("Degree classes with unique minima and matching costs:", classes)
    for n in range(6, end+5):
        assert sorted(families[n]) == sorted(optimum.full(n))
    print("Exact all-degree lists match for orders 6 through", end+4)
    return winners


def expand(tree):
    """Build a triangle-ended graph directly from an unrooted tree."""
    graph = []

    def node(branch, parent=None):
        v = len(graph)
        graph.append([])
        if parent is not None:
            graph[parent].append(v)
            graph[v].append(parent)
        for sub in branch:
            node(sub, v)
    node(tree)
    for v in range(len(graph)):
        if len(graph[v]) == 1:
            i = len(graph)
            graph[v].extend([i, i+1])
            graph.extend([[v, i+1], [v, i]])
    return graph


def solve(rows):
    """Sparse rational Gaussian elimination. Matrix given with one RHS."""
    n = len(rows)
    for j, row in enumerate(rows):
        a = row.pop(j)
        for i in row:
            row[i] = Q(row[i], a)
        for lower in rows[j+1:]:
            if j in lower:
                b = lower.pop(j)
                for i, v in row.items():
                    lower[i] = lower.get(i, 0)-b*v
                    if lower[i] == 0:
                        del lower[i]
    x = [0]*n
    for j in reversed(range(n)):
        b = rows[j].pop(n, 0)
        x[j] = b-sum(v*x[i] for i, v in rows[j].items())
    return x


def direct(graph):
    """Kill tails for first hits. Project by solving the centered Poisson equation."""
    arcs = [(u, v) for u, nbrs in enumerate(graph) for v in nbrs]
    N = len(arcs)
    index = {edge: i for i, edge in enumerate(arcs)}
    L = []
    for i, (u, v) in enumerate(arcs):
        row = {index[v, z]: -1 for z in graph[v] if z != u}
        row[i] = len(row)
        L.append(row)
    hit = trace = 0
    for target, nbrs in enumerate(graph):
        d = len(nbrs)
        out = {index[target, v] for v in nbrs}
        # Row i of L is (degree(head)-1) times row i of I-P.
        kill = [{i: 1} if i in out else row | {N: row[i]}
                for i, row in enumerate(L)]
        hit += Q(d*sum(solve(kill)), N*N)
        # L z corresponds to N * indicator(tail=target) - d.
        # Ground a single arbitrary arc and then center the solution.
        poisson = [row | {N: row[i]*(N*(i in out)-d)}
                   for i, row in enumerate(L)]
        poisson[-1] = {N-1: 1}
        z = solve(poisson)
        trace += (Q(sum(z[i] for i in out), d)-Q(sum(z), N))/N
    return Q(len(graph), 2)-hit+trace


def heap(n, ds):
    """Standard minimum heap, one star at a time including every degree two."""
    t = ds.count(1)
    A = [7]*t
    N = sum(ds)+6*t
    pairs = 0
    if t == len(ds):
        pairs = 49
    else:
        for i in range(t, len(ds)):
            d = ds[i]
            new = d
            for _ in range(d-1+(i == len(ds)-1)):
                a = heappop(A)
                pairs += a*(N-a)
                new += a
            heappush(A, new)
        assert A == [N]
    return candidate(n, ds, pairs)


def uncompressed():
    rng = Random(271828)
    tests = 0
    for t in [45, 46, 47, 63, 64, 65, 90, 127, 128, 129, 179, 180, 181,
              255, 256, 257, 509, 1024, 1439, 1440, 1441, 2047]:
        for high in optimum.SHORTLIST:
            m = rng.randrange(0, 12*t)
            c = t-2-sum(d-2 for d in high)
            ds = (1,)*t+(2,)*m+(3,)*c+high
            n = len(ds)+2*t
            assert heap(n, ds) == (optimum.cost(n, t, high), t, high)
            tests += 1
    print("Exact heap comparisons across the shortlist:", tests)


if __name__ == "__main__":
    assert __debug__
    winners = exhaustive()
    orders = Counter()
    for tree, D in winners:
        G = expand(tree)
        result = direct(G)
        assert result == D, (tree, D, result)
        orders[len(G)] += 1
    print("Exact direct arc solves:", sum(orders.values()), "graphs of orders",
          min(orders), "through", max(orders))
    uncompressed()
