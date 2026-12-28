"""Exact diagnostics for cross-grids.md. No floating point coordinates."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


# Elements of Q(sqrt(2)) are pairs with rational entries.
def num(a, b=0):
    return F(a), F(b)


zero, one, root = num(0), num(1), num(0, 1)
halfroot = num(0, F(1, 2))
half = num(F(1, 2))


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def neg(a):
    return -a[0], -a[1]


def mul(a, b):
    return a[0]*b[0]+2*a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def div(a, b):
    t = b[0]**2-2*b[1]**2
    u, v = mul(a, (b[0], -b[1]))
    return u/t, v/t


def plus(x, y):
    return add(x[0], y[0]), add(x[1], y[1])


def minus(x, y):
    return add(x[0], neg(y[0])), add(x[1], neg(y[1]))


def vec(x):
    return num(x[0]), num(x[1])


def scale(c, x):
    return mul(c, x[0]), mul(c, x[1])


def dot(x, y):
    return add(mul(x[0], y[0]), mul(x[1], y[1]))


def apply(matrix, x):
    return dot(matrix[0], x), dot(matrix[1], x)


def inverse(matrix):
    (a, b), (c, d) = matrix
    det = add(mul(a, d), neg(mul(b, c)))
    return ((div(d, det), div(neg(b), det)),
            (div(neg(c), det), div(a, det)))


def det(u, v):
    return u[0]*v[1]-u[1]*v[0]


def solve(a, b, rhs):
    """Two columns in the coefficient basis 1,sqrt(2)."""
    return det(rhs, b)/det(a, b), det(a, rhs)/det(a, b)


def primitive(a, b):
    i = a.numerator*b.denominator
    j = b.numerator*a.denominator
    g = gcd(i, j)
    if i < 0 or (i == 0 and j < 0):
        g = -g
    return i//g, j//g


def normal(Ginv, q):
    Uq = apply(Ginv, vec(q))
    return scale(div(one, dot(vec(q), Uq)), Uq)


def is_special(Cinv, n):
    return all(entry[1] == 0 for entry in apply(Cinv, n))


def rank_three_solution(C, a, z, q, n):
    # Equation (9), already divided by D(u). At this fixed direction,
    # the field expansion gives four rational rows.
    rhs = minus(minus(z, a), scale(mul(num(2), dot(vec(q), z)), n))
    rows = [(C[i][0][j], C[i][1][j], -n[i][j], rhs[i][j])
            for i, j in product(range(2), repeat=2)]

    def minor(rows, cols):
        M = [[r[j] for j in cols] for r in rows]
        return sum(M[0][i]*det((M[1][(i+1) % 3], M[1][(i+2) % 3]),
                               (M[2][(i+1) % 3], M[2][(i+2) % 3]))
                   for i in range(3))

    for chosen in combinations(rows, 3):
        den = minor(chosen, [0, 1, 2])
        if den:
            return tuple(minor(chosen, [3 if i == j else j for j in range(3)])/den
                         for i in range(3))
    raise AssertionError("no three-row minor on a nonexceptional direction")


def test(name, G, C, E, a, b, formula=None, size=3):
    box = list(product(range(-size, size+1), repeat=2))
    Y = {v: plus(a, apply(C, vec(v))) for v in box}
    Z = {w: plus(b, apply(E, vec(w))) for w in box}
    Ginv, Cinv = inverse(G), inverse(C)
    assert (any(c[1] for row in C for c in row) or
            any(div(c, G[0][0])[1] for row in G for c in row))
    special = set()
    for u in box:
        if u == (0, 0):
            continue
        q = primitive(F(u[0]), F(u[1]))
        n = normal(Ginv, q)
        if is_special(Cinv, n):
            special.add(q)
    assert len(special) <= 2

    # Direct pin-by-pin radius comparison.
    solutions = defaultdict(list)
    arms = Counter()

    def length(x, y):
        d = minus(y, vec(x))
        return dot(d, apply(G, d))

    for x in box:
        by_radius = defaultdict(list)
        for w, z in Z.items():
            by_radius[length(x, z)].append(w)
        for v, y in Y.items():
            for w in by_radius[length(x, y)]:
                if y == Z[w]:
                    continue
                solutions[v, w].append(x)
                arms[x, v] += 1

    def norm(y):
        return dot(y, apply(G, y))

    y2 = {v: norm(y) for v, y in Y.items()}
    z2 = {w: norm(z) for w, z in Z.items()}
    stats = Counter()
    exceptional_hits = Counter()
    recovered = {}
    for v, w in product(box, repeat=2):
        y, z = Y[v], Z[w]
        if y == z:
            continue
        L, H = apply(G, minus(y, z)), mul(half, add(y2[v], neg(z2[w])))
        pins = solutions[v, w]
        if formula:
            # The identity must hold even outside the integer pin box.
            expected = formula(v, w)
            assert dot(L, vec(expected)) == H
        if det(*L):
            x = solve(*L, H)
            assert pins == ([x] if x in box else [])
            if formula:
                assert x == expected
            stats["rank two"] += len(pins)
            continue
        if not pins:
            continue
        q = primitive(L[0][0], L[1][0]) if L[0][0] or L[1][0] else (
            primitive(L[0][1], L[1][1]))
        n = normal(Ginv, q)
        r = dot(vec(q), plus(y, z))
        assert r[1] == 0 and r[0].denominator == 1
        assert pins == [x for x in box if 2*(x[0]*q[0]+x[1]*q[1]) == r[0]]
        reflected = plus(z, scale(add(r, neg(mul(num(2), dot(vec(q), z)))), n))
        assert reflected == y
        if is_special(Cinv, n):
            special.add(q)
            stats["special"] += len(pins)
            for x in pins:
                exceptional_hits[x, v] += 1
        else:
            answer = rank_three_solution(C, a, z, q, n)
            assert answer == (*v, r[0])
            assert (w, q) not in recovered
            recovered[w, q] = v
            stats["recovered"] += len(pins)
    assert len(special) <= 2
    if name == "common nonquadratic span":
        assert max(arms.values()) == 3  # Apart from the original target.
    assert max(exceptional_hits.values(), default=0) <= 2
    assert sum(stats.values()) == sum(arms.values())
    print(name, "special directions", sorted(special), "other-target triples",
          dict(sorted(stats.items())), "recovered (w, direction) pairs", len(recovered))
    return stats


def affine(v, w):
    return v[0]+w[0], v[1]+w[1]


def quadratic(v, w):
    return (F(v[0]+w[0], 2)+F(v[1]**2-w[1]**2, 4),
            -F((v[0]-w[0])*(v[1]+w[1]), 4))


def rational_isometries():
    # For G = ((a,b),(b,c)), L = J G has L^2 = -det(G) I.
    # Cayley parametrization U = (I+tL)/(I-tL).
    from math import lcm
    count = 0
    heights = set()
    pairs = 0
    for a, b, c in [(1, 0, 1), (1, 0, 2), (2, 1, 3), (3, 2, 4)]:
        D = a*c-b*b
        previous = []
        for s, t in product(range(-3, 4), range(1, 4)):
            if gcd(s, t) != 1:
                continue
            e = F(t*t-D*s*s, t*t+D*s*s)
            h = F(2*t*s, t*t+D*s*s)
            u, v, w, z = e-b*h, -c*h, a*h, e+b*h
            q = lcm(*(x.denominator for x in (u, v, w, z)))
            assert e*e+D*h*h == 1 and u*z-v*w == 1
            assert a*u*u+2*b*u*w+c*w*w == a
            assert a*v*v+2*b*v*z+c*z*z == c
            assert a*u*v+b*(u*z+v*w)+c*w*z == b
            assert (2*q*e).denominator == 1
            A, B, C, E = [int(q*x) for x in (u, v, w, z)]
            assert gcd(A, B, C, E) == 1
            for e0, h0, r in previous:
                gap = (e-e0)**2+D*(h-h0)**2
                assert gap*q*r >= 1 and (gap*q*r).denominator == 1
                pairs += 1
            previous.append((e, h, q))
            # All possible images of one residue square under qU mod q.
            images = Counter(((A*i+B*j) % q, (C*i+E*j) % q)
                             for i, j in product(range(q), repeat=2))
            assert len(images) == q and set(images.values()) == {q}
            count += 1
            heights.add(q)
    print("trace spacings", pairs)
    print("rational metric isometries", count, "lattice indices", sorted(heights))


if __name__ == "__main__":
    I = ((one, zero), (zero, one))
    O = (zero, zero)
    rootI = ((root, zero), (zero, root))
    partial = ((one, zero), (zero, root))
    other = ((root, zero), (zero, one))
    assert test("shared first step", I, partial, other, O, O)["rank two"]
    assert test("irrational scale", I, rootI, rootI, O, O)["recovered"]
    G = ((one, halfroot), (halfroot, one))
    C = ((one, neg(halfroot)), (neg(halfroot), one))
    assert test("skew metric", G, C, C, O, O)["special"]
    plus_map = ((half, neg(halfroot)), (halfroot, half))
    minus_map = ((half, halfroot), (neg(halfroot), half))
    assert test("affine identity", I, inverse(plus_map), inverse(minus_map),
                O, O, affine)["rank two"]
    C = ((one, zero), (zero, halfroot))
    assert test("quadratic identity", partial, C, C, (halfroot, zero),
                (neg(halfroot), zero), quadratic)["rank two"]
    test("common nonquadratic span", partial, I, I, O, O,
         lambda v, w: (F(v[0]+w[0], 2), F(v[1]+w[1], 2)))
    rational_isometries()
