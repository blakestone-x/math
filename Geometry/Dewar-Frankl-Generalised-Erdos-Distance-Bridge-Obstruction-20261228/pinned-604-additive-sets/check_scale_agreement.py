"""Exact tests for scale-agreement.md. Python 3.10+, standard library.

Verify recovery on the primal and dual paraboloids, then test circle
exceptions with both orientations and two different radii.
"""

from fractions import Fraction as Q
from itertools import combinations, product


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def scale(k, x):
    return tuple(k*t for t in x)


def norm(x):
    return dot(x, x)


def dist(x, y):
    return norm(sub(x, y))


def transpose(matrix):
    return tuple(zip(*matrix))


def mv(matrix, x):
    return tuple(dot(row, x) for row in matrix)


def mm(a, b):
    return tuple(mv(transpose(b), row) for row in a)


def reduce_rows(matrix):
    a = [list(map(Q, row)) for row in matrix]
    i = 0
    for j in range(len(a[0])):
        p = next((k for k in range(i, len(a)) if a[k][j]), None)
        if p is None:
            continue
        a[i], a[p] = a[p], a[i]
        a[i] = [x / a[i][j] for x in a[i]]
        for k in range(len(a)):
            if k != i and a[k][j]:
                a[k] = [x - a[k][j]*y for x, y in zip(a[k], a[i])]
        i += 1
    return tuple(tuple(row) for row in a[:i])


def rank(matrix):
    return len(reduce_rows(matrix))


def identity(n):
    return tuple(tuple(int(i == j) for j in range(n)) for i in range(n))


def inverse(a):
    n = len(a)
    rows = reduce_rows([(*x, *y) for x, y in zip(a, identity(n))])
    assert tuple(row[:n] for row in rows) == identity(n)
    return tuple(row[n:] for row in rows)


def lift(y):
    return (1, *y, norm(y))


def covector(x):
    a, b = x
    return norm(x), -2*a, -2*b, 1


def dual_quadric(row):
    g, u, v, b = row
    return 4*g*b - u*u - v*v


def eval9(x):
    u, v = x
    q = norm(x)
    return 1, u, v, u*u, u*v, v*v, q*u, q*v, q*q


def recover_map(anchors):
    # A triple contains the original point, its image and the multiplier.
    one = (1, 0, 0, 0)
    left = [one] + [covector(z) for _, z, _ in anchors]
    right = [one] + [scale(k, covector(x)) for x, _, k in anchors]
    return mm(inverse(left), right)


def dual_recovery(psi, x):
    r = mv(transpose(psi), covector(x))
    assert r[-1] and not dual_quadric(r)
    k = Q(1, r[-1])
    z = scale(-k / 2, r[1:3])
    assert scale(k, r) == covector(z)
    return z, k


def verify_maps(anchors, targets):
    for x, z, k in anchors:
        for y, w in targets:
            assert dot(covector(x), lift(y)) == dist(x, y)
            assert dist(z, w) == k*dist(x, y)
    phi, = {recover_map(triple) for triple in combinations(anchors, 3)
            if rank([covector(x)[1:] for x, _, _ in triple]) == 3}
    assert phi[0] == (1, 0, 0, 0)
    for y, w in targets:
        assert mv(phi, lift(y)) == lift(w)
    basis = next(t for t in combinations(targets, 4)
                 if rank([lift(y) for y, _ in t]) == 4)
    from_targets = mm(transpose([lift(w) for _, w in basis]),
                      inverse(transpose([lift(y) for y, _ in basis])))
    assert phi == from_targets
    psi = inverse(phi)
    for x, z, k in anchors:
        assert dual_recovery(psi, x) == (z, k)
        assert mv(transpose(phi), covector(z)) == scale(k, covector(x))
        row = [dist(x, y) for y, _ in basis]
        assert all(dist(z, w) == k*d for (_, w), d in zip(basis, row))
    return phi


