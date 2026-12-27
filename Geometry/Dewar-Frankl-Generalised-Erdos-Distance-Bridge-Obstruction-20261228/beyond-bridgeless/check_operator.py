"""Exact finite checks for the planar distance collision operator.

Run with Python 3.10+ and its standard library. Tests count both zero-length
and positive-length walks, allowing repeated nonadjacent vertices. The grid
statistics use certified spectral bounds on finite matrices. They do not
test the asymptotic constants in any incidence theorem.
"""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import comb, log


def dist(a, b):
    return (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2


def line(p, q):
    # Coordinates (2x, 2y) of a rotation center as a function of z.
    # Use an affine point (x,y) and slope (u,v), all integral.
    return p[0]+q[0], p[1]+q[1], p[1]-q[1], q[0]-p[0]


def incidence_matrix(points):
    """Loopless projective intersection graph. Check translations separately."""
    lines = [line(p, q) for p, q in product(points, repeat=2)]
    assert len(set(lines)) == len(points)**2
    out, translations = [], 0
    for x, y, u, v in lines:
        row = []
        for a, b, c, d in lines:
            distinct = (x, y, u, v) != (a, b, c, d)
            if distinct and (u, v) == (c, d):
                translations += 1
            row.append(int(distinct and (x-a)*(v-d) == (y-b)*(u-c)))
        out.append(row)
    assert translations > 0
    return out


def times(a, b):
    cols = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in cols] for row in a]


def act(matrix, x):
    return [sum(t*u for t, u in zip(row, x)) for row in matrix]


def walk_check(points):
    """Use the geometric graph for walks, and squared lengths for histograms."""
    ids = range(len(points))
    n = len(points)
    a = incidence_matrix(points)
    pairs = list(product(ids, repeat=2))
    for i, (p, q) in enumerate(pairs):
        for j, (r, s) in enumerate(pairs):
            d = dist(points[p], points[r])
            e = dist(points[q], points[s])
            assert a[i][j] == (d == e and d > 0)
            assert a[i][j] + (i == j) == (d == e)
    # Check degree pruning in Section 4 using the matrix including loops.
    vertices = set(range(n*n))
    total = sum(map(sum, a)) + n*n
    while True:
        low = next((i for i in vertices
                    if 4*n*n*(1 + sum(a[i][j] for j in vertices)) < total), None)
        if low is None:
            break
        vertices.remove(low)
    assert 2*sum(1 + sum(a[i][j] for j in vertices) for i in vertices) >= total
    positive = [n*n]
    x = y = [1]*(n*n)
    for k in range(1, 5):
        x = act(a, x)
        y = [s+t for s, t in zip(y, act(a, y))]
        all_labels = Counter(tuple(dist(p, q) for p, q in zip(path, path[1:]))
                             for path in product(points, repeat=k+1))
        positive.append(sum(count**2 for key, count in all_labels.items() if 0 not in key))
        assert sum(x) == positive[-1]
        injective = Counter(tuple(dist(p, q) for p, q in zip(path, path[1:]))
                            for path in permutations(points, k+1))
        # Traverse the paired graph directly without repeating coordinates.
        def paths_from(i, used_p, used_q, remaining):
            if remaining == 0:
                return 1
            return sum(paths_from(j, used_p | {p}, used_q | {q}, remaining-1)
                       for j, (p, q) in enumerate(pairs)
                       if a[i][j] and p not in used_p and q not in used_q)
        simple = sum(paths_from(i, {p}, {q}, k) for i, (p, q) in enumerate(pairs))
        assert simple == sum(t*t for t in injective.values()) <= sum(x)
        assert sum(y) == sum(count**2 for count in all_labels.values())
        assert sum(y) == sum(comb(k, j)*positive[j] for j in range(k+1))
    return positive[1:]


def label(table, vertices, edges):
    return tuple(table[vertices[i]][vertices[j]] for i, j in edges)


def kernel(hist, n):
    """Compare pairs of placements with equal records, grouped by terminals."""
    out = [[0]*(n*n) for _ in range(n*n)]
    for ends in hist.values():
        for (a, b), x in ends.items():
            for (c, d), y in ends.items():
                out[n*a+c][n*b+d] += x*y
    return out


