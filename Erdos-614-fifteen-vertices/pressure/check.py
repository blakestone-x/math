"""Independent finite checks. Python 3.10+ standard library, assertions on."""
from collections import Counter, defaultdict, deque
from fractions import Fraction
from itertools import combinations, product
from math import comb
from random import Random


def spacing():
    hist = Counter()
    for word in product((-1, 0, 1), repeat=12):
        if all(not word[i] or not word[(i+j) % 12] or
               (word[i] == 1 and word[(i+j) % 12] == -1)
               for i in range(12) for j in (1, 2, 3)):
            hist[sum(x != 0 for x in word)] += 1
    assert max(hist) == 4
    print("cyclic signed words", 3**12, "valid by marks", sorted(hist.items()))
    assert Fraction(12, 1) / Fraction(100, 47) == Fraction(141, 25)
    print("directed mark coefficient", Fraction(141, 25))


def pair(u, v):
    return (u, v) if u < v else (v, u)


def edges(p):
    return frozenset(pair(u, v) for u, v in zip(p, p[1:]))


def orbit(c):
    return {c[i:]+c[:i] for i in range(len(c))}


def cycle(c):
    return min(orbit(c) | orbit(c[::-1]))


def windows(c, k):
    return [(c+c)[j:j+k+1] for j in range(len(c))]


def unoriented(p):
    return min(p, p[::-1])


def arrow_data(c, heavy):
    """Derive all directed edges by examining opposite pairs on the cycle."""
    ans = set()
    for a in windows(c, 5):
        if pair(a[0], a[5]) not in heavy:
            continue
        b, = [p for p in windows(c[::-1], 5) if p[0] == a[0]]
        if pair(a[2], b[3]) in heavy:
            ans.add((a, b))
        else:
            assert pair(b[2], a[3]) in heavy
            ans.add((b, a))
    return ans


def flip(a, b):
    x, u, v, w, z, y = b
    return ((a[2], a[1], x, u, v, w), (a[2], a[3], a[4], y, z, w))


def free(a, b):
    return (b[1],)+a[:4]


def positions():
    n = trials = forced = 0
    c = tuple(range(10))
    for i, j in combinations(range(5), 2):
        if j-i in (1, 4):
            continue
        h = {(i, i+5), (j, j+5)}
        arcs = arrow_data(c, h)
        assert len(arcs) == 4
        marks = set()
        for a in windows(c, 5):
            if pair(a[0], a[5]) in h:
                marks.update((unoriented(a[:5]), unoriented(a[1:])))
        expected = {a for d in (c, c[::-1]) for a in windows(d, 4)
                    if unoriented(a) not in marks}
        assert {free(*ab) for ab in arcs} == expected
        assert len(marks) == 8 and len(expected) == 4
        for a, b in arcs:
            new = flip(a, b)
            assert new in arcs and flip(*new) == (a, b)
            assert (b[::-1], a[::-1]) in arcs
            assert edges(new[0]) == edges(a[:3]) | edges(b[:4])
            n += 1
            for mask in range(1 << 10):
                L = {pair(i, (i+1) % 10) for i in range(10) if mask >> i & 1}
                trials += 1
                if edges(a[:4]) <= L and edges(b[:4]) <= L:
                    assert edges(new[0]) <= L
                    forced += 1
    print("arrows", n, "arrow/mask trials", trials, "two full prefixes", forced)


