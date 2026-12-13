"""Exact Gaussian-integer diagnostics, with no numerical rank decisions."""
from collections import defaultdict
from itertools import combinations, permutations, product

Z, O, I = (0, 0), (1, 0), (0, 1)
n = range(4)
edges = list(combinations(n, 2))
arrows = list(permutations(n, 2))


def plus(a, b):
    return a[0]+b[0], a[1]+b[1]


def scale(k, a):
    return k*a[0], k*a[1]


def minus(a, b):
    return plus(a, scale(-1, b))


def mul(a, b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def bar(a):
    return a[0], -a[1]


def norm(a):
    return mul(a, bar(a))[0]


def times(c, v):
    return tuple(mul(c, a) for a in v)


def add(*vs):
    return tuple((sum(a for a, b in row), sum(b for a, b in row))
                 for row in zip(*vs))


def dot(a, b):
    v = Z
    for x, y in zip(a, b):
        v = plus(v, mul(bar(x), y))
    return v


def J(a):
    u, v, w, x = map(bar, a)
    return scale(-1, v), u, scale(-1, x), w


def wedge(a, b):
    return tuple(minus(mul(a[i], b[j]), mul(a[j], b[i])) for i, j in edges)


B = [tuple(O if i == j else Z for i in n) for j in n]
E = [wedge(B[i], B[j]) for i, j in edges]
Omega = add(E[0], E[5])
tau_basis = [wedge(J(B[i]), J(B[j])) for i, j in edges]


def tau(w):
    return add(*(times(bar(a), v) for a, v in zip(w, tau_basis)))


def Q(a, b):
    return dot(tau(a), b)


def exterior(a, b):
    # Ordered wedge pair signs for 12,13,14,23,24,34 and complements.
    g = Z
    for x, y, sign in zip(a, b[::-1], (1, -1, 1, 1, -1, 1)):
        g = plus(g, scale(sign, mul(x, y)))
    return g


def rank(rows):
    pool = [v for v in rows if any(a != Z for a in v)]
    if not pool:
        return 0
    b = pool.pop()
    i = next(i for i, a in enumerate(b) if a != Z)
    return 1+rank([add(times(b[i], v), times(scale(-1, v[i]), b))
                   for v in pool])


def charge(i, j):
    return tuple(int(k == i)-int(k == j) for k in n)


def combine(x, y):
    return tuple(a+b for a, b in zip(x, y))


def check_geometry():
    assert tau(Omega) == Omega
    V = [add(E[0], times((-1, 0), E[5])), *E[1:5]]
    assert rank(V) == 5
    for v in V:
        assert dot(Omega, v) == Z and tau(tau(v)) == v
        assert tau(times(I, v)) == times(bar(I), tau(v))
        for w in V:
            assert Q(v, w) == scale(-1, exterior(v, w))
    sums = defaultdict(set)
    for a, b in product(arrows, repeat=2):
        sums[combine(charge(*a), charge(*b))].add(tuple(sorted((a, b))))
    for i, j, k, l in permutations(n):
        def pairs(a, b):
            return sums[combine(charge(*a), charge(*b))]

        def pair(a, b):
            return tuple(sorted((a, b)))

        assert pairs((i, j), (i, j)) == {pair((i, j), (i, j))}
        assert pairs((i, j), (i, k)) == {pair((i, j), (i, k))}
        assert pairs((i, j), (k, l)) == {pair((i, j), (k, l)),
                                        pair((i, l), (k, j))}
        assert pairs((i, j), (j, k)) == {pair((i, j), (j, k)),
                                        pair((i, l), (l, k))}
    print("primitive pairing table and all directed charges: passed")


def check_matching():
    # Independent expansions of the four signed equations at test values.
    e13, e14, e23, e24 = E[1:5]
    for h in product((Z, O, I), repeat=4):
        x, y, z, w = h
        a, b, c, d = (2, 1), (1, -2), (0, 3), (-2, 0)
        A12 = add(times(x, e13), times(y, e14))
        A34 = add(times(z, e13), times(w, e23))
        A13, A14 = times(a, e14), times(b, e13)
        A23, A24 = times(c, e24), times(d, e23)
        q = (plus(Q(A12, A34), Q(A14, tau(A23))),
             plus(Q(A12, tau(A34)), Q(A13, tau(A24))),
             plus(Q(A12, A24), Q(A13, A34)),
             plus(Q(A12, A23), Q(A14, tau(A34))))
        assert q == (scale(-1, mul(y, w)), mul(x, bar(z)),
                     scale(-1, plus(mul(y, d), mul(a, w))),
                     plus(mul(x, c), mul(b, bar(z))))
        assert all(v == Z for v in q) == all(v == Z for v in h)
    print("exceptional matching: 81 signed equation checks passed")


def example(name, rows, t, moduli, phases):
    # s_i here scaled by 25. H and K consequently scaled by 25^2.
    S = [tuple(scale(x, p) for x in row) for row, p in zip(rows, phases)]
    R = 25**2 * sum(x*x for x in t)
    assert all(dot(S[i], S[j]) == scale(25**2 * (i == j), O)
               for i, j in product(n, repeat=2))
    K = {(i, j): dot(S[i], J(S[j])) for i, j in product(n, repeat=2)}
    for (i, j), r in zip(edges, (*moduli, *moduli[::-1])):
        assert norm(K[i, j]) == (25*r)**2 < 25**4
        assert K[j, i] == scale(-1, K[i, j])
    H = {(i, j): wedge(S[i], J(S[j])) for i, j in product(n, repeat=2)}
    mean = add(*(times((2*t[i]**2, 0), H[i, i]) for i in n))
    assert mean == times((R, 0), Omega)
    for i, j in arrows:
        assert H[j, i] == tau(H[i, j])
        assert dot(Omega, H[i, j]) == Z
        for k, l in arrows:
            rhs = plus((25**4 * (j == k and i == l), 0),
                       mul(bar(K[i, k]), K[j, l]))
            assert Q(H[i, j], H[k, l]) == rhs
    T = {charge(i, j): times((t[i]*t[j], 0), H[i, j]) for i, j in arrows}
    assert len(T) == 12 and all(dot(v, v)[0] > 0 for v in T.values())
    assert rank(list(T.values())) == 5
    coeff = defaultdict(lambda: Z)
    for (p, a), (q, b) in product(T.items(), repeat=2):
        key = combine(p, q)
        coeff[key] = plus(coeff[key], scale(2, Q(a, b)))
    assert {p: a for p, a in coeff.items() if a != Z} == {(0, 0, 0, 0): (R*R, 0)}
    print(name, "weights", t, "phased", phases != (O,)*4,
          "12 nonzero modes, zero mean, rank five, unit after scaling")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    check_geometry()
    check_matching()
    for phases in ((O,)*4, (O, I, (-1, 0), bar(I))):
        example("complete",
                [(25, 0, 0, 0), (0, 15, 20, 0), (0, -12, 9, 20), (0, -16, 12, -15)],
                (1, 1, 1, 1), (15, 12, 16), phases)
        example("cycle",
                [(25, 0, 0, 0), (0, 0, 15, 20), (0, 15, -16, 12), (0, 20, 12, -9)],
                (2, 2, 3, 3), (0, 15, 20), phases)
