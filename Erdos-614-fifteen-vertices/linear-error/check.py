"""Exact local tests for the fifteen-vertex linear upper estimate.

Run python3 -B check.py. These checks do not establish the analytic result.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def edges(path):
    return {tuple(sorted(e)) for e in zip(path, path[1:])}


def adjacency(E):
    g = defaultdict(set)
    for a, b in E:
        assert a != b
        g[a].add(b)
        g[b].add(a)
    return g


def girth(E):
    g = adjacency(E)
    best = len(g) + 1
    for a, b in E:
        queue = deque([(a, 0)])
        seen = {a}
        while queue:
            u, dist = queue.popleft()
            if dist + 2 >= best:
                continue
            for v in g[u] - seen:
                if v == b:
                    if u != a:
                        best = dist + 2
                    continue
                seen.add(v)
                queue.append((v, dist + 1))
    return best


def has_window(E):
    g = adjacency(E)
    return any(all(len(g[v].intersection(s)) >= 2 for v in s)
               for s in combinations(g, 15))


def linked_cycles():
    for j in (3, 4, 5, 6):
        t = 16 - 2*j
        left = [0, *range(t+1, t+j), 0]
        right = [t, *range(t+j, 15), t]
        assert len(left) == len(right) == j + 1
        assert has_window(edges(left) | edges(right) | edges(range(t+1)))
    assert has_window(edges([*range(8), 0]) | edges([0, *range(8, 15), 0]))
    # At each vertex one incident edge is marked outwards.
    maxima = Counter()
    for direction in product((-1, 1), repeat=8):
        counts = [sum(direction[(i + step*j) % 8] == step for j in range(5))
                  for i in range(8) for step in (-1, 1)]
        assert sum(counts) == 40 and max(counts) >= 3
        maxima[max(counts)] += 1
    print("Linked cycle lengths 3 through 6 and two eights meeting once passed")
    print("Maximum pointed steps per five-edge segment", sorted(maxima.items()))


def overlap_types():
    # Distinct simple k-edge paths from label 0 to k. Up to relabeling,
    # common interior labels are a partial injection between their slots.
    for k in (4, 5, 6):
        slots = tuple(range(1, k))
        p = tuple(range(k+1))
        total = 0
        accepted = Counter()
        for j in range(k):
            for reuse in combinations(slots, j):
                for labels in permutations(slots, j):
                    old = dict(zip(reuse, labels))
                    fresh = iter(range(k+1, 2*k))
                    q = (0, *(old[i] if i in old else next(fresh) for i in slots), k)
                    if p == q:
                        continue
                    total += 1
                    union = edges(p) | edges(q)
                    if girth(union) < 7:
                        continue
                    common = set(p[1:-1]) & set(q[1:-1])
                    first, last = p[1] == q[1], p[-2] == q[-2]
                    assert not common or first or last
                    if k == 4:
                        assert not common
                    if k == 5:
                        assert not (first and last)
                        if common:
                            assert girth(union) == 8
                    if k == 6 and first and last:
                        assert girth(union) == 8
                    accepted[len(common)] += 1
        print(f"Length {k}: {total} overlaps tested, girth >= 7 by shared interiors",
              sorted(accepted.items()))


def paths(g, k):
    """Generate unoriented length-k paths in both directions, then select one."""
    def extend(p):
        if len(p) == k+1:
            if p[0] < p[-1]:
                yield p
            return
        for v in g[p[-1]]:
            if v not in p:
                yield from extend((*p, v))
    for v in g:
        yield from extend((v,))


def canonical(p):
    return min(p, tuple(reversed(p)))


def arc(c, i, k):
    return canonical(tuple(c[(i+j) % 10] for j in range(k+1)))


def account(E):
    """Count paths and cycles separately in graphs of girth at least ten."""
    assert girth(E) >= 10
    g = adjacency(E)
    pairs = Counter((p[0], p[-1]) for p in paths(g, 5))
    fours = set(paths(g, 4))
    cycles = [p for p in paths(g, 9)
              if p[-1] in g[p[0]] and p[0] == min(p) and p[1] < p[-1]]
    usage = Counter(arc(c, i, 4) for c in cycles for i in range(10))
    assert set(usage) <= fours
    loss, paid, hist = Q(), Q(), Counter()
    for c in cycles:
        mult = [pairs[tuple(sorted((c[i], c[i+5])))] for i in range(5)]
        assert min(mult) >= 2
        heavy = [m > 2 for m in mult]
        assert all(not (heavy[i] and heavy[i-1]) for i in range(5))
        h = sum(heavy)
        hist[h] += 1
        ell = sum(Q(2, m) for m in mult)
        b = 10 - 4*h + sum(Q(4, m-1) for m in mult if m > 2)
        actual = sum(Q(1, usage[arc(c, i, 4)]) for i in range(10))
        assert ell <= Q(3, 2)*b <= Q(3, 2)*actual
        loss += ell
        paid += actual
    assert loss == sum(m-1 for m in pairs.values())
    assert paid == len(usage)
    assert 2*loss <= 3*len(fours)
    return hist


def augmented_ring(extra):
    E = edges([*range(10), 0])
    for j, i in enumerate(extra):
        E |= edges([i, *range(10+4*j, 14+4*j), i+5])
    return E


def cycle_tests():
    counts = Counter()
    for i, j in combinations(range(5), 2):
        E = augmented_ring([i, j])
        adjacent = (j-i) in (1, 4)
        # Exact test over all 816 fifteen-sets on 18 vertices.
        assert has_window(E) == adjacent
        if not adjacent:
            counts.update(account(E))
    for a, b in product(range(7), repeat=2):
        counts.update(account(augmented_ring([0]*a + [2]*b)))
    assert set(counts) == {0, 1, 2}
    print("Ten placements of two extra halves checked directly on fifteen-sets")
    print("54 path and cycle counts, by number of heavy pairs", sorted(counts.items()))
    # All independent masks, multiplicities through 32, using rational weights.
    examples = 0
    for mask in product((0, 1), repeat=5):
        if any(mask[i] and mask[i-1] for i in range(5)):
            continue
        h = sum(mask)
        candidates = {(i+j) % 10 for i in range(5) if mask[i]
                      for j in (0, 1, 5, 6)}
        assert len(candidates) == 4*h
        for mult in product(range(3, 33), repeat=h):
            ell = 5-h + sum(Q(2, m) for m in mult)
            b = 10-4*h + sum(Q(4, m-1) for m in mult)
            assert Q(3, 2)*b - ell == 10-5*h + sum(
                Q(6, m-1)-Q(2, m) for m in mult)
            assert ell < Q(3, 2)*b
            examples += 1
    assert examples == 4651
    print("Independent masks with heavy multiplicities from 3 to 32", examples)


def split_counts():
    rng = Random(614130)
    nontrivial = 0
    for n in range(12, 112):
        for hubs in (1, 2, 3, 5):
            E = {(i, j) for i in range(hubs) for j in range(i+1, n)}
            E.update(tuple(sorted(rng.sample(range(n), 2))) for _ in range(n//3))
            g = adjacency(E)
            d = Q(2*len(E), n)
            L = -(-4*d.numerator // d.denominator)
            copy = {}
            N = 0
            for v in range(n):
                for j, w in enumerate(sorted(g[v])):
                    copy[v, w] = N + j//L
                N += max(1, (len(g[v])+L-1)//L)
            H = adjacency([(copy[u, v], copy[v, u]) for u, v in E])
            D = [len(H[v]) for v in range(N)]
            R = N-n
            nontrivial += R > 0
            assert D.count(L) >= R
            V = sum((a-d)**2 for a in D)
            W = [1]*N
            for k in range(1, 6):
                W = [sum(W[u] for u in H[v]) for v in range(N)]
                if k == 4:
                    inner = sum(D[v]**2*D[u] for v in range(N) for u in H[v])
                    assert sum(W) <= inner <= sum(a**4 for a in D)
            correction = Q(R, n) + V/(2*L*n*d)
            assert sum(W) >= n*d**5*Q(N, n)**2*(1+correction)
    print("400 split graph walk and moment tests, with nontrivial splits", nontrivial)


def arithmetic():
    s = Q(4)
    for _ in range(4):
        s = s*Q(6, 5)-1
    assert s == 5-Q(6, 5)**4 < 3
    assert (4+Q(3, 2))/10 == Q(11, 20)
    for N in range(4, 301):
        deleted = Q()
        for r in range(N, -1, -1):
            assert Q(r*r, 4)+deleted <= Q(N*N, 4)
            deleted += Q(r, 3) + Q(N, 24)
    print("Threshold exponent", s, "and triangle deletion sums through N=300 passed")


if __name__ == "__main__":
    linked_cycles()
    overlap_types()
    cycle_tests()
    split_counts()
    arithmetic()

