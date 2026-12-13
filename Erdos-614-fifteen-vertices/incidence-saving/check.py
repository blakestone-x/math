"""Finite diagnostics for the incidence saving. Run python3 -B check.py."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def tournament_tests():
    total = 0
    for m in range(3, 6):
        pairs = list(combinations(range(m), 2))
        for directions in product(range(3), repeat=len(pairs)):
            incoming, outgoing = [0]*m, [0]*m
            for (i, j), direction in zip(pairs, directions):
                if direction:
                    u, v = (i, j) if direction == 1 else (j, i)
                    outgoing[u] += 1
                    incoming[v] += 1
            z = sum(map(min, incoming, outgoing))
            f = directions.count(0)
            assert 2*comb(m, 2) <= 4*z+m+4*f
            total += 1
    print("Partial tournaments on 3 to 5 vertices", total)


def square_free(rows):
    return all((x & y).bit_count() < 2 for x, y in combinations(rows, 2))


def matrix_tests():
    total, clean = 0, 0
    for a, b in product(range(5), repeat=2):
        for rows in product(range(1 << b), repeat=a):
            total += 1
            if not square_free(rows):
                continue
            clean += 1
            e = sum(x.bit_count() for x in rows)
            assert e*e <= b*(a*a+e) and e*e <= a*(b*b+e)
            # Square the nonnegative part to avoid floating point arithmetic.
            s = Q(a+b, 2)
            assert max(0, e-s)**2 <= s**3
    print("Binary matrices up to 4 by 4", total, "quadrilateral-free", clean)


class Graph:
    def __init__(self):
        self.adj = []

    def vertex(self):
        self.adj.append(set())
        return len(self.adj)-1

    def chain(self, x, y, k):
        p = (x, *(self.vertex() for _ in range(k-1)), y)
        for i, j in zip(p, p[1:]):
            assert i != j and j not in self.adj[i]
            self.adj[i].add(j)
            self.adj[j].add(i)
        return p

    def paths(self, k):
        def visit(p):
            if len(p) == k+1:
                yield p
                return
            for v in self.adj[p[-1]]:
                if v not in p:
                    yield from visit(p+(v,))
        for v in range(len(self.adj)):
            yield from visit((v,))


def prefix_example(rows):
    """Represent a 3 by 3 matrix by subdivisions on two sides of T."""
    g = Graph()
    x, c = g.vertex(), g.vertex()
    t = g.chain(x, c, 3)
    left = [g.vertex() for _ in range(3)]
    right = [g.vertex() for _ in range(3)]
    for i, y in enumerate(left):
        g.chain(c, y, 2)
        for _ in range(max(0, 2-rows[i].bit_count())):
            g.chain(x, y, 5)
    for j, v in enumerate(right):
        g.chain(x, v, 2)
        for _ in range(max(0, 2-sum((r >> j) & 1 for r in rows))):
            g.chain(c, v, 5)
        for i, y in enumerate(left):
            if rows[i] >> j & 1:
                g.chain(y, v, 3)
    return g, t, {(y, v) for i, y in enumerate(left)
                  for j, v in enumerate(right) if rows[i] >> j & 1}


def branch_example(m, orientation):
    g = Graph()
    x, y = g.vertex(), g.vertex()
    branches = [g.chain(x, y, 5) for _ in range(m)]
    for i, j in orientation:
        g.chain(branches[i][2], branches[j][3], 5)
    return g


def arcs(c, k):
    return [(c+c)[j:j+k+1] for j in range(len(c))]


def pair(p):
    return (p[0], p[-1])


def audit(g, test_prefix=None):
    """Test graphs have girth >= 8. Compute cycles by complementary paths."""
    assert all(p[-1] not in g.adj[p[0]] for k in range(2, 7) for p in g.paths(k))
    fours = list(g.paths(4))
    counts = Counter(map(pair, fours))
    dirty = {p for p in fours if counts[pair(p)] > 1}
    branches = defaultdict(list)
    for p in g.paths(5):
        if p[:-1] not in dirty and p[1:] not in dirty:
            branches[pair(p)].append(p)
    sixes = defaultdict(list)
    for p in g.paths(6):
        sixes[pair(p)].append(p)
    cycles = set()
    for p in fours:
        if p[0] > p[-1]:
            continue
        complements = [q for q in sixes[pair(p)]
                       if set(q[1:-1]).isdisjoint(p)]
        for q, r in combinations(complements, 2):
            if q[1] != r[1] and q[-2] != r[-2]:
                vertices = set(p+q+r)
                assert len(vertices) == 15
                assert all(len(g.adj[u] & vertices) >= 2 for u in vertices)
                return None
        for q in complements:
            c = p+q[-2:0:-1]
            cycles.add(min(arcs(c, 9)+arcs(c[::-1], 9)))
    heavy = {k for k, paths in branches.items() if len(paths) >= 3}
    S = sum(len(branches[k]) for k in heavy)
    loss2 = sum(len(paths)-1 for paths in branches.values())
    C, bad, usage = Counter(), 0, Counter()
    for c in cycles:
        if any(p in dirty for p in arcs(c, 4)):
            bad += 1
            continue
        mask = [(c[j], c[j+5]) in heavy for j in range(5)]
        assert not any(mask[j] and mask[j-1] for j in range(5))
        C[sum(mask)] += 1
        usage.update(arcs(c, 4)+arcs(c[::-1], 4))
    incoming, outgoing, first = Counter(), Counter(), Counter()
    inc = defaultdict(set)
    totals = Counter()
    for k in heavy:
        paths = branches[k]
        first.update(p[:4] for p in paths)
        for A, B in combinations(paths, 2):
            assert set(A[1:-1]).isdisjoint(B[1:-1])
            if any(p in dirty for p in arcs(A+B[-2:0:-1], 4)):
                continue
            for a, b in ((A, B), (B, A)):
                if (a[2], b[3]) not in heavy:
                    continue
                outgoing[a] += 1
                incoming[b] += 1
                totals[a[:4]] += 1
                assert usage[(b[1],)+a[:4]] == 1
                t = b[:4]
                other = t[::-1]+a[1:3]
                assert other in branches[pair(other)]
                edge = (b[-1], other[-1])
                assert edge not in inc[t]
                inc[t].add(edge)
    if test_prefix:
        t, target = test_prefix
        assert inc[t] == target
    assert all(totals[t] <= len(g.adj[t[0]]) for t in totals)
    for t, edges in inc.items():
        groups = defaultdict(set)
        for y, v in edges:
            groups[y].add(v)
        assert all(len(a & b) <= 1 for a, b in combinations(groups.values(), 2))
        s = Q(first[t]+first[t[::-1]], 2)
        assert max(0, len(edges)-s)**2 <= s**3
    Z = sum(min(incoming[p], outgoing[p]) for p in incoming)
    assert sum(incoming.values()) == sum(outgoing.values()) == 4*C[2]
    assert 4*C[2] <= 2*Z+Q(S, 2)+4*C[1]+20*bad
    loss = Q(loss2, 2)
    assert loss <= 5*C[0]+4*C[1]+3*C[2]+Q(S, 2)+5*bad
    assert Q(3*len(fours), 4)-loss >= 10*C[0]+5*C[1]+S-15*bad
    assert loss <= 5*C[0]+7*C[1]+Q(3*Z, 2)+Q(7*S, 8)+20*bad
    return C[0], C[1], C[2], bad, Z


def examples():
    good, rejected = 0, 0
    for rows in product(range(8), repeat=3):
        g, t, target = prefix_example(rows)
        result = audit(g, (t, target))
        assert (result is not None) == square_free(rows)
        if result is None:
            rejected += 1
        else:
            good += 1
    print("3 by 3 subdivision graphs accepted", good, "fifteen-set witnesses", rejected)
    hist = Counter()
    for directions in product((0, 1), repeat=6):
        orient = [(i, j) if d else (j, i)
                  for (i, j), d in zip(combinations(range(4), 2), directions)]
        result = audit(branch_example(4, orient))
        assert result is not None
        hist[result[-1]] += 1
    assert max(hist) > 0
    print("All 64 four-branch tournaments by Z", sorted(hist.items()))
    g = Graph()
    a, b = g.vertex(), g.vertex()
    for k in (4, 4, 6):
        g.chain(a, b, k)
    result = audit(g)
    assert result is not None and result[3] == 2
    print("Two contaminated ten-cycles, (C0,C1,C2,J,Z)", result)
    g = Graph()
    a, b = g.vertex(), g.vertex()
    g.chain(a, b, 4)
    g.chain(a, b, 6)
    assert audit(g) == (1, 0, 0, 0, 0)
    print("Single ten-cycle passed")


def arithmetic():
    for t in range(1, 101):
        A = Q(3, 2)*(t+2)+Q(7, 8)
        assert A == Q(3*t, 2)+Q(31, 8)
        assert Q(3, 2)*A/(A+1) == Q(3, 2)-1/(t+Q(13, 4))
    exc = 1-2*Q(2, 3)
    error = exc+4-Q(1, 3)
    saving = 4-Q(1, 3)
    assert error == Q(10, 3) and saving == Q(11, 3)
    assert 1+(saving-4)/5 == Q(14, 15)
    assert 1+(error-4)/5 == Q(13, 15) > Q(4, 5)
    print("Coefficient identity through cube root 100, powers of n", 1+(saving-4)/5,
          1+(error-4)/5)


if __name__ == "__main__":
    tournament_tests()
    matrix_tests()
    examples()
    arithmetic()
