#!/usr/bin/env python3
"""Independent finite checks of the K4-minor-free symmetric-edge facet theorem.

Run with Python 3.10+ and no packages. Generates ALL connected simple graphs
up to seven vertices up to isomorphism, tests the minor directly by branch
sets, and counts facets by pinned labels. No network recurrences are used.
"""
from itertools import combinations, permutations, product
from math import comb


def require(ok, detail):
    if not ok:
        raise AssertionError(detail)


def canonical(neighbors):
    """Least adjacency bit string over all orders with nondecreasing degree."""
    groups = {}
    for i, row in enumerate(neighbors):
        groups.setdefault(len(row), []).append(i)
    cells = [permutations(groups[d]) for d in sorted(groups)]
    positions = list(combinations(range(len(neighbors)), 2))
    best = None
    for blocks in product(*cells):
        order = sum(blocks, ())
        key = 0
        for i, j in positions:
            key = 2 * key + (order[j] in neighbors[order[i]])
        if best is None or key < best:
            best = key
    return best


def extend(graphs, n):
    # Every connected graph has a vertex whose deletion leaves it connected
    # (take a leaf of a spanning tree). Reinsert it with any nonempty neighborhood.
    seen = {}
    for smaller in graphs:
        for mask in range(1, 1 << (n - 1)):
            g = [set(row) for row in smaller] + [set()]
            for i in range(n - 1):
                if mask >> i & 1:
                    g[i].add(n - 1)
                    g[-1].add(i)
            seen.setdefault(canonical(g), g)
    return list(seen.values())


def partitions(n):
    # Unordered partitions into four nonempty sets, by first appearance.
    def generate(i, parts):
        if len(parts) + n - i < 4:
            return
        if i == n:
            yield parts
            return
        for k in range(len(parts)):
            yield from generate(i + 1, parts[:k] + [parts[k] | {i}] + parts[k+1:])
        if len(parts) < 4:
            yield from generate(i + 1, parts + [{i}])
    return list(generate(0, []))


def components(g, vertices):
    remaining = set(vertices)
    while remaining:
        todo = [remaining.pop()]
        found = set(todo)
        while todo:
            new = g[todo.pop()] & remaining
            remaining -= new
            todo.extend(new)
            found.update(new)
        yield found


def has_k4_minor(g, candidates):
    # In a connected graph any four branch sets can absorb all unused
    # vertices, one adjacent vertex at a time, preserving their adjacencies.
    for parts in candidates:
        if not all(any(g[i] & right for i in left)
                   for left, right in combinations(parts, 2)):
            continue
        if all(len(list(components(g, part))) == 1 for part in parts):
            return True
    return False


def blocks(g, vertices):
    for v in vertices:
        pieces = list(components(g, vertices - {v}))
        if len(pieces) > 1:
            for piece in pieces:
                yield from blocks(g, piece | {v})
            return
    edges = sum(len(g[v] & vertices) for v in vertices) // 2
    yield (len(vertices), edges)


def count_facets(g):
    n = len(g)
    # Grow labels along a fixed tree. At each step an earlier neighbor
    # restricts the next label to at most three values. Test all other edges.
    order = [0]
    earlier = []
    while len(order) < n:
        v = max(set(range(n)) - set(order), key=lambda x: len(g[x] & set(order)))
        earlier.append([order.index(u) for u in g[v] if u in order])
        order.append(v)

    def grow(labels):
        if len(labels) < n:
            prev = earlier[len(labels) - 1]
            lower = max(labels[i] for i in prev) - 1
            upper = min(labels[i] for i in prev) + 1
            return sum(grow(labels + [x]) for x in range(lower, upper + 1))
        tight = [set() for _ in range(n)]
        for j, row in enumerate(earlier, 1):
            for i in row:
                if abs(labels[i] - labels[j]) == 1:
                    tight[i].add(j)
                    tight[j].add(i)
        return int(len(next(components(tight, range(n)))) == n)

    return grow([0])


def check_paths():
    # Unnormalized counts. All tests are integer comparisons, including
    # squared comparisons against expressions containing sqrt(6).
    for r in range(2, 201):
        a = [comb(r, i) for i in range(r + 1)]
        b = [r * comb(r - 1, i) for i in range(r)]
        vals = a + b
        denom = 6 ** (r - 1)
        require(max(vals)**2 <= denom, ("sup", r))
        require(sum(v*v for v in vals)**2 < 6 * denom**2, ("squares", r))
        require(sum(v**3 for v in vals)**2 < 4 * denom**3, ("cubes", r))
        top = sum(v*v for v in sorted(vals)[-3:])
        require(top <= 2 * denom and (top == 2 * denom) == (r == 2), ("triple", r))
    print("Path estimates pass for lengths 2 through 200.")


def main():
    atlas_count = {2: 1, 3: 2, 4: 6, 5: 21, 6: 112, 7: 853}
    graphs = [[set()]]
    print("n  connected  K4-minor-free  maximum  maximizers")
    for n, total in atlas_count.items():
        graphs = extend(graphs, n)
        require(len(graphs) == total, ("connected graph census", n, len(graphs)))
        candidates = partitions(n)
        bound = 6**(n//2) if n % 2 else 2 * 6**(n//2 - 1)
        values = []
        for g in graphs:
            if has_k4_minor(g, candidates):
                continue
            value = count_facets(g)
            values.append(value)
            pieces = list(blocks(g, set(range(n))))
            others = [b for b in pieces if b != (3, 3)]
            extremal = not others if n % 2 else others in ([(2, 1)], [(4, 5)])
            require(value <= bound and (value == bound) == extremal,
                    ("global bound or equality", g, value, pieces))
            if len(pieces) == 1 and (n % 2 == 0 or pieces[0][1] != n):
                # Compare to 2 * 6^((n-2)/2) by squaring.
                target = 4 * 6**(n - 2)
                require(value**2 <= target and (value**2 == target) ==
                        (pieces[0] in {(2, 1), (4, 5)}), ("block", g, value))
        require(max(values) == bound, ("attainment", n))
        print(f"{n}  {len(graphs):9d}  {len(values):13d}  {max(values):7d}  {values.count(bound):10d}")
    check_paths()


if __name__ == "__main__":
    main()
