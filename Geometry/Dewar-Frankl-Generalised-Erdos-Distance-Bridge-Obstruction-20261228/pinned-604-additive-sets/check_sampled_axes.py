"""Finite checks for sampled-axes.md. Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import gcd

if not __debug__:
    raise RuntimeError("Use assertions")


def axis(u, v):
    a, b = (2*(y-x) for x, y in zip(u, v))
    c = sum(y*y-x*x for x, y in zip(u, v))
    g = gcd(a, b, c)
    if a < 0 or (not a and b < 0):
        g = -g
    return a//g, b//g, c//g


def graph(n):
    sites = list(product(range(n), repeat=2))
    groups = defaultdict(dict)
    for i, j in combinations(range(len(sites)), 2):
        key = axis(sites[i], sites[j])
        assert i not in groups[key] and j not in groups[key]
        groups[key][i], groups[key][j] = j, i
    out = []
    for (a, b, c), partners in groups.items():
        if len(partners) >= 4 and sum(a*x+b*y == c for x, y in sites) >= 2:
            out.append(partners)
    return out


def overlap():
    # Check collisions for all pairs of sources in the grid, without
    # restricting to the colors at a single site.
    n = 25
    images = defaultdict(list)
    for partners in graph(5):
        for a, b in permutations(partners, 2):
            images[partners[a], partners[b]].append((a, b))
    singles = doubles = 0
    for entries in images.values():
        assert len({a for a, b in entries}) == len(entries) <= n
        assert len({b for a, b in entries}) == len(entries)
        for a, b in entries:
            same = [int(c in (a, b))+int(d in (a, b)) for c, d in entries]
            assert same.count(2) <= 2 and same.count(1) <= 2
            singles += same.count(1)
            doubles += same.count(0)
    assert singles*doubles
    # Enumerate the uniform t=3 sample exactly. The finite version
    # uses the two conditional inclusion probabilities.
    total = distinct = clean = 0
    for old in combinations(range(n), 3):
        source = set(old)
        for entries in images.values():
            present = [(a, b) for a, b in entries if a in source and b in source]
            total += len(present)
            distinct += bool(present)
            if len({frozenset(e) for e in present}) == 1:
                clean += len(present)
    assert clean <= 2*distinct
    assert clean >= total*(1-F(2, n-2))
    print("images", len(images), "one source shared", singles, "disjoint", doubles,
          "sampled triples", total, "surviving", clean, "distinct", distinct)


def matrix_product(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def incidence(weights, colors):
    # Enumerate the price for reusing a complete earlier witness.
    # Compare to (8) before applying the overlap hypothesis.
    n = len(weights)
    bound = max(map(sum, weights))
    matrix = [[F(x, bound) for x in row] for row in weights]
    cap = max(map(max, matrix))
    power = matrix
    for gap in (1, 2, 3):
        assert max(map(max, power)) <= cap
        exact = estimate = F(0)
        for v, z in product(range(n), repeat=2):
            common = colors[v].keys() & colors[z].keys()
            exact += power[v][z]*sum(matrix[v][colors[v][a]] for a in common)
            estimate += power[v][z]*cap*len(common)
        assert 0 < exact <= estimate
        print("color reuse gap", gap, "weight", exact, "bound", estimate)
        power = matrix_product(power, matrix)


def copies(n, groups):
    colors = [dict() for _ in range(n)]
    weights = [[0]*n for _ in range(n)]
    adj = [[] for _ in range(n)]
    edges = []
    for c, matching in enumerate(groups):
        pairs = [(x, y) for x, y in matching.items() if x < y]
        for a, b in pairs:
            colors[a][c] = b
            colors[b][c] = a
            for i, j in pairs:
                if (i, j) == (a, b):
                    continue
                mask = (1 << i) | (1 << j)
                adj[a].append((b, len(edges), mask))
                adj[b].append((a, len(edges), mask))
                edges.append((a, b, mask))
                weights[a][b] += 1
                weights[b][a] += 1
    incidence(weights, colors)
    return adj, edges


def short_cycle_free(n, edges):
    neighbors = [set() for _ in range(n)]
    for x, y in edges:
        assert x != y and y not in neighbors[x]
        neighbors[x].add(y)
        neighbors[y].add(x)
    for a, b in combinations(range(n), 2):
        common = neighbors[a] & neighbors[b]
        assert len(common) <= 1 and not (common and a in neighbors[b])
    return neighbors


def sampling():
    # Each multigraph copy is specified by its endpoints and witness
    # mask. Record the sampling events forcing deletion of a copy.
    n = 9
    adj, edges = copies(n, graph(3))
    events = Counter()
    kill = defaultdict(set)

    def visit(start, v, last, prior, mask):
        if len(prior) >= 4:
            return
        for z, e, witness in adj[v]:
            if e == last:
                continue
            reuse = (witness & mask).bit_count()
            required = mask | witness
            if reuse:
                if reuse == 1:
                    reason = "one"
                elif witness in prior:
                    reason = "same"
                    assert witness != prior[-1]
                else:
                    reason = "cross"
                events[reason, required] += 1
                kill[e].add(required)
            else:
                if z == start:
                    events["closed", required] += 1
                    kill[e].add(required)
                visit(start, z, e, prior+(witness,), required)

    for start in range(n):
        visit(start, start, None, (), 0)
    # Exact expected counts at p=1/3 by witness probabilities, then
    # by enumerating all vertex samples and checking each deletion.
    expected, exhaustive = Counter(), Counter()
    for (reason, mask), count in events.items():
        expected[reason] += F(count, 3**mask.bit_count())
    assert set(expected) == {"one", "same", "cross", "closed"}
    before = after = 0
    for sample in range(1 << n):
        mass = 2**(n-sample.bit_count())
        for (reason, mask), count in events.items():
            if mask & sample == mask:
                exhaustive[reason] += count*mass
        kept = []
        for e, (x, y, w) in enumerate(edges):
            if w & sample == w:
                before += mass
                if not any(a & sample == a for a in kill[e]):
                    kept.append((x, y))
        after += mass*len(kept)
        short_cycle_free(n, kept)
    assert 0 < after < before and F(before, 3**n) == F(len(edges), 9)
    assert all(expected[key]*3**n == exhaustive[key] for key in expected)
    print("masks", 1 << n, "copies", len(edges), "expected walks",
          {k: str(expected[k]) for k in sorted(expected)})
    print("mean copies before deletion", F(before, 3**n), "after", F(after, 3**n))


def components():
    # Two disjoint Petersen graphs have minimum degree three and
    # girth five, so take l=2.
    vertices = list(combinations(range(5), 2))
    edges = [(offset+i, offset+j) for offset in (0, 10)
             for i, j in combinations(range(10), 2)
             if set(vertices[i]).isdisjoint(vertices[j])]
    graph = short_cycle_free(20, edges)
    assert min(map(len, graph)) == 3
    for v, neighbors in enumerate(graph):
        destinations = [w for u in neighbors for w in graph[u] if w != v]
        assert len(set(destinations)) == len(destinations) == 6
        assert len({v} | neighbors | set(destinations)) == 10
    print("girth test roots", len(graph), "distance-two endpoints per root", 6)


if __name__ == "__main__":
    overlap()
    sampling()
    components()
