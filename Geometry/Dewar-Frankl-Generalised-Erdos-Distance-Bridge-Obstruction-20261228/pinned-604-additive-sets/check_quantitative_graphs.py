"""Exact finite checks for quantitative-graphs.md. Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import permutations
from math import isqrt, perm, prod


P = ((0, 0), (1, 0), (0, 1), (1, 1), (2, 0), (2, 1), (1, 2))
n = len(P)
sites = range(n)
dist = [[(x-u)**2 + (y-v)**2 for u, v in P] for x, y in P]
rad = [Counter(d for d in row if d) for row in dist]


def k(x, y):
    assert x != y
    return rad[x][dist[x][y]]


def path_tests():
    for length in range(3, 7):
        drawings = list(permutations(sites, length))
        products = {}
        records = [dict(), dict()]
        for x in drawings:
            edges = tuple(zip(x, x[1:]))
            rec = (x[0], tuple(dist[a][b] for a, b in edges))
            products[x] = prod(k(a, b) for a, b in edges)
            records[0][x] = rec + (x[-1],)
            records[1][x] = rec + (dist[x[-1]][x[0]],)
        ceiling = sorted(products.values())[len(drawings) * 2 // 3]
        output = []
        for rec in records:
            mass = defaultdict(Q)
            for x in drawings:
                mass[rec[x]] += Q(1, products[x])
            assert max(mass.values()) <= 1
            counts = Counter(rec.values())
            good = Counter(rec[x] for x in drawings if products[x] <= ceiling)
            assert sum(v*v for v in counts.values()) <= sum(products.values())
            removed = len(drawings) - sum(good.values())
            energy = sum(v*v for v in good.values())
            for t in range(1, max(counts.values()) + 1):
                hits = sum(v for v in counts.values() if v >= t)
                assert t*hits <= 2*removed*t + 4*energy
            output.append((max(counts.values()), removed, energy))
        print(f"{length} labels, product cut {ceiling}, (max class, removed, retained energy)")
        print(f"  open {output[0]}, cycle {output[1]}")


def entropy_test():
    # A triangle ear used twice, and three bridge factors.
    family = [x for x in permutations(sites, 6) if x[2] < 2 and dist[x[0]][x[3]] == 1]
    N = len(family)
    sets = [(0, 1, 2)] * 2 + [(0, 3), (1, 4), (2, 5)]
    degrees = sorted(Counter(i for labels in sets for i in labels).values(), reverse=True)
    v = len(degrees)
    ratio = Q(n**v, perm(n, v))

    def penalty(ds):
        return prod(Q(n, n-i)**d for i, d in enumerate(ds))

    assert penalty(degrees)**v < ratio**sum(degrees) < penalty(degrees[::-1])**v

    def exponential_kl(labels):
        # exp(N times KL of the marginal against a uniform injection)
        count = Counter(tuple(x[i] for i in labels) for x in family)
        return prod(Q(perm(n, len(labels))*m, N)**m for m in count.values())

    global_cost = exponential_kl(range(v))
    local_cost = prod(exponential_kl(labels) for labels in sets)
    assert local_cost <= global_cost**degrees[0] * penalty(degrees)**N
    print(f"entropy family {N}, ordered penalty {penalty(degrees)}, reversed {penalty(degrees[::-1])}")


def bridge_test():
    # Triangle 0,1,2, with a pendant bridge at each corner. The first two
    # bridges are on the selected path and the third sits off the path.
    triangles = defaultdict(list)
    for a, b, c in permutations(sites, 3):
        triangles[dist[a][b], dist[b][c], dist[c][a]].append((a, b, c))
    row = defaultdict(Q)
    col = defaultdict(Q)
    Z = defaultdict(Q)
    m = Counter()
    gen = defaultdict(Q)
    f2 = 0
    r = {(x, y): sum(rad[x][d]*rad[y][d] for d in rad[x]) for x in sites for y in sites}
    relaxed = path = Q()
    for rec, tuples in triangles.items():
        left = Counter(x[0] for x in tuples)
        right = Counter(x[1] for x in tuples)
        w = {x: Q(1, left[x[0]]*right[x[1]]) for x in tuples}
        for i in (0, 1):
            for s in sites:
                assert sum(w[x] for x in tuples if x[i] == s) <= 1
        for x in tuples:
            for y in tuples:
                a, b, c = zip(x, y)
                weight = w[x]*w[y]
                row[a] += weight
                col[b] += weight
                path += weight*r[a]*r[b]
                # Branch factor after summing the reciprocal pair weights.
                relaxed += weight*r[a]*r[b]*len(rad[c[0]].keys() & rad[c[1]].keys())
            for leaves in permutations(sorted(set(sites) - set(x)), 3):
                key = rec + tuple(dist[a][b] for a, b in zip(x, leaves))
                cost = left[x[0]]*right[x[1]]*k(x[2], leaves[2])
                m[key] += 1
                Z[key] += Q(1, cost)
                f2 += cost**2
                gen[(x[0], key)] += Q(1, left[x[0]]*prod(k(a,b) for a,b in zip(x,leaves)))
    assert max(gen.values()) <= 1
    assert sum(m.values()) == perm(n, 6)
    assert max(max(row.values()), max(col.values())) <= n**2
    energy = sum(z*z for z in Z.values())
    assert energy <= relaxed <= n*path <= n**3 * sum(x*x for x in r.values())
    # Holder with theta=1/2 and t=2. Round the left side upwards.
    scale = 10**6
    upper = sum(Q(isqrt(x**3 * scale**2)+1, scale) for x in m.values())
    assert upper**2 <= energy*f2
    print(f"branching graph {sum(m.values())} drawings, {len(m)} records, max class {max(m.values())}")
    print(f"  weighted energy {energy}, relaxed {relaxed}, branch bound {n*path}")
    print(f"  max row {max(row.values())}, max column {max(col.values())}, pinned mass {max(gen.values())}")


if __name__ == "__main__":
    path_tests()
    entropy_test()
    bridge_test()
    print("All finite inequalities passed.")
