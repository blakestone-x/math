"""Exact finite tests for the twelve-cycle and endpoint manuscript.

Python >= 3.10, standard library. No random instance or existence theorem
is computed. Every graph scan starts from undirected adjacency only.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb


def edge(a, b):
    return min(a, b), max(a, b)


def arc(p):
    return min(p, p[::-1])


def add(adj, path):
    for u, v in zip(path, path[1:]):
        assert u != v and v not in adj[u]
        adj[u].add(v)
        adj[v].add(u)


def attach(adj, u, v, length):
    p = (u, *range(len(adj), len(adj) + length - 1), v)
    add(adj, p)
    return p


def ring(subset, m):
    """A central 12-cycle with length-six attachments and two heavy positions."""
    g = defaultdict(set)
    add(g, (*range(12), 0))
    for i in subset:
        a = tuple((i + j) % 12 for j in range(5))
        c = a + attach(g, a[-1], a[0], 6)[1:-1]
        for j in (1, 3):
            for _ in range(m-2):
                attach(g, c[j], c[j+5], 5)
    return g


def cycles(g):
    """Simple unoriented cycles of length at most 12, least vertex first."""
    def visit(p):
        if len(p) >= 3 and p[0] in g[p[-1]] and p[1] < p[-1]:
            yield p
        if len(p) < 12:
            for z in g[p[-1]]:
                if z > p[0] and z not in p:
                    yield from visit(p+(z,))
    for x in g:
        yield from visit((x,))


def all_paths(g, k):
    def visit(p):
        if len(p) == k+1:
            yield p
            return
        for z in g[p[-1]]:
            if z not in p:
                yield from visit(p+(z,))
    for x in g:
        yield from visit((x,))


def windows(c, k):
    doubled = c+c
    for i in range(len(c)):
        yield doubled[i:i+k+1]


def test(g, expected, clean_model):
    cs = list(cycles(g))
    assert min(map(len, cs)) >= (10 if clean_model else 7)
    if clean_model:
        # The equivalence with admissibility uses bipartiteness.
        side = {0: 0}
        todo = [0]
        while todo:
            u = todo.pop()
            for v in g[u]:
                if v not in side:
                    todo.append(v)
                    side[v] = 1-side[u]
                assert side[u] != side[v]
        assert len(side) == len(g)
    dirty = {arc(a) for c in cs if len(c) == 8 for a in windows(c, 4)}
    p5 = Counter()
    clean = Counter()
    for p in all_paths(g, 5):
        p5[p[0], p[-1]] += 1
        if arc(p[:-1]) not in dirty and arc(p[1:]) not in dirty:
            clean[p[0], p[-1]] += 1
    complements = defaultdict(list)
    ten = Counter()
    tags = defaultdict(set)
    unclean = set()
    for c in cs:
        if len(c) != 10:
            continue
        if any(arc(a) in dirty for a in windows(c, 4)):
            unclean.update(arc(a) for a in windows(c, 4))
            continue
        h = {i for i in range(5) if clean[c[i], c[i+5]] >= 3}
        for i, a in enumerate(windows(c, 4)):
            ends = (c[i-1], c[(i+5) % 10])
            complements[arc(a)].append(ends if a == arc(a) else ends[::-1])
            if len(h) == 2 and h.isdisjoint({i % 5, (i-1) % 5}):
                tags[arc(a)].add(c)
        ten[len(h)] += 1
    if clean_model:
        assert all(min(len(set(col)) for col in zip(*x)) == 1
                   for x in complements.values())
    good = set(tags) - unclean
    assert all(len(tags[a]) == 1 for a in good)
    t = Counter()
    successes = 0
    for c in cs:
        if len(c) != 12:
            continue
        arcs = list(windows(c, 4))
        for a in arcs:
            t[a] += 1
            t[a[::-1]] += 1
        if all(arc(a) in good for a in arcs):
            assert len(set.union(*(tags[arc(a)] for a in arcs))) == 12
            assert all(p5[p[0], p[-1]] == 1 for p in windows(c, 5))
            successes += 1
    if expected is not None:
        assert (ten[2], successes) == expected
    # Independent count by pairs of length-six paths.
    pairs = defaultdict(list)
    for p in all_paths(g, 6):
        pairs[p[0], p[-1]].append(p)
    simple = 0
    for paths in pairs.values():
        for p, q in combinations(paths, 2):
            meet = not set(p[1:-1]).isdisjoint(q[1:-1])
            assert meet == (p[1] == q[1] or p[-2] == q[-2])
            simple += 2 * (not meet)
    assert simple == sum(t.values())
    # Section 03 upper bound via all three-step walks, including reversals.
    steps = {}
    for u in g:
        dist = Counter([u])
        for _ in range(3):
            dist = Counter({z: sum(dist[v] for v in g[z]) for z in g})
        steps[u] = +dist
    error = baseline = p4 = 0
    for a in all_paths(g, 4):
        p4 += 1
        x, y = a[0], a[-1]
        base = sum(steps[y].values())
        cost = sum(n*(p5[z, x] - bool(clean[z, x]))
                   for z, n in steps[y].items())
        assert t[a] <= base + cost
        baseline += base
        error += cost
    return len(g), sum(map(len, g.values()))//2, p4, ten[1], ten[2], simple//24, successes, error


def graphs():
    print("vertices edges ordered4 type1 type2 twelve all_good excess_cost")
    for m in (3, 4):
        for a in ((), (0,), tuple(range(0, 12, 2)), tuple(range(11)), tuple(range(12))):
            counts = test(ring(a, m), (len(a), int(len(a) == 12)), True)
            print(*counts)
            if len(a) == 12:
                assert counts[5] == 1 and counts[6] == 1
    # Include a vertex-disjoint 8-cycle linked by a bridge for dirty data.
    g = ring((0,), 3)
    v = len(g)
    add(g, (0, *range(v, v+8), v))
    print("dirty", *test(g, None, False))
    # Hostile control: two 6-edge complements disagree at both ends.
    g = ring((), 3)
    attach(g, 0, 4, 6)
    attach(g, 0, 4, 6)
    cs = [c for c in cycles(g) if len(c) == 10]
    assert len(cs) == 2 and len(set.union(*map(set, cs))) == 15
    assert len(set.intersection(*map(set, cs))) == 5
    print("control: two 6-edge complements create a forbidden 15-set")


def exposure():
    # Exact expected value under a random vertex order, via predecessor subsets.
    tests = 0
    for mult in product(range(7), repeat=4):
        p = tuple(j for j, count in enumerate(mult, 1) for _ in range(count))
        s, n = sum(p), len(p)
        if s > 22 or n > 11:
            continue
        dp = Counter({(0, 0): 1})
        for j in p:
            dp.update({(k+1, z+j): c for (k, z), c in dp.items()})
        value = sum(Q(c*max(4-z, 0), (n+1)*comb(n, k))
                    for (k, z), c in dp.items())
        q, a = divmod(s, 4)
        cap = Q(4, q+1) - Q(a, (q+1)*(q+2))
        assert value <= cap <= Q(7, 6) + Q(17, 60)*max(0, 10-s)
        tests += 1
    gamma = Q(7, 6)*Q(64, 127)+Q(17, 60)
    assert Q(1, 2) < gamma < Q(7, 8)
    assert (1-Q(3, 17))**2 > Q(2, 3)
    assert Q(17, 4096) < Q(1, 128)
    print("exposure multiplicity profiles", tests, "gamma", gamma)
    # Repeated copies: test prefix defect accounting by all small profiles.
    tested = 0
    for h in product(range(10), repeat=4):
        if any(sum(h[:i]) > 4*(i-1) for i in range(1, 5)):
            continue
        for q in product(range(1, 5), repeat=4):
            if tuple(sorted(q, reverse=True)) != q:
                continue
            assert sum(x*y for x, y in zip(h, q)) <= 4*sum(q[1:])
            tested += 1
    print("prefix defect profiles", tested)
    # Two faces can give a new 12-word precisely at a four-edge overlap.
    possible = [(a, b, s) for a, b, s in product(range(10, 21), range(10, 21), range(5))
                if a+b-2*s <= 12]
    assert possible == [(10, 10, 4)]
    # Signed reversal preserves the start side only for even length.
    for sign in (-1, 1):
        path = tuple(sign*(-1)**j*(j+1) for j in range(4))
        reverse = tuple(-x for x in path[::-1])
        assert reverse[0]*path[0] > 0
    for j in range(101):
        eps = Q(j, 100)
        c2 = Q(1, 4)-eps/48
        assert 12*(1-4*c2) == eps
        assert (4 + Q(2, 3)*(1+5*c2))/10 == Q(11, 20)-eps/144
    print("two-face length profiles", possible, "conditional coefficients", 101)


if __name__ == "__main__":
    assert __debug__, "Enable Python assertions"
    graphs()
    exposure()
