"""Independent checks for the conditional argument. Standard Python 3.10+.

The finite tests use exact counts, rational upper bounds on matrix norms,
and a rational certificate for the Holder margin. They do not check any
of the imported asymptotic estimates.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, permutations, combinations
from math import factorial


def parameters():
    # Exponents of L in the two fourth-root terms at the endpoint.
    a, b = (1-F(1, 2))/4, (1-F(2, 3))/4
    assert (a, b) == (F(1, 8), F(1, 12))
    assert a*F(4, 3) == F(1, 6) and b*F(3, 2) == F(1, 8)
    assert b - F('.15')/3 == F(1, 30) and b-F('.16')/3 == F('.03')
    assert b - F('.1')/3 == F('.05')
    for u, expected, cost in [
        ('0', '.25', '.20'), ('.024', '.178', '.16'),
        ('.012', '.214', '.16'), ('.02', '.19', '.18'),
        ('.04', '.13', '.10')
    ]:
        assert 3*(b-F(u)) == F(expected) > F(cost)
    # 0.693 < log(2) < 0.694 from the artanh series and a geometric tail.
    lo = sum(F(2, (2*j+1)*3**(2*j+1)) for j in range(8))
    hi = lo + F(2, 17*3**17)*F(9, 8)
    assert F('.693') < lo < hi < F('.694')
    a = F(1, 10**5)
    assert (1-hi*(F('.5')+10*a/10**5)-F('3.09')*a)/4 > F('.16')
    # Alternating Taylor upper bound for exp(-lo*t).
    t = F(1, 50)
    exp_upper = sum((-lo*t)**j/factorial(j) for j in range(7))
    assert (1+t)/2 - 1 + exp_upper/2 - F('.16')*t < -F('.00008')
    assert F('.5')-F('.17')-F('.495')*lo < -F('.013')
    assert F('.17')+F('1.5')-2*F('.495')*lo < F('.985')
    assert (2*F('.4') - 2*F('.21') - 2*F('.04'))/4 == F('.075')
    assert 2*116-100 == 132
    assert F('.08')+F(1160, 10**8) < F('.60')/5
    assert 116-500-100 == -484
    assert 10**8 * F(1, 10**13) < F('.001')
    assert 2*F('.0001')*20 < 1
    print("Endpoint exponents, rational Holder certificate and iteration margins passed.")


def check_mixture(points, directed, flags, marks):
    # flags[e][i] is the set of sides hit at position i, encoded as bits.
    # A double hit makes the edge impossible. The probability of keeping
    # any other directed edge is exactly 2^(-number of nonempty hits).
    n = len(points)
    dims = len(next(iter(flags.values())))
    ids = range(n)

    def dist(i, j):
        x, y = points[i]
        u, v = points[j]
        return (x-u)**2 + (y-v)**2

    H = len({(dist(i, j), dist(j, k)) for i, j, k in permutations(ids, 3)})
    weighted = Counter()
    for i, j in directed:
        hits = flags[tuple(sorted((i, j)))]
        if 3 not in hits:
            weighted[dist(i, j)] += F(1, 2**sum(bool(h) for h in hits))
    choices = list(product((1, 2), repeat=dims))
    tot, m, N, B = 0, Counter(), 0, 1
    nonempty = 0
    for avoid in choices:
        edges = set()
        for i, j in directed:
            if not any(x & y for x, y in zip(flags[tuple(sorted((i,j)))], avoid)):
                edges.update(((i,j), (j,i)))
        if not edges:
            continue
        nonempty += 1
        M = len(edges)
        tot += M
        color = {(i,j): (dist(i,j), marks[tuple(sorted((i,j)))]) for i,j in edges}
        m.update(d for d,_ in color.values())
        labels = defaultdict(set)
        for d, label in color.values():
            labels[d].add(label)
        B = max(B, max(map(len, labels.values())))
        # Spectral upper certificate via max row sum of a diagonally
        # conjugated nonnegative matrix. Diagonal weights are positive.
        matrix = [[] for _ in range(n*n)]
        for (i,j), (k,l) in product(edges, repeat=2):
            if color[i,j] == color[k,l]:
                matrix[i*n+k].append(j*n+l)
        w = [1]*(n*n)
        upper = max(map(len, matrix))
        for _ in range(8):
            y = [sum(w[j] for j in row) for row in matrix]
            upper = min(upper, max(F(y[i], w[i]) for i in range(n*n)))
            w = [max(1,v) for v in y]
        N = max(N, upper)
        # Squared paired-center count equals all same-color comparisons
        # of two-arm walks, including coincident endpoints.
        c = Counter((color[i,j], color[i,k]) for i,j,k in product(ids, repeat=3)
                    if (i,j) in edges and (i,k) in edges)
        assert sum(len(row)**2 for row in matrix) == sum(v*v for v in c.values())
    A = len(choices)
    assert tot and sum(m.values()) == tot
    assert all(A*weighted[d] <= m[d] <= 2*A*weighted[d] for d in set(m)|set(weighted))
    # Equation (2) of iteration.md after clearing the mixture denominators.
    assert tot**4 <= 2*H*n*n*B*N*A*A*sum(x*x for x in m.values())
    return nonempty, A-nonempty, F(tot, A)


def run():
    parameters()
    points = list(product(range(2), repeat=2))
    pairs = list(combinations(range(4), 2))
    checks = empty = 0
    flags = dict(zip(pairs, [(0, 1), (0, 2), (1, 0), (1, 2), (2, 1), (3, 0)]))
    marks = {e: j%2 for j,e in enumerate(pairs)}
    for bits in range(1, 2**len(pairs)):
        used = {e for j,e in enumerate(pairs) if (bits >> j)&1}
        if all(3 in flags[e] for e in used):
            continue
        for reverse in (False, True):
            f = used | ({(j,i) for i,j in used} if reverse else set())
            _, num_empty, _ = check_mixture(points, f, flags, marks)
            checks += 1
            empty += num_empty
    print(f"Square mixtures passed: {checks} families, {empty} zero-size choices.")
    points = list(product(range(3), repeat=2))
    pairs = list(combinations(range(9), 2))
    flags = {e: (i%3, (i//3)%3, (i//9)%4) for i,e in enumerate(pairs)}
    marks = {e: (i**2+3*i)%5 for i,e in enumerate(pairs)}
    print("Grid mixture (nonempty, empty, mean size):", check_mixture(points, pairs, flags, marks))
    # Check the combinatorial minimum reference charge for every partition
    # of labeled segments into up to three allocation classes, sizes <= 8.
    for n in range(1, 9):
        for row in product(range(3), repeat=n):
            sizes = Counter(row)
            b = min(sum(x!=y for y in row) for x in row)
            assert b*b <= n*b <= n*n-sum(a*a for a in sizes.values())
    print("Reference allocations passed for 9,840 labeled samples.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    run()