def example_with_distinct_scales():
    # First take an ellipse and a diagonal transform M = diag(2,3).
    # Mz and y have the same distance as z and My on 3u^2+8v^2=3.
    # Invert the two configurations at corresponding points to vary k.
    def ellipse(t):
        return Q(8*t*t - 3, 8*t*t + 3), Q(6*t, 8*t*t + 3)

    def stretch(p):
        return 2*p[0], 3*p[1]

    def invert(p, o):
        return scale(Q(1, dist(p, o)), sub(p, o))

    p, q = (2, 0), (1, 0)
    anchors = []
    targets = []
    for t in range(10):
        a = ellipse(t)
        b = stretch(a)
        assert 3*a[0]**2 + 8*a[1]**2 == 3
        anchors.append((invert(b, p), invert(a, q), Q(dist(b, p), dist(a, q))))
        targets.append((invert(a, p), invert(b, q)))
    phi = verify_maps(anchors, targets)
    psi = inverse(phi)
    assert len({k for _, _, k in anchors}) == len(anchors)
    assert phi[1][-1] or phi[2][-1]
    r = rank([eval9(x) for x, _, _ in anchors])
    assert r < 9
    probe = [dual_quadric(mv(transpose(psi), covector(x)))
             for x in product(range(3), repeat=2)]
    assert any(probe)
    print("inverted ellipses,", len(anchors), "distinct scales, dual interpolation rank", r,
          "nonzero defects on", sum(bool(v) for v in probe), "grid probes")


def example_similarity():
    # A direct similarity. Its scaled covector identity extends to all x.
    def image(x):
        return add((2, -5), mv(((3, -4), (4, 3)), x))

    grid = list(product(range(3), repeat=2))
    nine = [eval9(x) for x in grid]
    assert rank(nine) == 9
    anchors = [(x, image(x), 25) for x in grid]
    targets = [(x, image(x)) for x in ((-1, 3), (2, 5), (-4, 6), (8, 0), (2, -1))]
    phi = verify_maps(anchors, targets)
    psi = inverse(phi)
    defect = [dual_quadric(mv(transpose(psi), covector(x))) for x in grid]
    assert mv(inverse(nine), defect) == (0,)*9
    # Both quadratic-column entries vanish and the linear part is conformal.
    assert phi[1][3] == phi[2][3] == 0
    linear = tuple(row[1:3] for row in phi[1:3])
    assert mm(transpose(linear), linear) == ((25, 0), (0, 25))
    for x in ((Q(-17, 5), Q(11, 8)), (10, -7)):
        assert dual_recovery(psi, x) == (image(x), 25)
        assert mv(phi, lift(x)) == lift(image(x))
    print("similarity, dual interpolation rank 9, multiplier 25, extra probes 2")


def unit(t):
    return Q(1-t*t, 1+t*t), Q(2*t, 1+t*t)


def complex_product(z, w):
    x, y = z
    a, b = w
    return x*a - y*b, x*b + y*a


def mobius(points, sign):
    # z' = h + A/(j(z)-j(o)), where j conjugates for sign +1.
    # Unknowns in order: j(o), h, B = A - h*j(o).
    matrix, rhs = [], []
    for (x, y), (a, b) in points:
        y = -sign*y
        matrix.extend([(a, -b, x, -y, 1, 0), (b, a, y, x, 0, 1)])
        rhs.extend(complex_product((a, b), (x, y)))
    u, v, c, d, e, f = mv(inverse(matrix), rhs)
    h, o = (c, d), (u, -sign*v)
    r, s = add((e, f), complex_product(h, (u, v)))
    linear = ((r, -sign*s), (s, sign*r))
    return h, o, linear


def circle_example(sign):
    o, h = (Q(-3), Q(2)), (Q(4), Q(1))
    mat = ((3, -4*sign), (4, 3*sign))
    kappa = 25
    assert mm(transpose(mat), mat) == ((kappa, 0), (0, kappa))
    off = [add(o, p) for p in ((2, 3), (4, 2), (-7, 2), (0, 1))]
    def inversion_image(x):
        v = sub(x, o)
        assert norm(v)
        return add(h, scale(Q(1, norm(v)), mv(mat, v)))

    images = [(x, inversion_image(x)) for x in off]
    for triple in combinations(images, 3):
        assert mobius(triple, sign) == (h, o, mat)
    radius_lists = []
    for radius in (Q(3), Q(7, 2)):
        r2 = radius**2
        s2 = kappa / (r2*r2)

        def similarity(y):
            return add(h, scale(1 / r2, mv(mat, sub(y, o))))

        circle = [add(o, scale(radius, unit(t))) for t in range(6)]
        assert rank([lift(y) for y in circle]) == 3
        assert all(dist(y, o) == r2 for y in circle)
        assert all(similarity(y) == inversion_image(y) for y in circle)
        inferred = {}
        for x in off + [o, add(o, (-radius, 0))]:
            q = dist(x, o)
            assert x not in circle
            # b = relative scale in the original plane. Its possible values
            # satisfy (b-1)(b*q-r^2)=0, including the pole and contact cases.
            roots = {Q(1)}
            if q:
                roots.add(r2 / q)
            for b in roots:
                x0 = add(o, scale(b, sub(x, o)))
                z = similarity(x0)
                k = s2*b
                assert (b-1)*(b*q-r2) == 0
                assert all(dist(z, similarity(y)) == k*dist(x, y) for y in circle)
                if b != 1:
                    assert z == inversion_image(x)
                    assert k == kappa / (q*r2)
                    inferred[x] = k
            if q == 0:
                assert roots == {1} and similarity(x) == h
            elif q == r2:
                assert roots == {1} and similarity(x) == inversion_image(x)
            else:
                assert len(roots) == 2 and similarity(x) != inversion_image(x)
        assert set(inferred) == set(off)
        assert {kappa / (k*dist(x, o)) for x, k in inferred.items()} == {r2}
        radius_lists.append(inferred)
    # With h, M and o fixed, the same anchor images work for another
    # radius only on changing the required squared-distance multipliers.
    first, second = radius_lists
    for x in off:
        assert first[x] != second[x]
        assert first[x] / second[x] == Q(49, 36)
    print("circle orientation", sign, "pole and contact verified, 4 inversions,",
          "squared radii 9 and 49/4, multiplier ratio 49/36")



