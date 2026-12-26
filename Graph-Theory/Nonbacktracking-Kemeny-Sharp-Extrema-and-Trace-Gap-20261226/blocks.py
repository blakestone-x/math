"""Exact determinant tests for the resistance and two-terminal block bounds.

python blocks.py                         # NetworkX graph atlas, through 7
geng -q -C 8 | python blocks.py --g6     # optional biconnected sweep
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
import sys
import networkx as nx


def det(matrix, omit):
    # Bareiss elimination of positive definite principal minors.
    M = [[v for j, v in enumerate(row) if j not in omit]
         for i, row in enumerate(matrix) if i not in omit]
    if not M:
        return 1
    prev = 1
    for k in range(len(M)-1):
        p = M[k][k]
        assert p > 0
        for i in range(k+1, len(M)):
            for j in range(k+1, len(M)):
                a = p*M[i][j] - M[i][k]*M[k][j]
                assert a % prev == 0
                M[i][j] = a // prev
        prev = p
    assert M[-1][-1] > 0
    return M[-1][-1]


def resistance(graph, s, t, virtual):
    # Contract shorts. Multiply all conductances by L to get integer minors.
    h = [Q(1, 2) - Q(1, graph.degree(i) + int(virtual and i in (s, t)))
         for i in graph]
    reps = list(range(len(graph)))
    edges = []
    L = 1
    for i, j in graph.edges:
        r = h[i]+h[j]
        if r:
            L = lcm(L, r.numerator)
            edges.append((i, j, r))
        else:
            a, b = reps[i], reps[j]
            reps = [a if x == b else x for x in reps]
    fee = h[s]+h[t] if virtual else Q(0)
    if reps[s] == reps[t]:
        return fee
    index = {r: i for i, r in enumerate(sorted(set(reps)))}
    A = [[0] * len(index) for _ in index]
    for i, j, r in edges:
        u, v = index[reps[i]], index[reps[j]]
        c = (L // r.numerator) * r.denominator
        A[u][u] += c
        A[v][v] += c
        A[u][v] -= c
        A[v][u] -= c
    a, b = index[reps[s]], index[reps[t]]
    return fee + Q(L * det(A, {a, b}), det(A, {b}))


def test_graph(g, counts, maxima):
    n = len(g)
    if n < 3 or min(dict(g.degree()).values()) < 2 or not nx.is_connected(g):
        return
    assert list(g) == list(range(n))
    counts['graphs'] += 1
    block = nx.is_biconnected(g)
    for s, t in combinations(g, 2):
        v = resistance(g, s, t, False)
        assert 11*v <= 2*n
        counts['terminal pairs'] += 1
        maxima[(n, 'raw')] = max(maxima.get((n, 'raw'), Q(0)), v/n)
        if block:
            v = resistance(g, s, t, True)
            counts['block terminal pairs'] += 1
            if n == 4 and g.size() == 6:
                assert 11*v == 2*n
                counts['equality'] += 1
            else:
                assert v <= n * (Q(2, 11) - Q(1, 1000)), (g.edges, s, t, v)
            maxima[(n, 'augmented')] = max(maxima.get((n, 'augmented'), Q(0)), v/n)


if __name__ == '__main__':
    graphs = (map(nx.from_graph6_bytes, (line.strip() for line in sys.stdin.buffer))
              if '--g6' in sys.argv else nx.graph_atlas_g())
    stats, maxima = Counter(), {}
    for graph in graphs:
        test_graph(graph, stats, maxima)
    assert stats['graphs']
    print(dict(stats))
    for key in sorted(maxima):
        print(*key, maxima[key])
    for k in (2, 3, 4, 6, 12, 30):
        G = nx.disjoint_union_all([nx.complete_graph(4) for _ in range(k)])
        G.add_edges_from((4*i+1, 4*i+4) for i in range(k-1))
        R = resistance(G, 0, 4*k-3, True)
        assert R == Q(8*k, 11)
        print('cliques', k, 'with both virtual half-edges', R)
