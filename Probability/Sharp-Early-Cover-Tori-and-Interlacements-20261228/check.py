"""Finite rational checks for Tori-and-interlacements.tex. Python 3.10+.

The cube computations use actual three-dimensional simple random walk.
The tilted finite path example uses an explicitly killed network, not
a finite approximation claim about interlacement large deviations.
"""
from fractions import Fraction as F
from itertools import combinations, product


def mat(n, term):
    return [[F(term(i, j)) for j in range(n)] for i in range(n)]


def sub(g, a):
    return [[g[i][j] for j in a] for i in a]


def inverse(m):
    n = len(m)
    a = [r+[F(i == j) for j in range(n)] for i, r in enumerate(m)]
    for i in range(n):
        p = a[i][i]
        assert p > 0
        a[i] = [x/p for x in a[i]]
        for j in range(n):
            if j != i and (s := a[j][i]):
                a[j] = [x-s*y for x, y in zip(a[j], a[i])]
    return [r[n:] for r in a]


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def mv(m, b):
    return [dot(row, b) for row in m]


def quadratic(m, a):
    return dot(a, mv(m, a))


def cube(side):
    points = list(product(range(side), repeat=3))
    n = len(points)
    adj = mat(n, lambda i, j: F(sum(abs(a-b) for a, b in
                                    zip(points[i], points[j])) == 1, 6))
    lap = mat(n, lambda i, j: (i == j)-adj[i][j])
    g = inverse(lap)
    corners = [i for i, x in enumerate(points) if 0 in x or side-1 in x]
    center = points.index((side//2,)*3)
    targets = [center]+[i for i in range(n) if adj[center][i]]
    singles = [(i,) for i in targets]
    pairs = [(center, j) for j in targets[1:]]
    kernels = {}
    for a in singles+pairs:
        b = [x for x in range(n) if x not in a]
        h = inverse(sub(lap, b))
        indices = {v: k for k, v in enumerate(b)}
        kernels[a] = (h, indices)
    count = 0
    for y in corners:
        # Condition on an outward edge from y to a named outside vertex.
        h = [g[x][y]/6 for x in range(n)]
        lengths = mv(g, h)
        for x in corners:
            measures = {}
            occ = [g[x][i]*h[i]/h[x] for i in range(n)]
            assert sum(occ) == lengths[x]/h[x]
            for a in singles+pairs:
                killed, pos = kernels[a]
                # Avoidance from deleting targets, independently of occupation.
                p = 1-(killed[pos[x]][pos[y]]/6/h[x] if x in pos and y in pos else 0)
                assert 0 <= p <= 1
                measures[a] = p
                if len(a) == 1:
                    i, = a
                    assert p*g[i][i] == occ[i]
                else:
                    i, j = a
                    assert max(measures[i,], measures[j,]) <= p
                    assert p <= measures[i,]+measures[j,]
                    gi = g[i][i]+g[i][j]*h[j]/h[i]
                    gj = g[j][j]+g[j][i]*h[i]/h[j]
                    assert p*min(gi, gj) <= occ[i]+occ[j] <= p*max(gi, gj)
                    # Rebuild first-entrance probabilities by a 2x2 Green solve.
                    gi2 = [[g[v][w]*h[w]/h[v] for w in a] for v in a]
                    first = mv(inverse(list(map(list, zip(*gi2)))), [occ[v] for v in a])
                    assert min(first) >= 0 and sum(first) == p
                count += 1
    print(f"{side}^3 cube: {count} exact one- and two-site conditioned "
          f"bridge checks, killed diagonal at test site {g[center][center]}")


def quadratic_tilt(n):
    """Killed symmetric chain on a segment. Two subintervals are harmonic."""
    q = mat(n, lambda i, j: F(abs(i-j) == 1, 2))
    lap = mat(n, lambda i, j: (i == j)-q[i][j])
    g = inverse(lap)
    e = mv(lap, [1]*n)
    assert mv(g, e) == [1]*n
    middle = (n-1)//2
    f = [1+F(min(i, n-1-i), 3*middle) for i in range(n)]
    v = [x/y for x, y in zip(mv(lap, [x-1 for x in f]), f)]
    assert all(v[i] == 0 for i in range(n) if i not in (0, n-1, middle))
    lt = mat(n, lambda i, j: lap[i][j]-v[i]*(i == j))
    gv = inverse(lt)
    assert mv(gv, e) == f
    assert quadratic(gv, e) == quadratic(g, e)
    assert sum(v)+quadratic(gv, v) == 0
    assert sum(a*b*b for a, b in zip(v, f)) == quadratic(lap, [a-1 for a in f])
    # Check the transformed conductance form on several independent vectors.
    for k in range(n+2):
        w = [(i+1)**k for i in range(n)]
        diff = sum(q[i][j]*f[i]*f[j]*(w[i]-w[j])**2
                   for i, j in combinations(range(n), 2))
        kill = sum(e[i]*f[i]*w[i]**2 for i in range(n))
        assert diff+kill == quadratic(lt, [x*y for x, y in zip(f, w)])

    # Direct first-step mean and variance of integrated potential before killing.
    # A holding time at i has tilted mean 1/(1-v_i), jump weights q_ij/(1-v_i).
    vf = [x*y for x, y in zip(v, f)]
    row = mat(n, lambda i, j: q[i][j]*f[j]/((1-v[i])*f[i]))
    assert all(sum(row[i])+e[i]/((1-v[i])*f[i]) == 1 for i in range(n))
    kernel = inverse(mat(n, lambda i, j: (i == j)-row[i][j]))
    h = [x/(1-x) for x in v]
    mean = mv(kernel, h)
    second = mv(kernel, [2*x*y for x, y in zip(h, mean)])
    assert dot(e, mean) == dot(vf, f)
    assert dot(e, second) == 2*quadratic(gv, vf)

    # Independently compute marked Poisson masses avoiding a set by deletion.
    count = 0
    for k in (1, 2, 3):
        for a in combinations(range(n), k):
            b = [i for i in range(n) if i not in a]
            untouched = quadratic(inverse(sub(lt, b)), [e[i] for i in b])
            hit = quadratic(gv, e)-untouched
            assert hit == quadratic(inverse(sub(gv, a)), [f[i] for i in a])
            assert hit >= quadratic(inverse(sub(g, a)), [1]*len(a))
            count += 1
    print(f"n={n} harmonic tilt: {count} exact Schur capacity inequalities, "
          f"entropy per unit level {dot(e, mean)}, variance {dot(e, second)}")


def insertion():
    """Test prefix recovery on a cycle, with random lengths and several holes."""
    n = 8
    outside = {0, 3, 5}

    def options(x):
        return ((x+1) % n, (x-1) % n)

    def paths(w):
        if len(w) > 4 and w[-1] in outside:
            yield w
        elif len(w) < 10:
            for v in options(w[-1]):
                yield from paths(w+(v,))

    def stop(w):
        return next(i for i in range(4, len(w)) if w[i] in outside)

    def insert(w):
        new = [w[0]]
        positions = set()
        left = set(range(n))-set(w)

        def branch(v):
            for a in options(v):
                if a in left:
                    left.remove(a)
                    positions.add(len(new))
                    new.append(a)
                    branch(a)
                    positions.add(len(new))
                    new.append(v)

        for i, v in enumerate(w):
            if i:
                new.append(v)
            branch(v)
        assert set(new) == set(range(n))
        assert all(v in options(u) for u, v in zip(new, new[1:]))
        return tuple(new), tuple(sorted(positions))

    table = {}
    for w in paths((0,)):
        out, idx = insert(w)
        assert len(idx) == 2*(n-len(set(w)))
        for extension in product((-1, 1), repeat=3):
            full = list(out)
            for a in extension:
                full.append((full[-1]+a) % n)
            orig = tuple(v for i, v in enumerate(full) if i not in idx)
            assert orig[:stop(orig)+1] == w
        for other in table.get(idx, []):
            assert not (out == other[:len(out)] or other == out[:len(other)])
        table.setdefault(idx, []).append(out)
    print(f"Repair: {sum(map(len, table.values()))} stopped paths, "
          f"{len(table)} insertion-position sets, all prefixes recoverable")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    for side in (2, 3):
        cube(side)
    for n in (5, 9, 13):
        quadratic_tilt(n)
    insertion()
    print("PASS exact finite diagnostics only")
