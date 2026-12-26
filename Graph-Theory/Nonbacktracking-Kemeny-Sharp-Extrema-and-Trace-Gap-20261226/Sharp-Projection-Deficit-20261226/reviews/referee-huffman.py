"""Check degree/leaf weighted Huffman costs on small unlabelled trees."""
from collections import defaultdict
from heapq import heappop, heappush, heapify
import networkx as nx


def value(G, vertices, edges, internal_weight):
    # Sum weighted distances by traversing edges from the leaves up.
    masses = {u: 7 if G.degree[u] == 1 else internal_weight * G.degree[u]
              for u in vertices}
    N = sum(masses.values())
    total = 0
    for u, v in reversed(edges):
        a = masses[v]
        masses[u] += a
        total += a*(N-a)
    return total


def huffman(degrees, internal_weight):
    leaves = degrees.count(1)
    remain = degrees[leaves:]
    N = 7*leaves+sum(remain)*internal_weight
    output = leaves*7*(N-7)
    weights = [7]*leaves
    heapify(weights)
    for d in remain[:-1]:
        a = internal_weight*d+sum(heappop(weights) for _ in range(d-1))
        heappush(weights,a)
        output += a*(N-a)
    assert len(weights)==remain[-1]
    return output


if __name__ == "__main__":
    totals = defaultdict(int)
    for n in range(3, 16):
        best = {}
        for G in nx.nonisomorphic_trees(n):
            ds = tuple(sorted(d for _, d in G.degree()))
            E = list(nx.bfs_edges(G,0))
            for w in [0,1]:
                score = value(G, list(G), E,w)
                key = ds, w
                best[key] = min(score,best.get(key, score))
            totals["trees"]+=1
        for (ds,w),b in best.items():
            assert b==huffman(ds,w), (ds,w,b)
        totals["degree sequences"] += len(best)//2
    print(dict(totals))
