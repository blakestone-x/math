"""Exhaustive small simple graphs and exact trace refinement. Stdlib only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations

from check import subsets


def graphs(n):
    edges = list(combinations(range(n), 2))
    for chosen in subsets(edges):
        adj = [set() for _ in range(n)]
        for i, j in chosen:
            adj[i].add(j)
            adj[j].add(i)
        found = {0}
        while True:
            next_found = found.union(*(adj[x] for x in found))
            if next_found == found:
                break
            found = next_found
        if len(found) == n:
            yield adj


def check(adj, stats):
    vertices = tuple(range(len(adj)))
    degree = [len(a) for a in adj]
    p = {(v, w): F(w in adj[v], degree[v]) for v in vertices for w in vertices}
    traces = {vertices: p}

    def eliminate(s, i):
        t = tuple(sorted(s+(i,)))
        h = traces[t]
        return {(v, w): h[v, w]+h[v, i]*h[i, w]/(1-h[i, i]) for v in s for w in s}

    for s in reversed(list(subsets(vertices))):
        if not s:
            continue
        if s != vertices:
            outside = sorted(set(vertices)-set(s))
            q = traces[s] = eliminate(s, outside[0])
            if len(outside) > 1:
                assert q == eliminate(s, outside[-1])
        q = traces[s]
        stats["traces"] += 1
        for v in s:
            assert sum(q[v, w] for w in s) == 1
            for w in s:
                assert degree[v]*q[v, w] == degree[w]*q[w, v]
        for t in subsets(s):
            if not t or t == s:
                continue
            # This increment is checked after computing all the finer traces.
            stats["nested"] += 1
    for s, q in traces.items():
        for t in subsets(s):
            if not t or t == s:
                continue
            for v in t:
                assert traces[t][v, v] >= q[v, v]+sum(
                    q[v, w]*q[w, v] for w in s if w not in t)
        if max(degree[v] for v in s) >= 2*min(degree[v] for v in s):
            continue
        if len(s) < 2:
            continue
        best = F(0)
        gains = []
        for a in combinations(s, len(s)//2):
            b = tuple(v for v in s if v not in a)
            gain = sum(traces[t][v, v]-q[v, v] for t in (a, b) for v in t)
            gains.append(gain)
            best = max(best, gain)
        average = sum(gains)/len(gains)
        for threshold in (F(1, 3), F(3, 5)):
            bad = sum(q[v, w] >= threshold for v in s for w in s if v != w)
            assert best >= average >= threshold**2*bad/4
            stats["cuts"] += 1
    for threshold in (F(1, 3), F(1, 2), F(2, 3), F(4, 5)):
        d = -(-2//threshold)
        assert d >= 2/threshold
        while d <= max(degree):
            h = tuple(v for v in vertices if degree[v] >= d)
            q = traces[h]
            bad = sum(q[v, w] >= threshold for v in h for w in h if v != w)
            leakage = sum(p[v, w] for v in h for w in vertices if w not in h)
            assert bad*threshold/2 <= leakage
            assert leakage*d <= sum(degree[v] for v in vertices if v not in h)
            stats["leakage"] += 1
            d *= 2


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    totals = Counter()
    for n, expected in ((2, 1), (3, 4), (4, 38), (5, 728)):
        count = 0
        for graph in graphs(n):
            check(graph, totals)
            count += 1
        assert count == expected
        print(f"n={n}: all {count} connected labeled simple graphs")
    print("Counts:", dict(sorted(totals.items())))
    print("PASS exact finite trace checks only")
