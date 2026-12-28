"""Exact checks of mixed-arms.md. Python 3.10+, no dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, permutations, product


def norm(p, q):
    # Coordinates in a triangular lattice.
    x, y = p[0]-q[0], p[1]-q[1]
    return x*x + x*y + y*y


def mean(A):
    return sum(A.values(), Q()) / len(A)


def gram(omega, classes, pairs, n):
    d = {r: Counter() for r in classes}
    for r, edges in classes.items():
        for x, y in edges:
            d[r][x] += omega[x, y]
        assert sum(d[r].values()) == len(edges)
    D = {(x, y): sum(row[x]*row[y] for row in d.values())/n
         for x, y in pairs}
    assert mean(D) == Q(sum(len(E)**2 for E in classes.values()), n**3)
    return d, D


def core_data(n, distances, h, attachments):
    families = defaultdict(list)
    for f in permutations(range(n), h):
        record = tuple(distances[a, b] for a, b in combinations(f, 2))
        families[record].append(f)
    B = defaultdict(Counter)
    for r, family in families.items():
        for f in family:
            for i in range(2):
                B[r, i][f[attachments[i]], f[attachments[2]]] += 1
    return families, B


def transfer(n, h, B, base, pairs):
    operator = defaultdict(Counter)
    for matrix in B.values():
        for ((x, y), a), ((u, z), b) in product(matrix.items(), repeat=2):
            operator[x, u][y, z] += Q(a*b, 2*n**(h-1))
    row = max(sum(operator[p].values()) for p in pairs)
    col = max(sum(A[t] for A in operator.values()) for t in pairs)
    Z = {p: sum((a*base[t] for t, a in operator[p].items()), Q())
         for p in pairs}
    assert all(Z[x, y] == Z[y, x] for x, y in pairs)
    assert max(Z.values()) <= row*max(base.values())
    assert sum(z*z for z in Z.values()) <= row*col*sum(d*d for d in base.values())
    return Z, row, col


def determinants(A, n):
    # Exact Schur complements with zero-diagonal rows handled separately.
    M = [[Q(A[i, j]) for j in range(n)] for i in range(n)]
    for i in range(n):
        diag = M[i][i]
        assert diag >= 0
        if not diag:
            assert all(M[i][j] == 0 for j in range(i, n))
            continue
        for j in range(i+1, n):
            for k in range(i+1, n):
                M[j][k] -= M[j][i]*M[i][k]/diag


def moments(u, Z, classes, pairs, n, stationary):
    d, D = gram(u, classes, pairs, n)
    K = {p: D[p]*Z[p] for p in pairs}
    F = mean({p: D[p]*K[p] for p in pairs})
    q = mean(D)
    H = mean({p: Z[p]**2 for p in pairs})
    assert mean(K)**3 <= F*H*q
    assert mean({p: K[p]**2 for p in pairs}) <= max(Z.values())*F
    determinants(K, n)
    form = Q()
    for r, edges in classes.items():
        g = {x: sum(K[x, y]*d[r][y] for y in range(n))/len(edges)
             for x in range(n)}
        for x, y in edges:
            if stationary:
                assert g[x] == g[y]
            if x > y:
                continue
            def value(delta):
                shifted = u.copy()
                shifted[x, y] -= delta
                shifted[y, x] += delta
                _, current = gram(shifted, classes, pairs, n)
                return mean({p: current[p]**2 * Z[p] for p in pairs})
            # Centered fourth-order difference is exact for this quartic.
            step = Q(1, 16)
            deriv = (value(-2*step)-8*value(-step)+8*value(step)-value(2*step))/(12*step)
            assert deriv == Q(4*len(edges), n**3)*(g[y]-g[x])
        form += sum(u[x, y]*u[a, b]*K[x, a]*K[y, b]
                    for (x, y), (a, b) in product(edges, repeat=2))/n**3
    if stationary:
        assert F**2/q <= form
    return D, F


def sample(points, stationary):
    n = len(points)
    pairs = list(product(range(n), repeat=2))
    radii = {(x, y): norm(points[x], points[y]) for x, y in pairs}
    classes = defaultdict(list)
    for p in pairs:
        if radii[p]:
            classes[radii[p]].append(p)
    v = {p: Q(1) for p in pairs}
    u = v.copy()
    if not stationary:
        for i, j in combinations(range(n), 2):
            u[i, j] = Q(1 + (3*i+j) % 7, 4)
            u[j, i] = 2 - u[i, j]
            v[i, j] = Q(1 + (i+2*j) % 7, 4)
            v[j, i] = 2 - v[i, j]
        assert u != v
    base, _ = moments(v, {p: Q(1) for p in pairs}, classes, pairs, n, stationary)
    for h, attachments in [(1,(0,0,0)), (3,(1,1,1)), (3,(0,0,1)),
                           (3,(0,2,2)), (3,(0,1,2))]:
        families, B = core_data(n, radii, h, attachments)
        Z, row, col = transfer(n, h, B, base, pairs)
        determinants(Z, n)
        D, F = moments(u, Z, classes, pairs, n, stationary)
        actual, upper = Q(), Q()
        for group in families.values():
            for f, g in product(group, repeat=2):
                a, b, c = [(f[k], g[k]) for k in attachments]
                actual += D[a]*D[b]*base[c]
                upper += (D[a]**2 + D[b]**2)*base[c]/2
        assert actual <= upper == n**(h+1)*F
        for A in (u, v):
            for bits in product(range(2), repeat=n):
                assert sum(A[p] for p in pairs if bits[p[0]] and bits[p[1]]
                           and p[0] != p[1]) == sum(bits)*(sum(bits)-1)
        print("symmetric" if stationary else "different", h,
              "".join(map(str, attachments)), row, col, F, actual/upper)


def margins():
    assert Q(3, 7)*Q(55, 18) + Q(2, 7)*Q(2, 3) == Q(3, 2)
    for eps in (Q(1), Q(1, 3), Q(1, 10**10)):
        xi = eps/100
        r = Q(55, 18)-eps/2
        h = Q(2, 3) + 4*xi/3
        exponents = (1 + xi + h/2, r+xi-2, (3*r+2*h+8*xi)/7, xi/2)
        assert exponents[2] == Q(3, 2) - 3*eps/14 + 32*xi/21
        assert max(exponents) < Q(3, 2)
    assert 4*2 - 30 <= -20 and 2*2 + 2 - 50 == -44
    assert 4*5-20 <= 0 and 4*4-44 <= 0


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    print("orientations core attachments max-row max-column F actual/upper")
    sample([(1,0), (0,1), (-1,1), (-1,0), (0,-1), (1,-1)], True)
    sample([(0,0), (1,0), (0,1), (1,1), (2,0), (3,2), (1,3)], False)
    margins()
    print("Exact derivatives, stationary comparisons, PSD, core pairings and margins passed.")