def block_check(points, blocks, loops):
    """Compare the whole terminal collision matrix to a product K0 A K1 ..."""
    n = len(points)
    ids = range(n)
    table = [[dist(p, q) for p in points] for q in points]
    a = incidence_matrix(points)
    for i, row in enumerate(a):
        row[i] = int(loops)
    v, edges, bridges, allowed = 0, [], [], []
    for j, (size, left, right) in enumerate(blocks):
        internal = list(combinations(range(size), 2))
        # Arbitrary non-symmetric restriction to exercise order of terminals.
        keep = {x for x in permutations(ids, size)
                if size == 1 or (3*x[0]+x[1]+j) % 5}
        allowed.append((slice(v, v+size), keep))
        hist = defaultdict(Counter)
        for x in keep:
            hist[label(table, x, internal)][x[left], x[right]] += 1
        k = kernel(hist, n)
        for i, axis in [(left, k), (right, zip(*k))]:
            cap = max(Counter((x[i], label(table, x, internal)) for x in keep).values())
            assert max(map(sum, axis)) <= cap * n**(size-1)
        if j:
            bridges.append((last, v+left))
            predicted = times(times(predicted, a), k)
        else:
            first = left
            predicted = k
        last = v+right
        edges.extend((v+p, v+q) for p, q in internal)
        v += size

    # A separate direct traversal. Cross-block repeats are allowed before
    # extracting the globally injective subfamily.
    hist = defaultdict(Counter)
    injective = Counter()
    for x in product(ids, repeat=v):
        if any(x[part] not in keep for part, keep in allowed):
            continue
        if not loops and any(x[p] == x[q] for p, q in bridges):
            continue
        record = label(table, x, edges + bridges)
        hist[record][x[first], x[last]] += 1
        if len(set(x)) == v:
            injective[record] += 1
    assert kernel(hist, n) == predicted
    energy = sum(map(sum, predicted))
    assert 0 < sum(c*c for c in injective.values()) <= energy
    assert sum(injective.values())**2 <= len(injective)*energy
    return energy, len(injective)


def grid(side):
    """Compress by independent square symmetries, preserving all row sums."""
    points = list(product(range(side), repeat=2))
    n = side*side

    def orbit(p):
        return tuple(sorted(min(z, side-1-z) for z in p))

    orbits = Counter(map(orbit, points))
    reps = list(orbits)
    rows = []
    for p in reps:
        row = defaultdict(Counter)
        for q in points:
            if q != p:
                row[dist(p, q)][orbit(q)] += 1
        rows.append(row)
    # Each row gives the counts to target orbit pairs from one fixed pair.
    size = len(reps)
    positions = {o: i for i, o in enumerate(reps)}
    weights = [a*b for a, b in product(orbits.values(), repeat=2)]
    matrix = []
    for u, v in product(rows, repeat=2):
        row = [0]*(size*size)
        for d in u.keys() & v.keys():
            for p, t in u[d].items():
                for q, s in v[d].items():
                    row[positions[p]*size+positions[q]] += t*s
        matrix.append(row)
    assert sum(weights) == n*n
    for i, row in enumerate(matrix):
        for j, x in enumerate(row):
            assert weights[i]*x == weights[j]*matrix[j][i]
    # Exact integer Collatz bounds. Lift each positive test vector to all
    # pairs, so no irreducibility assumption or spectral approximation is needed.
    x = [1]*len(matrix)
    energies = []
    for k in range(1, 21):
        y = act(matrix, x)
        assert min(y) > 0
        if k <= 4:
            energies.append(sum(s*t for s, t in zip(weights, y)))
        if k == 20:
            ratios = [Fraction(b, a) for a, b in zip(x, y)]
            # The weighted Rayleigh quotient is often a sharper lower
            # bound, especially on odd grids with distinct parity classes.
            lo = Fraction(sum(w*a*b for w, a, b in zip(weights, x, y)),
                          sum(w*a*a for w, a in zip(weights, x)))
            hi = max(ratios)
            assert min(ratios) <= lo <= hi
        x = y
    if side <= 3:
        assert energies == walk_check(points)
    assert energies[0] <= hi*n*n
    for k, total in enumerate(energies, 1):
        assert total <= n*n * hi**k
    return lo, hi, energies


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O to enable verification.')
    cases = {
        'line': [(i, 0) for i in range(6)],
        'rectangle': list(product(range(3), range(2))),
        'circle+pin': [(0, 0), (5, 0), (3, 4), (-4, 3), (0, -5), (-3, -4)],
        'irregular': [(0, 0), (1, 0), (1, 2), (-1, 3), (0, 2), (-2, 1)],
    }
    one, same, diff = (1, 0, 0), (3, 0, 0), (3, 0, 2)
    print('Positive-length walk energies, also checked with loops')
    print('case             k=1       k=2       k=3       k=4')
    for name, points in cases.items():
        print(f'{name:12}', *(f'{t:9}' for t in walk_check(points)))
    print('\nBlock collision energies on the rectangle, plus injective support')
    print('blocks                  positive   with zero   support')
    for name, blocks in [('same terminal', [one, same, one]),
                         ('distinct terminals', [one, diff, one]),
                         ('two triangles', [diff, same])]:
        pos, count = block_check(cases['rectangle'], blocks, False)
        total, check = block_check(cases['rectangle'], blocks, True)
        assert pos < total and count == check
        print(f'{name:20} {pos:11} {total:11} {count:9}')
    print('\nGrid diagnostics for A without loops, natural log L = log(n)')
    print('rho bounds use exact fractions. Rk = energy / [n^2 (n L)^k].')
    print('side     n   rho/(n L) [lower, upper]      R1      R2      R3      R4')
    for side in (2, 3, 4, 5, 6, 8, 10):
        n = side*side
        lo, hi, energies = grid(side)
        scale = n*log(n)
        print(f'{side:4} {n:5}   [{lo/scale:.8f}, {hi/scale:.8f}]',
              *(f'{e/(n*n*scale**k):7.4f}' for k, e in enumerate(energies, 1)))
    print('All exact finite checks passed. Normalized values are rounded.')
