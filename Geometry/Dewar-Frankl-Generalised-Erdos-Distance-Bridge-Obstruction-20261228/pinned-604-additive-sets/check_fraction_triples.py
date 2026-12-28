"""Exact finite checks for fraction-triples.md. Python 3.10+ standard library."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product
from math import gcd, lcm


if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def determinant(x, y):
    return x[0]*y[1] - x[1]*y[0]


def dot(x, y):
    return sum(a*b for a, b in zip(x, y, strict=True))


def primitive(v):
    g = gcd(*v)
    sign = next(a for a in v if a)
    if sign < 0:
        g = -g
    return tuple(x//g for x in v)


def directions(u, v):
    return sorted({primitive((i, j)) for i in range(-u, u+1)
                   for j in range(-v, v+1) if i or j})


def transform(m, row, u, v):
    assert determinant(m, row) == 1
    data = {}
    for x in directions(u, v):
        if dot(row, x) == 0:
            continue
        if dot(row, x) < 0:
            x = tuple(-a for a in x)
        p, q = dot(m, x), dot(row, x)
        assert gcd(p, q) == 1
        data[F(p, q)] = x
    return data


def signed_minors(X):
    return tuple(determinant(X[j], X[l]) for _, j, l in CYCLIC)


CYCLIC = ((0, 1, 2), (1, 2, 0), (2, 0, 1))


def inspect_profile(r, q, rows, data, row, lattice_checks):
    a, b = r.as_integer_ratio()
    c = b-a, -b, a
    g = tuple(gcd(x, y) for x, y in zip(q, c, strict=True))
    d = tuple(x//y for x, y in zip(c, g, strict=True))
    lcm_args = tuple(x//y for x, y in zip(q, g, strict=True))
    L = lcm(*lcm_args)
    s = tuple(L//x for x in lcm_args)
    assert all(gcd(s[i], s[j]) == 1 for i, j, _ in CYCLIC)
    k, rem = divmod(L, s[0]*s[1]*s[2])
    assert not rem and all(q[i] == k*g[i]*s[j]*s[l] for i, j, l in CYCLIC)
    C = tuple(x*y for x, y in zip(d, s, strict=True))
    assert gcd(*C) == 1 and all(dot(C, p) == 0 for p in rows)
    p = rows[0]
    X = [data[F(x, y)] for x, y in zip(p, q, strict=True)]
    assert all(dot(C, col) == 0 for col in zip(*X))
    minors = signed_minors(X)
    assert primitive(minors) == primitive(C) and gcd(*minors) % k == 0
    for i, j, l in CYCLIC:
        assert determinant(X[l], X[j]) % (k*s[i]*d[i]) == 0
        assert dot(row, X[j]) % (k*s[i]*g[j]) == 0
        index = k*s[i]*abs(d[i])*g[j]
        key = X[l], row, k*s[i]*abs(d[i]), k*s[i]*g[j]
        if index <= 12 and key not in lattice_checks:
            # Every congruence period divides the predicted lattice index.
            count = sum(determinant(X[l], z) % key[2] == 0 and dot(row, z) % key[3] == 0
                        for z in product(range(index), repeat=2))
            assert count == index
            lattice_checks.add(key)
    if len(rows) == 1:
        return "one"
    vectors = {primitive(tuple(x-y for x, y in zip(p, t, strict=True)))
               for t in rows[1:]}
    assert all(dot(C, v) == 0 for v in vectors)
    if len(vectors) > 1:
        return "plane"
    v = vectors.pop()
    if 0 in v:
        return "line with zero"
    dv = tuple(x*y for x, y in zip(d, v, strict=True))
    G = gcd(*dv)
    assert d[0]*d[1]*d[2] % G == 0
    assert all(z % (G//gcd(G, x)) == 0 for x, z in zip(d, v, strict=True))
    assert dot(dv, s) == 0
    return "line"


def test_grid(m, row, U, V, lattice_checks):
    data = transform(m, row, U, V)
    groups = defaultdict(list)
    ratios = Counter()
    for t in permutations(data, 3):
        p = tuple(x.numerator for x in t)
        q = tuple(x.denominator for x in t)
        X, Y, Z = [data[x] for x in t]
        r = F(determinant(X, Y)*q[2], determinant(X, Z)*q[1])
        assert r == (t[0]-t[1])/(t[0]-t[2])
        ratios[r] += 1
        groups[r, q].append(p)
    branches = Counter(inspect_profile(r, q, rows, data, row, lattice_checks)
                       for (r, q), rows in groups.items())
    print("box, pole row, images, triples, peak ratio count", (U, V), row,
          len(data), sum(ratios.values()), max(ratios.values()))
    print("denominator profiles", sorted(branches.items()))
    return branches


def test_plane_of_directions():
    # Two different admissible s in the same dyadic ranges for one direction v.
    c, v = (1, -2, 1), (1, 1, 1)
    plane = [(1, 5, 9), (1, 7, 13)]
    assert all(x.bit_length() == y.bit_length() for x, y in zip(*plane))
    for s in plane:
        q = tuple(s[j]*s[l] for _, j, l in CYCLIC)
        C = tuple(x*y for x, y in zip(c, s, strict=True))
        assert all(gcd(x, y) == 1 for x, y in zip(c, q, strict=True))
        assert dot(C, v) == 0 and dot(c, s) == 0
        rows = [p for p in product(range(-2, 3), repeat=3)
                if dot(C, p) == 0 and all(gcd(x, y) == 1
                                          for x, y in zip(q, p, strict=True))]
        assert len(rows) == 4 and all(primitive(p) == v for p in rows)
    projected = determinant(tuple(plane[0][::2]), tuple(plane[1][::2]))
    assert projected and projected % c[1] == 0
    print("two independent direction profiles, doubled projected area", plane, abs(projected))


def test_poles():
    # For an irrational pole use the denominator row (1, sqrt(2)).
    pts = directions(3, 3)
    seen = {}
    functions = set()
    for x, y, z in permutations(pts, 3):
        a, b = determinant(x, y), determinant(x, z)
        # The two linear forms in a variable row agree with (4) as a function.
        key = primitive((a*z[0], a*z[1], b*y[0], b*y[1]))
        assert key not in functions
        functions.add(key)
        # Compare both coefficients in Q(sqrt(2)) after rationalizing.
        den = b*(y[0]**2-2*y[1]**2)
        r = F(a*(z[0]*y[0]-2*z[1]*y[1]), den), F(a*determinant(y, z), den)
        assert r[1] and (r, y) not in seen
        seen[r, y] = x, z
    print("distinct projective functions, irrational-pole ratio and second input keys",
          len(functions), len(seen))


def test_strips():
    checks = 0
    points = directions(9, 9)
    # Matrix [3,4;-4,3]/5 multiplies the rotation by (-7+24i)/25.
    for p, q in points:
        def rotation(x, y):
            return F(x*x-y*y, x*x+y*y), F(-2*x*y, x*x+y*y)
        re, im = rotation(p, q)
        a, b = 3*p+4*q, -4*p+3*q
        r, i = rotation(a, b)
        assert (r, i) == ((-7*re-24*im)/25, (24*re-7*im)/25)
        for theta in (F(1, 3), F(1, 5), F(1, 7)):
            near = (1-r)**2+i*i <= 4*theta**2
            assert near == (b*b <= 25*theta**2*(p*p+q*q))
            checks += 1
    print("angular multiplier and strip membership checks", checks)


def test_exponents():
    for step in (F(0), F(1, 3), F(1)):
        m = 2-step
        U = F(7, 3)-step
        V = U+step-1
        B = F(11, 6)-7*step/12
        assert 2*U+V-step-3*m == 0
        assert U+V-step-2*m == F(-1, 3)
        assert 3*B-step-11*m/4 == 0
        assert 2*B-step-2*m == F(-1, 3)-step/6
        C = F(7, 3)-13*step/12
        D = F(5, 2)-step
        theta = step-1
        assert 3*C+theta-step-3*m == -step/4
        assert 3*C+3*theta/2-step-11*m/4 == 0
        assert 2*C+theta-step-2*m == F(-1, 3)-step/6
        assert 2*D+theta-step-2*m == 0
        assert 4*max(U, B, C, D)-2*m-9-step < 0
    print("critical uniform exponents, direct and transformed", U, B)


if __name__ == "__main__":
    lattices = set()
    branch_counts = Counter()
    for args in (((1, 0), (0, 1), 3, 5), ((1, 0), (2, 1), 3, 3),
                 ((3, 2), (4, 3), 3, 3)):
        branch_counts += test_grid(*args, lattices)
    assert len(branch_counts) == 4 and lattices
    print("direct lattice index checks", len(lattices))
    test_plane_of_directions()
    test_poles()
    test_strips()
    test_exponents()
