"""Exact finite tests for weighted.md and all-trees.md (Python 3.10+)."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from random import Random


def dist(a, b):
    return sum((x-y)**2 for x, y in zip(a, b))


def check(points, assignment, bad):
    layers = defaultdict(lambda: defaultdict(set))
    for (x, y), i in assignment.items():
        if i is not None:
            layers[i][x].add(y)
            layers[i][y].add(x)
    mass, strength, weighted = 0, F(0), F(0)
    keys = defaultdict(set)
    discarded, expanded = set(), set()
    maximum = 0
    for i, graph in layers.items():
        vertex = Counter()
        for x, adj in graph.items():
            mass += len(adj)
            weight = F(1, len(adj))
            c = [x] + [y for y in adj if len(graph[y]) <= len(adj)]
            maximum = max(maximum, len(c))
            strength += weight * len(c) * (len(c)-1)
            for y in c:
                vertex[y] += weight
                radii = set()
                for z in c:
                    if y == z:
                        continue
                    r = dist(y, z)
                    radii.add(r)
                    if z not in graph[y]:
                        expanded.add((i, y, z))
                    if bad(i, y, z):
                        discarded.add((i, y, z))
                    else:
                        keys[y, r].add(i)
                weighted += weight * len(radii)
        assert max(vertex.values()) <= 2
    assert strength >= F(mass, 4)
    assert weighted <= 2 * (sum(map(len, keys.values())) + len(discarded))
    b = max(map(len, keys.values()), default=0)
    pins = sum(len({dist(x, y) for y in points if y != x}) for x in points)
    if mass:
        # Elementary bound Phi(M) >= 1/(M-1).
        assert F(mass, 4*(maximum-1)) <= weighted <= 2*(b*pins + len(discarded))
    return len(expanded), len(discarded)


def graphs():
    points = ((0, 0), (1, 0), (0, 1), (1, 1), (2, 0))
    edges = list(combinations(points, 2))
    cnt = extras = disc = 0
    for a in product((None, 0, 1), repeat=len(edges)):
        ne, nd = check(points, dict(zip(edges, a)),
                       lambda i, y, z: (i + y[0] + 2*z[1]) % 5 == 1)
        cnt += 1
        extras += ne
        disc += nd
    assert cnt == 3**10 and extras and disc
    print('Exhaustive assignments:', cnt, 'added incidences:', extras,
          'exceptional incidences:', disc)


def lines():
    rng = Random(604)
    points = tuple(product(range(5), repeat=2))

    def line(x, y):
        # Affine Q-lines in Q(i), using exact slope and intercept.
        if x[0] == y[0]:
            return 'v', x[0]
        slope = F(y[1]-x[1], y[0]-x[0])
        return slope, x[1] - slope*x[0]

    new = 0
    for _ in range(150):
        edges = {e: line(*e) for e in combinations(points, 2) if rng.randrange(5) < 3}

        def bad(i, y, z):
            assert line(y, z) == i
            return tuple(sorted((y, z))) not in edges

        ne, nd = check(points, edges, bad)
        assert ne == nd
        new += ne
    assert new
    print('Rational-line trials:', 150, 'inherited lines on added pairs:', new)


def margins():
    cases = 0
    for k, cp in product(range(1, 51), (1, 10, 1000, 10**6)):
        B = 3 + cp
        sig = F(1, 200*k*(B+3))
        assert (k-1)*(B+2)*sig < F('.02')
        assert F('.04')+F('.02')+F('.21')+2*sig < F('.4')
        assert F('.1')+F('.02')+F('.21') < F('.5')
        assert F('.02')*2 < F('.1')
        assert F('.15') < F('.25') < F('.6')
        if k >= 3:
            r = F(1, 2)+F(1, 3*(k-2))
            assert F(k, 2)-(k-2)*r == F(2, 3)
        cases += 1
    print('Graph and sieve parameter cases:', cases)
    print('Finite checks only. No certification of asymptotics or external inputs.')


if __name__ == '__main__':
    graphs()
    lines()
    margins()
