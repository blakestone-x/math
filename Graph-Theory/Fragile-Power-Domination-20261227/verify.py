"""Exact tests for the proposed graph constructions. Python 3.10+, stdlib only.

The test computes power domination directly from graph adjacency. Orbit
reduction for large split graphs uses only permutations of interchangeable
independent vertices. The graph properties and polynomial identities are
checked separately. No probabilistic simulation is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import comb, gcd


def check(value, why):
    if not value:
        raise AssertionError(why)


class Graph:
    def __init__(self, size=0):
        self.adj = [0]*size

    def edge(self, i, j):
        check(i != j, 'loop')
        self.adj[i] |= 1 << j
        self.adj[j] |= 1 << i

    def add(self, neighbors):
        v = len(self.adj)
        self.adj.append(0)
        for i in neighbors:
            self.edge(v, i)
        return v

    def guard(self, v):
        self.add([v])
        self.add([v])

    def observe(self, sites):
        """Dominate, then repeatedly apply legal forces in synchronous waves."""
        marked = 0
        for i in sites:
            marked |= self.adj[i] | (1 << i)
        while True:
            remaining = marked
            targets = 0
            while remaining:
                bit = remaining & -remaining
                remaining ^= bit
                unmarked = self.adj[bit.bit_length()-1] & ~marked
                if unmarked and not (unmarked & (unmarked-1)):
                    targets |= unmarked
            if not targets:
                return marked
            marked |= targets


def build_split(k, b, fs):
    check(all(len(row) == k-b for row in fs), 'profile degree')
    h = k-1+len(fs)
    graph = Graph(h)
    for i, j in combinations(range(h), 2):
        graph.edge(i, j)
    anchors = tuple(range(k-1))
    options = tuple(range(k-1, h))
    intended = [anchors+(x,) for x in options]

    def twins(size, neighbors):
        for _ in range(size):
            graph.add(neighbors)

    K = k+2
    twins(K, anchors[:max(0, b-1)]+options)
    for j, col in enumerate(zip(*fs), b):
        for u in range(min(col)+1, max(col)+1):
            choices = tuple(x for x, c in zip(options, col) if c >= u)
            twins(K, anchors[:j]+choices)
    R = len(graph.adj)-h
    for subset in combinations(anchors, max(1, b)):
        twins(k*R+2*k+1, subset)
    return graph, intended, h


def orbits(graph, h, k):
    # Every permutation of vertices in a class is a graph automorphism.
    classes = defaultdict(list)
    for i in range(h, len(graph.adj)):
        classes[graph.adj[i]].append(i)
    groups = list(classes.values())
    check(all(len(t) >= k+2 for t in groups), 'small twin class')
    check(all(0 < x < (1 << h) for x in classes), 'split adjacency')
    for j in range(h):
        check((graph.adj[j] | 1 << j) & ((1 << h)-1) == (1 << h)-1,
              'missing clique edge')

    def choose(start, r, picked, ways):
        if not r:
            yield picked, ways
            return
        for idx in range(start, len(groups)):
            group = groups[idx]
            for z in range(1, r+1):
                yield from choose(idx+1, r-z, picked+tuple(group[:z]),
                                  ways*comb(len(group), z))

    for u in range(k+1):
        for clique in combinations(range(h), u):
            yield from choose(0, k-u, clique, 1)


def polynomial(sums):
    # Ordinary coefficients for E/(1-q).
    k = len(sums)
    return tuple(sum((-1)**(j-i)*comb(k-1-i, j-i)*sums[i]
                     for i in range(j+1)) for j in range(k))


def phase_test(k, b, fs, full=False, roots=None):
    graph, intended, h = build_split(k, b, fs)
    n = len(graph.adj)

    @lru_cache(maxsize=None)
    def order(w):
        return graph.observe(w).bit_count()

    def totals(S):
        return tuple(sum(order(w) for w in combinations(S, k-f))
                     for f in range(k))

    intended_sums = {S: totals(S) for S in intended}
    ref = polynomial(intended_sums[intended[0]])
    for i, S in enumerate(intended):
        p = polynomial(intended_sums[S])
        expected = tuple([0]*b+[(k+2)*(x-y) for x, y in zip(fs[i], fs[0])])
        check(tuple(x-y for x, y in zip(p, ref)) == expected, 'profile identity')
    if roots is not None:
        for i, q in enumerate(roots):
            scores = [sum(a*q**j for j, a in enumerate(polynomial(counts)))
                      for counts in intended_sums.values()]
            check(scores[i] == max(scores) and scores.count(scores[i]) == 1,
                  ('not unique winner', q, i))

    it = (((s, 1) for s in combinations(range(n), k)) if full
          else orbits(graph, h, k))
    seen = reps = 0
    for S, multiplicity in it:
        seen += multiplicity
        reps += 1
        a = totals(S)
        if b:
            feasible = all(a[f] == n*comb(k, f) for f in range(b))
            check(feasible == (S in intended_sums), 'feasible placements')
        if S not in intended_sums:
            for target in intended_sums.values():
                # Stronger, pointwise nonnegativity in the nonnegative basis.
                check(a != target and all(x <= y for x, y in zip(a, target)),
                      ('outsider', k, b, S, a, target))
    check(seen == comb(n, k), 'orbit weights')
    if b:
        # Every smaller feasible placement could be extended to size k-1.
        seen_smaller = 0
        for S, w in orbits(graph, h, k-1):
            seen_smaller += w
            check(any(order(W) < n for W in combinations(S, k-b)),
                  'smaller guaranteed deployment')
        check(seen_smaller == comb(n, k-1), 'small orbit weights')
    print(f'k={k}, b={b}, n={n}, {len(fs)} profiles. '
          f'{reps:,} representatives account for {seen:,} placements.')
    order.cache_clear()


def poly_coverage(g, s):
    """Interpolate the multilinear polynomial directly from all failure masks."""
    values = [g.observe(i for i in range(s) if not (fail >> i) & 1).bit_count()
              for fail in range(1 << s)]
    for i in range(s):
        for fail in range(1 << s):
            if fail & (1 << i):
                values[fail] -= values[fail ^ (1 << i)]
    return values


def diagonal(coeffs, weights):
    out = Counter()
    for A, x in enumerate(coeffs):
        out[sum(w for i, w in enumerate(weights) if A >> i & 1)] += x
    return out


def adjust(g, sites, delta):
    if delta < 0:
        for _ in range(-delta):
            g.guard(g.add(sites))
    if delta > 0:
        v, rest = sites[0], sites[1:]
        u, w = g.add(rest), g.add(rest)
        g.guard(u)
        g.guard(w)
        tail = g.add([v, u, w])
        for _ in range(delta):
            tail = g.add([tail])


def interactions_test(weights=None):
    s = 4
    edges = tuple(combinations(range(s), 2))
    high = [A for A in range(1 << s) if A.bit_count() >= 2]
    total, largest = 0, 0
    for mask in range(1 << len(edges)):
        g = Graph(s)
        for j, (u, v) in enumerate(edges):
            if mask >> j & 1:
                g.edge(u, v)
        before = g.adj.copy()
        for v in range(s):
            g.guard(v)
        baseline_size = len(g.adj)
        base = [g.observe(i for i in range(s) if A >> i & 1)
                for A in range(1 << s)]
        chosen = {}
        for A in high:
            rank = (sum(w for i, w in enumerate(weights) if A >> i & 1)
                    if weights else A)
            chosen[rank] = A
        targets = {r: ((7*r+mask) % 13)-6 for r in chosen}

        def read():
            a = poly_coverage(g, s)
            return diagonal(a, weights) if weights else a

        priority = (lambda r: r) if weights else int.bit_count
        for rank in sorted(chosen, key=priority, reverse=True):
            sites = [i for i in range(s) if chosen[rank] >> i & 1]
            adjust(g, sites, targets[rank]-read()[rank])
        got = read()
        check(all(got[r] == value for r, value in targets.items()), 'targets')
        check([a & ((1 << s)-1) for a in g.adj[:s]] == before, 'induced G')
        for A, val in enumerate(base):
            after = g.observe(i for i in range(s) if A >> i & 1)
            check(after & ((1 << baseline_size)-1) == val, 'interference')
        largest = max(largest, len(g.adj))
        total += len(targets)
    print(f'64 labeled four-site graphs, weights={weights}. '
          f'{total} prescribed coefficients passed, largest graph {largest}.')


def dependence_test():
    # Theorem 4 for three sensors, center 1/2 and radius 1/4.
    F = Fraction
    laws = [[(F(3,4), F(1,3)), (F(3,8), F(2,3))],
            [(F(5,8), F(2,3)), (F(1,4), F(1,3))]]
    moments = [[sum(w*x**j for x, w in law) for j in range(4)]
               for law in laws]
    check(moments[0][:3] == moments[1][:3] == [1, F(1,2), F(9,32)],
          'matching lower moments')
    check(moments[0][3]-moments[1][3] == F(1,128), 'extremal width')
    # Entries give the probability of ONE specific failure subset of size f.
    pattern = [[sum(w*q**f*(1-q)**(3-f) for q, w in law) for f in range(4)]
               for law in laws]
    g, designed, h = build_split(3, 1, [(-1,2), (0,0)])
    eps = F(1,2*comb(len(g.adj), 3))
    # The two three-site marginals of the finite population perturbation.
    pattern += [[F(1,8)*(1 + sign*eps*(-1)**(3-f)*F(1,8)) for f in range(4)]
                for sign in (1,-1)]
    for f in range(3):
        check(pattern[2][f]+pattern[2][f+1] == pattern[3][f]+pattern[3][f+1]
              == F(1,4), 'exact pairwise independence')
    rankings = [dict() for _ in pattern]
    for S, weight in orbits(g, h, 3):
        counts = [sum(g.observe(w).bit_count() for w in combinations(S, 3-f))
                  for f in range(4)]
        for law, scores in zip(pattern, rankings):
            scores[S] = sum(x*y for x, y in zip(counts, law))
    for j, scores in enumerate(rankings):
        winner = designed[1-j%2]
        check(all(val < scores[winner] for S, val in scores.items() if S != winner),
              'unique reversal')
        margin = (F(5,128) if j < 2 else 10*eps*F(1,4)**3)
        check(scores[winner] - scores[designed[j%2]] == margin,
              'analytic regret prediction')
    print('Three sensors on 158 sites. Both common-cause and pairwise-independent')
    print('law pairs reverse the unique winner. Common-cause gap = 5/128,')
    print('randomized minimax regret = 5/256 observed vertices.')


if __name__ == '__main__':
    phase_test(2, 0, [(0, 0), (-1, 3), (-2, 5), (-4, 8)], full=True,
               roots=[Fraction(j, 12) for j in (1, 5, 7, 11)])
    ratios = [Fraction(i, j) for j in range(2, 5) for i in range(1, j)
              if gcd(i, j) == 1]
    quadratics = [(-q.numerator**2, 2*q.numerator*q.denominator,
                   -q.denominator**2) for q in ratios]
    phase_test(3, 0, quadratics, roots=ratios)
    phase_test(3, 1, [(0, 0), (-1, 2)])
    phase_test(4, 1, quadratics[:3], roots=ratios[:3])
    phase_test(4, 2, [(0, 0), (-1, 2)])
    phase_test(5, 2, quadratics[:2], roots=ratios[:2])
    phase_test(4, 3, [(1,), (-1,)])
    dependence_test()
    interactions_test()
    interactions_test((1, 1, 2, 3))
    print('All exact checks passed.')