def projector_check():
    from check_random_pins import comparisons, decode, equation
    from collections import defaultdict

    pts = list(product(range(6), repeat=2))
    seeds = {i: pts[i] for i in (4, 12, 24, 23, 22, 32, 34, 14)}
    triples = comparisons(pts)
    recovered, first, _, basis = decode(len(pts), triples, seeds)
    size = 3 * len(pts)
    gram = [defaultdict(int) for _ in range(size)]
    choices = defaultdict(list)
    for x, y, z in triples:
        choices[x, y].append(z)
        if x in seeds:
            row = equation(seeds[x], y, z)
            for a, u in row.items():
                for b, v in row.items():
                    gram[a][b] += u*v
    # Faddeev-LeVerrier coefficients of adj(t I + M^t M).
    # Stop at the lowest nonzero determinant coefficient.
    diag = 1
    mat = [[int(i == j) for j in range(size)] for i in range(size)]
    for step in range(1, size + 1):
        nxt = [[0]*size for _ in range(size)]
        for i, row in enumerate(gram):
            for k, value in row.items():
                if value:
                    nxt[i] = [a - value*b for a, b in zip(nxt[i], mat[k])]
        trace = -sum(row[i] for i, row in enumerate(nxt))
        if not trace:
            assert not any(any(row) for row in nxt)
            break
        diag, rem = divmod(trace, step)
        assert rem == 0 and diag > 0
        for i, row in enumerate(nxt):
            row[i] += diag
        mat = nxt
    assert step-1 == len(basis)
    assert all(dot(mat[i], mat[j]) == diag*mat[i][j]
               for i in range(size) for j in range(size))
    direct = {}
    for (x, y), ends in choices.items():
        if x in direct:
            continue
        cols = [[a-b for end in ends
                 for a, b in zip(mat[3*y+i], mat[3*end+i])] for i in range(3)]
        a, b, rhs = cols
        aa, ab, bb = dot(a, a), dot(a, b), dot(b, b)
        ac, bc = dot(a, rhs), dot(b, rhs)
        den = 2*(aa*bb - ab*ab)
        assert den > 0
        px, py = bb*ac - ab*bc, aa*bc - ab*ac
        if all(2*(px*u + py*v) == den*w for u, v, w in zip(a, b, rhs)):
            direct[x] = Q(px, den), Q(py, den)
            assert direct[x] == recovered[x] == pts[x]
    assert len(direct) == first == 35 and len(recovered) == len(pts)
    print("projector rank", size-len(basis), "direct", first, "total", len(recovered))


    # An anisotropic rectangle acquires extra ties in a square.
    # Check the agreement test with the worst denominator at every pin.
    from collections import Counter
    original = [(u, 10*v) for u, v in pts]
    extra = agree = 0
    for i in range(len(pts)):
        d = {j: dist(original[i], original[j]) for j in range(len(pts)) if j != i}
        e = {j: dist(pts[i], pts[j]) for j in d}
        for j, k in combinations(d, 2):
            if d[j] == d[k]:
                assert e[j] == e[k]
            elif e[j] == e[k]:
                extra += 1
        best = max(Counter(Q(e[j], d[j]) for j in d).values())
        assert best == max(sum(e[j]*d[k] == e[k]*d[j] for j in d) for k in d)
        agree += best
    assert extra and agree < len(pts)*(len(pts)-1)
    print("rectangle to square, new ties", extra, "max agreements", agree,
          "of", len(pts)*(len(pts)-1))


if __name__ == "__main__":
    example_with_distinct_scales()
    example_similarity()
    circle_example(1)
    circle_example(-1)
    projector_check()
