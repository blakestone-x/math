"""Exact finite diagnostics for Surface-cover-times.tex. Python 3.10+, stdlib only.

Run with assertions. These tests do not verify asymptotic, stochastic
domination, uniformization, or infinite-dimensional analytic claims.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import lcm
from random import Random


def psd_rank(matrix):
    """Exact symmetric elimination by scaled Schur complements, allowing nullity."""
    d = lcm(*(x.denominator for row in matrix for x in row))
    a = [[int(x*d) for x in row] for row in matrix]
    n = len(a)
    assert all(a[i][j] == a[j][i] for i in range(n) for j in range(i))
    previous = 1
    rank = 0
    for i in range(n):
        pivot = a[i][i]
        assert pivot >= 0, (i, pivot)
        if not pivot:
            assert not any(a[i][i:]), ("zero diagonal with nonzero row", i)
            continue
        rank += 1
        for j in range(i+1, n):
            for k in range(j, n):
                z, rem = divmod(pivot*a[j][k] - a[i][j]*a[i][k], previous)
                assert not rem
                a[j][k] = a[k][j] = z
        previous = pivot
    return rank


def add_square(a, terms, factor):
    for i, x in terms:
        for j, y in terms:
            a[i, j] += factor*x*y


def tile(d, k, m):
    """Check the full P1 finite element quadratic form on a subdivided tile.

    Coordinates are (x,y/kappa). Vertices at the seam have the same
    variable but are still separate occurrences within each triangle.
    """
    kappa2 = {3: F(1, 3), 4: F(1), 6: F(3)}[d]
    a = defaultdict(F)
    index = {}
    boundary = []
    cells = 0
    for t in range(k):
        def vertex(i, j):
            assert i >= 0 and j >= 0 and i+j <= m
            if i == j == 0:
                key = ("apex",)
            elif i == 0:
                key = ("leg", (t+1) % k, j)
            elif j == 0:
                key = ("leg", t, i)
            else:
                key = ("sector", t, i, j)
            # Base endpoints are (-1/2,0) and (1/2,0). Apex is (0,1/2).
            return index.setdefault(key, len(index)), F(j-i, 2*m), F(m-i-j, 2*m)

        def triangle(points):
            nonlocal cells
            cells += 1
            ids, x, y = zip(*(vertex(*point) for point in points))
            det = (x[1]-x[0])*(y[2]-y[0]) - (x[2]-x[0])*(y[1]-y[0])
            assert abs(det) == F(1, 2*m*m)
            gx = [(ids[i], (y[(i+1) % 3] - y[(i+2) % 3])/det) for i in range(3)]
            gy = [(ids[i], (x[(i+2) % 3] - x[(i+1) % 3])/det) for i in range(3)]
            # Half of kappa times the physical Dirichlet integral.
            add_square(a, gx, kappa2*abs(det)/4)
            add_square(a, gy, abs(det)/4)

        for i in range(m):
            for j in range(m-i):
                triangle([(i, j), (i+1, j), (i, j+1)])
                if i+j+2 <= m:
                    triangle([(i+1, j), (i+1, j+1), (i, j+1)])
        side = [(vertex(i, m-i)[0], F(1 if i in (0, m) else 2, 2*m))
                for i in range(m+1)]
        assert sum(x for _, x in side) == 1
        add_square(a, side, -1)
        boundary.extend(side)
    add_square(a, boundary, F(1, k))
    n = len(index)
    assert n == 1+k*m*(m+1)//2 and cells == k*m*m
    mat = [[a[i, j] for j in range(n)] for i in range(n)]
    assert all(sum(row) == 0 for row in mat)
    rank = psd_rank(mat)
    assert n-rank == (3 if d == k else 1), (d, k, m, rank)
    # For k=d the proposed constant cannot be decreased on this mesh.
    return n, rank


def solve(a, rhs):
    """Exact Gaussian elimination with multiple right-hand sides."""
    n = len(a)
    rows = [list(map(F, left+right)) for left, right in zip(a, rhs)]
    for i in range(n):
        b = next(j for j in range(i, n) if rows[j][i])
        rows[b], rows[i] = rows[i], rows[b]
        rows[i] = [v/rows[i][i] for v in rows[i]]
        for j in range(n):
            if j != i and rows[j][i]:
                q = rows[j][i]
                rows[j] = [x-q*y for x, y in zip(rows[j], rows[i])]
    return [r[n:] for r in rows]


def neighbors(d, v):
    """Cyclic orders in the infinite lattices, before reduction modulo side."""
    i, j, a = v
    if d == 3:
        sign = 1-2*a
        moves = [(0, 0), (sign, 0), (0, sign)]
    elif d == 4:
        moves = [(1, 0), (0, 1), (-1, 0), (0, -1)]
    else:
        assert d == 6
        moves = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]
    return [(i+x, j+y, 1-a if d == 3 else a) for x, y in moves]


def wrap(v, side):
    i, j, a = v
    return i % side, j % side, a


def vertices(d, side):
    return product(range(side), range(side), range(2 if d == 3 else 1))


def chosen(d, v, w, period):
    x, y, a = wrap(v, period)
    u, b, c = wrap(w, period)
    if d == 3:
        return (x, y) == (u, b) and (x, y) in ((0, 0), (1, 1)) and a != c
    return x == u == 0 and 0 in (y, b) and b != y


def psd2(a):
    assert a[0][1] == a[1][0]
    assert min(a[0][0], a[1][1]) >= 0 and det2(a) >= 0


def det2(a):
    return a[0][0]*a[1][1]-a[0][1]*a[1][0]


def cell_matrix(d, side, split):
    """Solve the two real cell problems independently using rational weights."""
    index = {v: i for i, v in enumerate(vertices(d, side))}
    n = len(index)
    lap = [[F(0)]*n for _ in range(n)]
    rhs = [[F(0)]*2 for _ in range(n)]
    edges = []
    selected = 0
    for v, i in index.items():
        for w in neighbors(d, v):
            j = index[wrap(w, side)]
            shift = [w[k]//side for k in range(2)]
            c = F(1, 2) if split and chosen(d, v, w, side) else F(1)
            selected += c < 1
            lap[i][i] += c
            lap[i][j] -= c
            for a in range(2):
                rhs[i][a] += c*shift[a]
            edges.append((i, j, c, shift))
    assert selected == 4*int(split)
    h = [[F(0), F(0)]] + solve([row[1:] for row in lap[1:]], rhs[1:])
    mat = [[F(0)]*2 for _ in range(2)]
    div = [[F(0)]*2 for _ in range(n)]
    for i, j, c, z in edges:
        dx = [z[k]+h[j][k]-h[i][k] for k in range(2)]
        for a in range(2):
            div[i][a] += c*dx[a]
            for b in range(2):
                mat[a][b] += c*dx[a]*dx[b]/2
    assert not any(any(row) for row in div)
    assert det2(mat) > 0
    return mat


def check_cells():
    for d in (3, 4, 6):
        for p in (4, 6):
            u = cell_matrix(d, p, False)
            v = cell_matrix(d, p, True)
            expected = {3: [[F(2, 3), F(-1, 3)], [F(-1, 3), F(2, 3)]],
                        4: [[1, 0], [0, 1]], 6: [[2, -1], [-1, 2]]}
            assert u == expected[d]
            psd2([[u[i][j]-v[i][j] for j in range(2)] for i in range(2)])
            psd2([[v[i][j]-u[i][j]+F(2*(i == j), p*p)
                   for j in range(2)] for i in range(2)])
            print(f"cell d={d} P={p}  det K={det2(u)}  det K_P={det2(v)}")


def faces(rot):
    """Trace every oriented dart, check simplicity, reversal and connectivity."""
    darts = {(v, w) for v, adj in rot.items() for w in adj}
    assert len(darts) == sum(map(len, rot.values()))
    assert all(v != w and (w, v) in darts for v, w in darts)
    seen = {next(iter(rot))}
    todo = list(seen)
    while todo:
        for y in rot[todo.pop()]:
            if y not in seen:
                seen.add(y)
                todo.append(y)
    assert len(seen) == len(rot)
    count = Counter()
    n, m = len(rot), len(darts)//2
    for start in tuple(darts):
        if start not in darts:
            continue
        v, w = start
        length = 0
        while True:
            darts.remove((v, w))
            adj = rot[w]
            v, w = w, adj[adj.index(v)-1]
            length += 1
            if (v, w) == start:
                break
        count[length] += 1
    defect = 2-(n-m+sum(count.values()))
    assert defect >= 0 and defect % 2 == 0
    return defect//2, count


def torus(d, q):
    return {v: [wrap(w, q) for w in neighbors(d, v)] for v in vertices(d, q)}


def pillow(d, q, p):
    assert q % p == p % 2 == 0 and p >= 4

    def inv(v):
        x, y, a = v
        return wrap((1-x, 1-y, 1-a) if d == 3 else (-x, -y, a), q)

    def label(v):
        return min(v, inv(v))

    base = torus(d, q)
    h, sizes = faces(base)
    face_len = {3: 6, 4: 4, 6: 3}[d]
    assert h == 1 and set(sizes) == {face_len}
    quotient = {}
    multiplicities = Counter()
    split = set()
    for x, adj in base.items():
        assert inv(inv(x)) == x
        image = list(map(inv, adj))
        assert any(image == base[inv(x)][i:]+base[inv(x)][:i] for i in range(d))
        for y in adj:
            assert label(x) != label(y)
            edge = tuple(sorted([label(x), label(y)]))
            multiplicities[edge] += 1
            if chosen(d, x, y, p):
                assert chosen(d, inv(x), inv(y), p)
                split.add(edge)
        if label(x) == x:
            quotient[x] = list(dict.fromkeys(map(label, adj)))
    assert set(multiplicities.values()) == {4}  # two directions and two lifts
    assert len(split) == (q//p)**2
    assert faces(quotient)[0] == 0
    fixed = 0 if d == 3 else 4
    assert 2*len(quotient) == len(base)+fixed
    assert sum(len(a) < d for a in quotient.values()) == fixed
    for j, (x, y) in enumerate(sorted(split)):
        z = ("mid", j)
        quotient[x][quotient[x].index(y)] = z
        quotient[y][quotient[y].index(x)] = z
        quotient[z] = [x, y]
        last = z
        for step in range(1+j % 5):
            w = ("leaf", j, step)
            quotient[last].append(w)
            quotient[w] = [last]
            last = w
    assert faces(quotient)[0] == 0
    assert max(map(len, quotient.values())) == d
    assert sum(map(len, quotient.values()))//2-len(quotient) == len(base)*d//4-(len(base)+fixed)//2


def lifted(d, q, sigmas):
    """Independently trace every lifted face and compare its genus to the cut bound."""
    s = len(sigmas[0])
    p = len(sigmas)
    inverse = [[pi.index(t) for t in range(s)] for pi in sigmas]

    def route(x, y, sheet):
        if x[0] == q-1 and y[0] == 0:
            return sigmas[x[1]*p//q][sheet]
        if x[0] == 0 and y[0] == q-1:
            return inverse[y[1]*p//q][sheet]
        return sheet

    base = torus(d, q)
    lifted_rot = {(x, t): [(y, route(x, y, t)) for y in adj]
                  for x, adj in base.items() for t in range(s)}
    h, counts = faces(lifted_rot)
    face_len = {3: 6, 4: 4, 6: 3}[d]
    assert all(k % face_len == 0 for k in counts)
    # In these lattices each change of permutation affects one seam face.
    deficit = 0
    for a, b in zip(sigmas, sigmas[1:]+sigmas[:1]):
        monodromy = [b.index(a[t]) for t in range(s)]
        seen = set()
        for t in range(s):
            if t in seen:
                continue
            j = t
            while j not in seen:
                seen.add(j)
                j = monodromy[j]
                deficit += j != t
    assert 2*(h-1) == deficit and deficit <= p*(s-1)
    return h


def check_lifts():
    total = 0
    # Exhaust all pairs of permutations through 4 sheets, keeping transitive pairs.
    for s in range(1, 5):
        for pair in product(permutations(range(s)), repeat=2):
            orbit = {0}
            for _ in range(s):
                orbit |= {pi[t] for pi in pair for t in orbit}
            if len(orbit) != s:
                continue
            for d in (3, 4, 6):
                lifted(d, 6, pair)
                total += 1
    print(f"two intervals: {total} connected lifted cellulations, all transitive pairs s<=4")
    rng = Random(289702)
    for s in (3, 6, 11):
        sigmas = [rng.sample(range(s), s) for _ in range(24)]
        for k in range(1, s//2+1):
            for a in combinations(range(s), k):
                outside = {pi[t] for pi in sigmas for t in a}-set(a)
                assert 2*len(outside) >= k
        genera = [lifted(d, 32, sigmas) for d in (3, 4, 6)]
        print(f"24 intervals: s={s}, all small sets expand, genera d=3,4,6 {genera}")
    # The union-bound bracket at u/s=1/2 is 2 e sqrt(4 e) (3/4)^24.
    assert 16*27*F(3, 4)**48 < F(1, 20)**2  # using e < 3


def check_clocks():
    """Compute hit-local-time Laplace transforms from first-step equations.

    Test every ordered pair in all connected simple graphs on up to four
    vertices, once with unit conductances and once with variable weights.
    """
    total = 0
    for n in range(2, 5):
        edges = list(combinations(range(n), 2))
        for mask in range(1 << len(edges)):
            present = [(a, b) for i, (a, b) in enumerate(edges) if mask & (1 << i)]
            component = {0}
            for _ in range(n):
                for a, b in present:
                    if a in component or b in component:
                        component.update((a, b))
            if len(component) < n:
                continue
            for weighted in (False, True):
                lap = [[F(0)]*n for _ in range(n)]
                for a, b in present:
                    c = F(a+2, b+3) if weighted else F(1)
                    lap[a][a] += c
                    lap[b][b] += c
                    lap[a][b] -= c
                    lap[b][a] -= c
                for source, target in permutations(range(n), 2):
                    keep = [i for i in range(n) if i != target]
                    i = keep.index(source)
                    sub = [[lap[x][y] for y in keep] for x in keep]
                    inj = [[int(y == source)] for y in keep]
                    r = solve(sub, inj)[i][0]  # unit-current resistance
                    assert r > 0
                    for z in (F(1, 7), F(3), F(19, 2)):
                        # At the source the transform of one holding time
                        # in the normalized clock is c_source/(c_source+z).
                        killed = [row[:] for row in sub]
                        killed[i][i] += z
                        rhs = [[-lap[x][target]] for x in keep]
                        assert solve(killed, rhs)[i][0] == 1/(1+r*z)
                        total += 1
    print(f"local time: {total} rational first-step Laplace transform checks")


def check_forest():
    """Enumerate all independent successes on small, irregular prefix trees."""
    ncases = 0
    for keep in range(1, 1 << 5):
        leaves = [x for i, x in enumerate(((0, 0, 0), (0, 0, 1), (0, 1, 1),
                                         (1, 0, 0), (2, 1, 1))) if keep & (1 << i)]
        nodes = sorted({x[:j] for x in leaves for j in (1, 2, 3)})
        masks = [sum(1 << nodes.index(x[:j]) for j in (1, 2, 3)) for x in leaves]
        weights = Counter()
        for mask in range(1 << len(nodes)):
            wins = sum((mask & m) == m for m in masks)
            weights[mask.bit_count(), wins] += 1
        counts = Counter(sum(x[:j] == y[:j] for j in (1, 2, 3))
                         for x, y in product(leaves, repeat=2))
        for p in (F(1, 3), F(3, 4)):
            second = sum(c*wins**2*p**a*(1-p)**(len(nodes)-a)
                         for (a, wins), c in weights.items())
            ratio = second / (len(leaves)*p**3)**2
            assert ratio == sum(c*p**(-j) for j, c in counts.items())/len(leaves)**2
            ncases += 1
    print(f"Gaussian comparison forest: {ncases} exact Bernoulli second-moment checks")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    for d in (3, 4, 6):
        results = [tile(d, k, m) for k in range(1, d+1) for m in (1, 2, 3, 4, 6)]
        print(f"tile d={d}: {len(results)} full rational PSD tests, "
              f"max dimension {max(n for n, _ in results)}, "
              "nullity 3 for k=d and 1 for k<d")
    check_cells()
    for d in (3, 4, 6):
        for p in (4, 6, 8):
            for q in (p, 2*p, 3*p):
                pillow(d, q, p)
    print("27 simple sphere quotients checked before and after subdivisions and paths")
    check_lifts()
    check_clocks()
    check_forest()
    print("PASS finite diagnostics only")
