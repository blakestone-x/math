"""Coverage certificate: direct subsets of K8, no tree code decoding.
The graph test does not decide geometric realizability.
"""
from collections import Counter
from itertools import combinations

if not __debug__:
    raise RuntimeError("assertions required")


def classify(component, adj):
    size = len(component)
    if max(len(adj[x]) for x in component) == size-1:
        return "S"+str(size)
    internal = [x for x in component if len(adj[x]) >= 2]
    if max(len(adj[x]) for x in component) == 2:
        return "P"+str(size)
    if len(internal) == 2:
        x, y = internal
        assert x in adj[y] and size >= 5
        a, b = sorted([len(adj[x])-1, len(adj[y])-1])
        assert a >= 1 and a+b == size-2
        return "D"+str(a)+str(b)
    assert size == 6 and len(internal) == 3
    x, = [x for x in internal if len(adj[x]) == 3]
    # The three nonleaves form the internal path. A degree-three
    # center or a degree-three endpoint locates the extra pendant.
    return "P5-center" if set(internal)-{x} <= set(adj[x]) else "P5-shoulder"


routes = {
    ("S2", "S6"): "2215", ("S3", "S5"): "2215", ("S4", "S4"): "2215",
    ("D13", "S2"): "2228", ("D22", "S2"): "2228", ("D12", "S3"): "2228",
    ("P5-center", "S2"): "2288/2289", ("P5-shoulder", "S2"): "2288/2289",
    ("P6", "S2"): "2280/2284", ("P5", "S3"): "2264",
    ("P4", "S4"): "2244(3)", ("P4", "P4"): "2285",
    ("P4", "S2", "S2"): "2180", ("S2", "S2", "S4"): "2183",
    ("S2", "S3", "S3"): "2183", ("S2", "S2", "S2", "S2"): "2072"
}

V = set(range(8))
counts = Counter()
partitions = set()
for size in (4, 5, 6):
    for E in combinations(combinations(sorted(V), 2), size):
        neighbors = [[] for _ in V]
        for x, y in E:
            neighbors[x].append(y)
            neighbors[y].append(x)
        if not all(neighbors):
            continue
        remaining = V.copy()
        parts = []
        while remaining:
            tree = {remaining.pop()}
            stack = list(tree)
            for x in stack:
                for y in neighbors[x]:
                    if y in remaining:
                        stack.append(y)
                        tree.add(y)
                        remaining.remove(y)
            parts.append(tree)
        if len(parts)+size != 8:
            continue
        partitions.add(tuple(sorted(map(len, parts))))
        mask = tuple(sorted(classify(t, neighbors) for t in parts))
        counts[mask] += 1
assert set(counts) == set(routes)
assert len(partitions) == 6
print("partitions:", sorted(partitions))
for mask in sorted(counts):
    print("+".join(mask), counts[mask], "->", routes[mask])
print("graph types:", len(counts), "labelled forests:", sum(counts.values()))
