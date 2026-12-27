"""Exact small tests for reduction.md. No asymptotic or external inputs checked."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product


def displacement(x, y):
    return (y[0]-x[0], y[1]-x[1])


def length(x, y):
    a, b = displacement(x, y)
    return a*a+b*b


def classify(points):
    records, sums = 0, 0
    for cut in [1, 2, 4, 5, 10]:
        edges = [(x, y) for x, y in permutations(points, 2) if length(x, y) <= cut]
        radii = defaultdict(set)
        for x, y in edges:
            radii[length(x, y)].add(displacement(x, y))
        distinct = len({displacement(x, y) for x, y in edges})
        assert sum(map(len, radii.values())) == distinct
        occ = Counter(length(x, y) for x, y in edges)
        mult = Counter(displacement(x, y) for x, y in edges)
        for cap in range(1, 10):
            high = {r for r in radii if len(radii[r]) > cap}
            assert (cap+1)*len(high) <= distinct
            thin = [(x, y) for x, y in edges if length(x, y) not in high]
            pins = Counter((x, length(x, y)) for x, y in thin)
            assert max(pins.values(), default=0) <= cap
            assert sum(v*v for v in pins.values()) <= cap*len(thin)
            surviving = [(x, y) for x, y in edges if mult[displacement(x, y)] >= cap]
            assert len(edges)-len(surviving) <= (cap-1)*distinct
            assert len({length(x, y) for x, y in surviving})*cap <= len({
                (x, length(x, y)) for x, y in surviving
            })
            records += 1
            sums += sum(occ[r] for r in high)
    return records, sums


def paired_cores(points, terminals):
    w = 1 if terminals == (0, 0, 0) else 3
    n = len(points)
    weights = {(x, y): 1+(x < y)-(x > y) if length(x, y)%2 else 1
               for x, y in permutations(points, 2)}
    d = {x: Counter() for x in points}
    for (x, y), u in weights.items():
        d[x][length(x, y)] += u
    gram = {(x, y): sum(v*d[y][r] for r, v in d[x].items())
            for x, y in product(points, repeat=2)}
    total3 = sum(g**3 for g in gram.values())
    cores = defaultdict(list)
    X = points[:-1]
    for core in permutations(points, w):
        if all(core[i] in X for i in terminals):
            tag = tuple(length(x, y) for x, y in combinations(core, 2))
            cores[tag].append(core)
    marked, injective = Counter(), Counter()
    paired, marginal = 0, [Counter() for _ in terminals]
    for tag, group in cores.items():
        for core in group:
            for arm in product(*(d[core[i]].items() for i in terminals)):
                marked[tag+tuple(r for r, _ in arm)] += arm[0][1]*arm[1][1]*arm[2][1]
            for leaves in permutations([p for p in points if p not in core], 3):
                mass, tail = 1, []
                for i, y in zip(terminals, leaves):
                    mass *= weights[core[i], y]
                    tail.append(length(core[i], y))
                injective[tag+tuple(tail)] += mass
        for left, right in product(group, repeat=2):
            term = 1
            for j, i in enumerate(terminals):
                pair = (left[i], right[i])
                term *= gram[pair]
                marginal[j][pair] += 1
            paired += term
    assert 0 < sum(v*v for v in injective.values()) <= paired
    assert paired == sum(v*v for v in marked.values())
    bounds = [sum(c*gram[pair]**3 for pair, c in m.items()) for m in marginal]
    assert all(b <= total3*max(m.values()) for b, m in zip(bounds, marginal))
    assert paired**3 <= bounds[0]*bounds[1]*bounds[2]
    assert sum(injective.values())**2 <= len(injective)*paired
    return paired, sum(injective.values())


def margins():
    for i in range(1, 1501):
        eps = F(i, 1000)
        eta = min(eps/3, F(1, 4))
        xi = min(eta/2, F(1, 20))/2
        assert eps > eta and F(4, 3)+5*xi/3 < F(3, 2)
        assert F(3, 2)-eta+xi < F(3, 2)
    for k in range(4, 501):
        endpoint = F(1, 2)+F(1, 3*(k-2))
        B = endpoint-F(1, k**2)
        r = (max(B, F(1, 2))+endpoint)/2
        assert F(k, 2)-(k-2)*r > F(2, 3)
        assert F(k, 2)-(k-2)*endpoint == F(2, 3)


if __name__ == "__main__":
    assert __debug__
    grid = tuple(product(range(3), repeat=2))
    cases = checksum = 0
    for m in range(2, 10):
        for subset in combinations(grid, m):
            a, b = classify(subset)
            cases += a
            checksum += b
    print("Displacement and repeated-vector tests", cases, "checksum", checksum)
    for terminals in [(0, 0, 0), (0, 0, 1), (0, 1, 2)]:
        print("Core terminals", terminals, "comparison and drawing weights",
              paired_cores(grid, terminals))
    margins()
    print("All rational margins passed")
