"""Finite diagnostics for the prefix-pair bound. Python 3.10+, no dependencies."""
from collections import Counter, defaultdict, deque
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, factorial, isqrt
from random import Random

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

SCALE = 10**12


def lo(n):
    """Lower bound times SCALE for sqrt(n). Add one for a strict upper bound."""
    return isqrt(n * SCALE**2)


def tournaments():
    seen = transitive = 0
    for m in range(2, 7):
        pairs = list(combinations(range(m), 2))
        r = m-1
        upper = sum((r-k)*(lo(k)+1) for k in range(m))
        winners = 0
        for mask in range(1 << len(pairs)):
            out = [0]*m
            for k, (a, b) in enumerate(pairs):
                out[b if mask >> k & 1 else a] += 1
            seen += 1
            if sorted(out) == list(range(m)):
                winners += 1
            else:
                # Disjoint rational enclosures separate every nonminimum.
                assert sum((r-k)*lo(k) for k in out) > upper
        assert winners == factorial(m)
        transitive += winners
    print("Complete tournaments, orders 2 to 6", seen, "transitive minima", transitive)


def missing_edges():
    rng = Random(614)
    tests = positive = 0
    for m in (30, 80, 150, 300):
        pairs = list(combinations(range(m), 2))
        for _ in range(24):
            f = rng.randrange(m*m//160)
            missing = set(rng.sample(pairs, f))
            inc, out, full = [0]*m, [0]*m, [0]*m
            for a, b in pairs:
                absent = (a, b) in missing
                if rng.randrange(4) == 0:
                    a, b = b, a
                full[a] += 1
                if not absent:
                    out[a] += 1
                    inc[b] += 1
            U = sum(i*lo(o) for i, o in zip(inc, out))
            if f:
                upper = sum((m-1-k)*(lo(k)+1) for k in full)
                assert SCALE*(upper-U) <= 2*m*lo(m)*lo(f)
            lower = m*SCALE - 8*(SCALE+lo(f))
            if lower > 0:
                # Use upper bounds on the right of 15 U >= 4m sqrt(m)(m-8-8 sqrt(f)).
                assert 15*U*SCALE >= 4*m*(lo(m)+1)*lower
                positive += 1
            tests += 1
    print("Partial tournaments through order 300", tests, "positive lower bounds", positive)


def arithmetic():
    # rho^3 = (15/4)^2. Check constants using only rationals and cubes.
    gamma = Q(4, 15)
    assert gamma == Q(2, 3)-Q(2, 5) and 8*gamma >= 2
    rho3 = 1/gamma**2
    factor3 = 4**3/rho3
    assert Q(165719, 100000)**3 < factor3 < Q(165720, 100000)**3
    assert Q(3, 2) / Q(3, 8) == 4 and 5**3*Q(3, 8)**3*rho3 > Q(3, 2)**3
    for j in range(501):
        s = Q(j, 100)
        assert 1+2*s**3-3*s**2 == (s-1)**2*(2*s+1) >= 0
    # Powers in the walk, mean degree and edge estimates.
    exceptional = 1 - 2*Q(2, 3)
    assert exceptional+4 == 4-Q(1, 3) == Q(11, 3)
    assert exceptional+4-Q(1, 3) == Q(10, 3)
    assert 1+(Q(11, 3)-4)/5 == Q(14, 15)
    assert 1+(Q(10, 3)-4)/5 == Q(13, 15) > Q(4, 5)
    print("Tangent inputs 501, saving factor cubed", factor3, "exponents 14/15 and 13/15")


class Graph:
    def __init__(self):
        self.adj = []

    def vertex(self):
        self.adj.append(set())
        return len(self.adj)-1

    def chain(self, a, b, length):
        p = (a, *(self.vertex() for _ in range(length-1)), b)
        for u, v in zip(p, p[1:]):
            assert u != v and v not in self.adj[u]
            self.adj[u].add(v)
            self.adj[v].add(u)
        return p

    def paths(self, p):
        if len(p) == 6:
            yield p
        else:
            for w in self.adj[p[-1]]:
                if w not in p:
                    yield from self.paths(p+(w,))

    def girth_bipartite(self):
        # A shortest cycle is detected by an edge outside a BFS tree.
        girth = len(self.adj)+1
        for start in range(len(self.adj)):
            dist = {start: 0}
            parent = {start: None}
            queue = deque([start])
            while queue:
                u = queue.popleft()
                for v in self.adj[u]:
                    if v not in dist:
                        dist[v] = dist[u]+1
                        parent[v] = u
                        queue.append(v)
                    elif v != parent[u]:
                        assert (dist[u]-dist[v]) % 2
                        girth = min(girth, dist[u]+dist[v]+1)
            assert len(dist) == len(self.adj)
        return girth

    def audit(self, T):
        """Recover all 10-cycles and the two lists of branches from adjacency."""
        assert self.girth_bipartite() == 10
        cycles, heavy = [], {}
        for u in range(len(self.adj)):
            groups = defaultdict(list)
            for p in self.paths((u,)):
                if p[-1] > u:
                    groups[p[-1]].append(p)
            for v, paths in groups.items():
                if len(paths) >= 3:
                    heavy[u, v] = paths
                    heavy[v, u] = [p[::-1] for p in paths]
                for a, b in combinations(paths, 2):
                    c = a+b[-2:0:-1]
                    assert len(set(c)) == 10
                    if min(c) == u:
                        cycles.append(c)
        # An arc's complement must use one common edge at one end.
        arcs = defaultdict(lambda: (set(), set()))
        for c in cycles:
            p = c+c
            for j in range(10):
                w = p[j:j+5]
                a, b = p[j-1], p[j+5]
                if w[0] > w[-1]:
                    w, a, b = w[::-1], b, a
                arcs[w][0].add(a)
                arcs[w][1].add(b)
        if any(len(a)>1 and len(b)>1 for a, b in arcs.values()):
            return None
        degrees = Counter()
        for U in (T, T[::-1]):
            for branches in heavy.values():
                for p in branches:
                    if p[:4] == U:
                        i = sum((a[2], p[3]) in heavy for a in branches if a != p)
                        o = sum((p[2], a[3]) in heavy for a in branches if a != p)
                        degrees[U, i, o] += 1
        return len(cycles), degrees


def example(q):
    # Homogeneous normalized triples over the prime field.
    vectors = [(1, i, j) for i, j in product(range(q), repeat=2)]
    vectors.extend((0, 1, i) for i in range(q))
    vectors.append((0, 0, 1))
    r, k, ell = q*q+q+1, q+1, q-2
    assert len(vectors) == r
    g = Graph()
    x, c = g.vertex(), g.vertex()
    T = g.chain(x, c, 3)
    y = {a: g.vertex() for a in vectors}
    v = {a: g.vertex() for a in vectors}
    for a in vectors:
        g.chain(c, y[a], 2)
        g.chain(x, v[a], 2)
        incident = [b for b in vectors if sum(i*j for i, j in zip(a, b)) % q == 0]
        assert len(incident) == k
        for b in incident:
            g.chain(y[a], v[b], 3)
        for _ in range(ell):
            Qpath = g.chain(x, y[a], 5)
            g.chain(T[2], Qpath[3], 5)
    assert len(g.adj[x]) == q**3
    cycles, degrees = g.audit(T)
    expected = r*(k*k+ell*(k+1)+comb(ell, 2)+2*ell)
    assert cycles == expected
    starts = Counter()
    for (U, i, o), count in degrees.items():
        starts[U] += count
    assert starts == {T: r, T[::-1]: r}
    assert degrees[T, k, ell] == r
    # Complete by adding the Benson component via its exact parameters.
    h = q**3
    B = 2*sum(h**i for i in range(6))
    n = len(g.adj)+B
    W = sum(map(len, g.adj))+B*(h+1)
    assert 2*W**5 >= n**6 and W >= n*h
    assert n*max(map(len, g.adj)) < 4*W and n*(h+1) < 4*W
    print("Plane", q, "vertices", len(g.adj), "ten-cycles", cycles,
          "prefix size", r, "squared moment ratio", Q(k*k*ell, h))


def negative_control():
    g = Graph()
    x, y = g.vertex(), g.vertex()
    for k in (4, 6, 6):
        g.chain(x, y, k)
    assert len(g.adj) == 15 and min(map(len, g.adj)) >= 2
    assert g.audit(()) is None
    print("Negative control rejected a theta graph on 15 vertices")


if __name__ == "__main__":
    tournaments()
    missing_edges()
    arithmetic()
    for prime in (3, 5, 7):
        example(prime)
    negative_control()