class Graph:
    def __init__(self):
        self.adj = defaultdict(set)

    def add(self, u, v):
        assert u != v and v not in self.adj[u]
        self.adj[u].add(v)
        self.adj[v].add(u)

    def attach(self, u, v, length):
        start = len(self.adj)
        p = (u, *range(start, start+length-1), v)
        for a, b in zip(p, p[1:]):
            self.add(a, b)
        return p

    def paths(self, u, k):
        def visit(p):
            if len(p) == k+1:
                yield p
            else:
                for z in self.adj[p[-1]]:
                    if z not in p:
                        yield from visit(p+(z,))
        yield from visit((u,))

    def count(self):
        return sum(map(len, self.adj.values())) // 2

    def cycles(self, k):
        # Pair simple paths of half length with equal endpoints.
        found = set()
        for u in self.adj:
            buckets = defaultdict(list)
            for p in self.paths(u, k//2):
                v = p[-1]
                if v > u and min(p) == u:
                    for q in buckets[v]:
                        if set(p[1:-1]).isdisjoint(q[1:-1]):
                            found.add(cycle(p+q[-2:0:-1]))
                    buckets[v].append(p)
        return found

    def girth_check(self):
        side = {0: 0}
        queue = deque([0])
        while queue:
            u = queue.popleft()
            for v in self.adj[u]:
                if v not in side:
                    side[v] = 1-side[u]
                    queue.append(v)
                assert side[v] != side[u]
        assert len(side) == len(self.adj)
        # Breadth-first search at each vertex. No vertex through depth 4
        # can be reached a second way without a cycle of length at most 8.
        for u in self.adj:
            seen = {u}
            layer = [(u, None)]
            for _ in range(4):
                nxt = [(z, x) for x, prev in layer for z in self.adj[x] if z != prev]
                assert all(z not in seen for z, _ in nxt)
                seen.update(z for z, _ in nxt)
                assert len({z for z, _ in nxt}) == len(nxt)
                layer = nxt


def core(r):
    g = Graph()
    g.adj[0]
    g.adj[1]
    for _ in range(r):
        g.attach(0, 1, 6)
    return g


def grow(g, a, m, depth):
    """Open tree of charts attached to a free core arc, with a boundary."""
    c = a+g.attach(a[-1], a[0], 6)[1:-1]
    pending = [(c, i) for i in (1, 3)]
    for _ in range(depth):
        following = []
        for ring, i in pending:
            p = (ring+ring)[i:i+6]
            q = ((ring+ring)[i+5:i+11])[::-1]
            paths = [p, q]
            for _ in range(m-2):
                paths.append(g.attach(p[0], p[-1], 5))
            for first, second in list(combinations(paths, 2))[1:]:
                child = first+second[-2:0:-1]
                following.append((child, 2))
        pending = following
    return cycle(c)


def patch(r, m, depth):
    g = core(r)
    original = g.cycles(12)
    assert len(original) == comb(r, 2)
    paths = {unoriented(p) for x in g.adj for p in g.paths(x, 4)}
    expected = {a: grow(g, a, m, depth) for a in sorted(paths)}
    g.girth_check()
    assert g.cycles(12) == original
    tens = g.cycles(10)
    # Every branch belonging to a heavy pair is on a ten-cycle. Rebuild
    # the charts from cycle windows, using both orientations.
    branches = defaultdict(set)
    for c in tens:
        for d in (c, c[::-1]):
            for a in windows(d, 5):
                branches[a[0], a[5]].add(a)
    charts = {k: v for k, v in branches.items() if len(v) > 2}
    assert set(map(len, charts.values())) == {m}
    counter = Counter()
    arrows = set()
    complements = defaultdict(set)
    successes = dict()
    for c in tens:
        h = {pair(a[0], a[5]) for a in windows(c, 5) if (a[0], a[5]) in charts}
        counter[len(h)] += 1
        assert len(h) in (1, 2)
        if len(h) == 2:
            for a, b in arrow_data(c, h):
                assert (a, b) not in arrows
                arrows.add((a, b))
                address = unoriented(free(a, b))
                assert successes.setdefault(address, c) == c
        for i, a in enumerate(windows(c, 4)):
            ends = (c[i-1], c[(i+5) % 10])
            complements[unoriented(a)].add(ends if a == unoriented(a) else ends[::-1])
    assert all(min(len(set(col)) for col in zip(*row)) == 1
               for row in complements.values())
    assert len(arrows) == 4*counter[2]
    assert {a: successes[a] for a in paths} == expected
    for c in original:
        assert len({successes[unoriented(a)] for a in windows(c, 4)}) == 12
        assert all(len(branches[a[0], a[5]]) == 0 for a in windows(c, 5))
    F = sum(comb(len(v), 2) for v in charts.values())-len(arrows)
    S = sum(map(len, charts.values()))
    P4 = sum(1 for u in g.adj for _ in g.paths(u, 4))
    Q = P4-len(arrows)
    assert 2*F+2*S <= Q and F == 2*counter[1]
    assert all(flip(a, b) in arrows for a, b in arrows)
    print(r, m, depth, len(paths), len(g.adj), g.count(), P4, counter[1],
          counter[2], len(original))
    return g, charts, arrows, tens, F, S, Q


def samples(data):
    g, charts, arrows, tens, F, S, Q = data
    rand = Random(614)
    catalog = [(edges(a[:4]), edges(a), edges(b[:4]), edges(b)) for a, b in arrows]
    rows = [[(edges(a[:4]), edges(a)) for a in v] for v in charts.values()]
    all_edges = sorted({pair(u, v) for u in g.adj for v in g.adj[u]})
    ten_masks = [edges(c+(c[0],)) for c in tens]
    no_ten = forced = 0
    for i in range(404):
        H = {e for e in all_edges if rand.randrange(100) < i % 101}
        head = tail = G = W = both = 0
        for p, a, q, b in catalog:
            tail += a <= H
            head += b <= H
            G += p <= H
            W += a <= H and b <= H
            both += p <= H and q <= H
        assert head == tail and both <= tail
        forced += both
        kl = [(len(v), sum(p <= H for p, _ in v), sum(a <= H for _, a in v)) for v in rows]
        assert sum(comb(k, 2) for _, k, _ in kl)-F <= both
        assert 2*tail <= sum(l*(m-1) for m, _, l in kl)
        assert 2*G <= sum(2*m*k-k*k for m, k, _ in kl)
        assert W >= sum(comb(l, 2) for _, _, l in kl)-F
        Z = sum(c <= H for c in ten_masks)
        assert sum(l*(l-1) for _, _, l in kl) <= 20*Z
        if Z == 0:
            no_ten += 1
            assert all(l <= 1 for _, _, l in kl)
            assert sum(k*k for _, k, _ in kl) <= 2*F+2*S <= Q
    print("subgraph trials 404, ten-cycle-free", no_ten, "surviving prefix pairs", forced)


def negative():
    g = Graph()
    for u in range(10):
        g.add(u, (u+1) % 10)
    for u in (0, 1):
        g.attach(u, u+5, 5)
    g.girth_check()
    # A fresh attachment at an adjacent position can introduce a twelve-cycle.
    assert len(g.cycles(12)) == 1
    first, second = g.attach(2, 6, 6), g.attach(2, 6, 6)
    assert set(first) & set(second) == {2, 6}
    assert len(set(first) | set(second) | set(range(2, 7))) == 15
    print("negative controls: adjacent positions create C12, repeated detours create a forbidden set")


if __name__ == "__main__":
    assert __debug__, "Run without optimization"
    spacing()
    positions()
    print("Open patches only. No finite closed template computed.")
    print("paths m depth core_arcs vertices edges ordered4 type1 type2 all_good_C12")
    samples(patch(3, 3, 2))
    patch(4, 4, 1)
    patch(5, 3, 1)
    negative()
