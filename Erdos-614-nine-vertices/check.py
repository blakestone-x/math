"""Finite diagnostics for the nine-vertex argument. Python 3.9+, no dependencies."""

from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import comb


def edge(g, x, y):
    g[x].add(y)
    g[y].add(x)


def collision_test(g):
    """Compare a brute path census with separate four- and six-cycle counts."""
    pairs = Counter()
    for s, neighbors in enumerate(g):
        for a in neighbors:
            for b in g[a] - {s}:
                for t in g[b] - {a, s}:
                    pairs[s, t] += 1
    collisions = sum(comb(n, 2) for n in pairs.values())
    # Vertices 0,1,2,3 are on the left. Two left vertices and two
    # common right neighbors specify each four-cycle exactly once.
    c4 = weight = c6 = 0
    for x, y in combinations(range(4), 2):
        for a, b in combinations(g[x] & g[y], 2):
            c4 += 1
            weight += sum(len(g[v]) - 2 for v in (x, y, a, b))
    # Every six-cycle uses three left vertices. Their three consecutive
    # pairs each require a different common right neighbor.
    for x, y, z in combinations(range(4), 3):
        for a, b, c in product(g[x] & g[y], g[y] & g[z], g[z] & g[x]):
            c6 += len({a, b, c}) == 3
    assert collisions == 2*weight + 6*c6
    return c4, c6, collisions


def bipartite_census():
    reps = allowed = fours = sixes = collisions = 0
    # Canonically sort the five right-hand neighborhoods. This covers all
    # 4-by-5 labeled bipartite graphs up to permutations of the right side.
    for masks in combinations_with_replacement(range(16), 5):
        reps += 1
        g = [set() for _ in range(9)]
        for j, mask in enumerate(masks, 4):
            for i in range(4):
                if (mask >> i) & 1:
                    edge(g, i, j)
        c4, c6, pairs = collision_test(g)
        if min(map(len, g)) < 2:
            allowed += 1
            fours += c4
            sixes += c6
            collisions += pairs
    assert reps == comb(20, 5)
    print(f"4+5 representatives {reps}, admissible {allowed}")
    print(f"admissible totals: C4 {fours}, C6 {sixes}, path pairs {collisions}")


def heavy_switch():
    # For each choice of two opposite pairs on a six-cycle add two paths
    # of length three with fresh vertices. Locate a nine-vertex obstruction
    # directly by testing the minimum degrees of all size-nine subsets.
    count = 0
    for i, j in combinations(range(3), 2):
        g = [set() for _ in range(10)]
        for v in range(6):
            edge(g, v, (v+1) % 6)
        for a, z in ((i, 6), (j, 8)):
            edge(g, a, z)
            edge(g, z, z+1)
            edge(g, z+1, a+3)
        good = [set(vs) for vs in combinations(range(10), 9)
                if min(len(g[v] & set(vs)) for v in vs) >= 2]
        assert good
        count += 1
    print(f"opposite-pair switches giving forbidden sets {count}")


def all_six_vertex_graphs():
    """Check also the triangle case and the local square estimate in Section 7."""
    edges = list(combinations(range(6), 2))
    crossing = cycles = 0
    for mask in range(1 << len(edges)):
        g = [set() for _ in range(6)]
        for i, (x, y) in enumerate(edges):
            if (mask >> i) & 1:
                edge(g, x, y)
        p = max(len(g[x] & g[y]) for x, y in edges)
        for s in range(6):
            ends = [[] for _ in range(6)]
            for a in g[s]:
                for b in g[a] - {s}:
                    for t in g[b] - {s, a}:
                        ends[t].append((a, b))
            c6 = 0
            for t, paths in enumerate(ends):
                for (a, b), (c, d) in combinations(paths, 2):
                    if a == c or b == d:
                        continue
                    if a == d or b == c:
                        assert b in g[s] or a in g[t]
                        assert d in g[s] or c in g[t]
                        crossing += 1
                    else:
                        c6 += 1
            # A pair of internally disjoint paths from s to t is a C6 through
            # s, with t opposite. Each edge s-u lies on |ends[u]| squares.
            mu = [len(ends[u]) for u in g[s]]
            assert sum(mu) % 2 == 0
            assert sum(m*m for m in mu) <= 2*c6 + 4*p*sum(mu)
            cycles += c6
    assert cycles % 6 == 0
    print(f"six-vertex graphs {1 << len(edges)}, crossing path pairs {crossing}, "
          f"six-cycles {cycles//6}")


def quadrangle(q):
    """Construct the symplectic incidence graph over a small prime field."""
    def normalized(x):
        pivot = next(v for v in x if v)
        return tuple(v*pow(pivot, -1, q) % q for v in x)

    def perpendicular(x, y):
        return (x[0]*y[1] - x[1]*y[0] + x[2]*y[3] - x[3]*y[2]) % q == 0

    points = sorted({normalized(x) for x in product(range(q), repeat=4) if any(x)})
    labels = {x: i for i, x in enumerate(points)}
    lines = set()
    for x, y in combinations(points, 2):
        if perpendicular(x, y):
            line = {labels[y]}
            for t in range(q):
                z = normalized(tuple((a+t*b) % q for a, b in zip(x, y)))
                line.add(labels[z])
            lines.add(tuple(sorted(line)))
    m = q**3 + q**2 + q + 1
    assert len(points) == len(lines) == m
    g = [set() for _ in range(2*m)]
    for i, line in enumerate(sorted(lines), m):
        for v in line:
            edge(g, i, v)
    assert all(len(row) == q+1 for row in g)
    # Compute all three-edge paths from points to lines. Distinct endpoints,
    # all nonincident, rule out C6 and C4 without invoking the geometry.
    for s in range(m):
        ends = [t for u in g[s] for v in g[u] - {s} for t in g[v] - {u}]
        assert len(set(ends)) == len(ends) == (q+1)*q*q
        assert set(ends) == set(range(m, 2*m)) - g[s]
    print(f"q={q}, n={2*m}, edges={m*(q+1)}, unique point-line paths={m*(q+1)*q*q}")


if __name__ == "__main__":
    heavy_switch()
    bipartite_census()
    all_six_vertex_graphs()
    for prime in (2, 3, 5, 7):
        quadrangle(prime)
