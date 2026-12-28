"""Exact counts for affine-translates.md, Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm

if not __debug__:
    raise RuntimeError("Enable assertions")


def det(A):
    return A[0][0]*A[1][1]-A[1][0]*A[0][1]


def action(A, v):
    return tuple(a*v[0]+b*v[1] for a, b in A)


def plus(x, y):
    return x[0]+y[0], x[1]+y[1]


def scale(t, x):
    return t*x[0], t*x[1]


def lifts():
    counts = Counter()
    for p, k, r in ((2, 1, 1), (3, 2, 1), (3, 1, 2), (5, 2, 2),
                    (5, 0, 2), (7, 1, 2), (3, 1, 3)):
        Q, q = p**k, p**r
        w = 1+p
        matrices = (((1, p), (1, 0)), ((p, 1), (p*p, 1)),
                    ((0, p+1), (1, p+1)), ((1, 1), (2, 1)))
        for A in matrices:
            assert det(A) and all(gcd(a, b, p) == 1 for a, b in A)
            counts["coupled"] += det(A) % p == 0
            for side in (0, 1):
                form = A[side]
                for row in A:
                    for shift in range(p):
                        # Both blocks have uniform projected residues.
                        def vals(R):
                            return Counter((a*R[0]+b*R[1]) % p
                                           for a, b in product(range(p), repeat=2))
                        left, right = vals(form), vals(row)
                        assert sum(left[i]*right[(i+shift) % p] for i in left) == p**3
                        counts["two blocks"] += 1

                def lift(a, v):
                    return plus(a, scale(Q, action(A, v)))

                def result(x, y):
                    # First write the expanded coordinate, then the contracted one.
                    j = 1-side
                    num = q*x[side]+w*(y[side]-x[side])
                    if num % q:
                        return None
                    return (num//q % Q,
                            (x[j]+q*pow(w, -1, Q)*(y[j]-x[j])) % Q)

                for dx in (0, q, 1):
                    a, b = (3, 5), (3+dx, 5+dx)
                    for pin in (False, True):
                        fixed = lift(a if pin else b, (1, -2))
                        base = b if pin else a

                        def event(variable):
                            return result(fixed, variable) if pin else result(variable, fixed)

                        actual = Counter(event(lift(base, v))
                                         for v in product(range(q), repeat=2))
                        unit = (1, 0) if side == 0 else (0, 1)
                        expected = Counter(event(plus(base, scale(Q*t, unit))) for t in range(q))
                        assert actual == Counter({z: q*n for z, n in expected.items()})
                        counts["lift laws"] += 1
                        counts["above depth"] += r > k
                        counts["rejections"] += actual[None]
                        counts["accepted outputs"] += len(actual)-int(None in actual)
        # A nonunit projection need not give the same law.
        if k >= 1:
            assert len({(p*x) % q for x in range(q)}) < q
            counts["failed projections"] += 1
    assert all(counts.values())
    print("projections", dict(counts))


def indices():
    # Test the bound at a product of unrelated local directions.
    counts = Counter()
    for a, b in ((4, 3), (8, 9), (16, 5), (25, 49)):
        for M in (3, 7, 11, 25, 40):
            for c, d in ((0, 1), (1, 1), (2, 3), (4, 0)):
                values = Counter(((x+c*y) % a, (x+d*y) % b)
                                 for x, y in product(range(M), repeat=2))
                q = a*b
                assert max(values.values())*q <= M*M+3*M*q
                counts["boxes"] += 1
                counts["cosets"] += len(values)
                counts["large denominator"] += q > M
    print("indices", dict(counts))

def inverse(A):
    (a, b), (c, d) = A
    return tuple(tuple(F(t, det(A)) for t in row) for row in ((d, -b), (-c, a)))


def tiles():
    counts = Counter()
    for M in (37, 65):
        steps = (((1, 0), (0, 1)), ((F(3, 2), 1), (0, 1)),
                 ((1, -1), (2, 1)), ((1, 2), (3, 4)))
        inv = [inverse(A) for A in steps]
        D = lcm(*(x.denominator for B in inv for row in B for x in row))
        H = max(1, *(abs(x) for B in inv for row in B for x in row))
        side = M//(D*H)
        assert side > 1
        for A, B in zip(steps, inv):
            tileset = defaultdict(set)
            for v in product(range(M), repeat=2):
                x = action(A, v)
                origin = tuple(t-(t % (D*side)) + (t % D) for t in x)
                tileset[origin].add(v)
            seen = set()
            for origin, targets in tileset.items():
                cover = set()
                for w in product(range(side), repeat=2):
                    v = action(B, plus(origin, scale(D, w)))
                    assert all(-2*M <= t < 3*M and t.denominator == 1 for t in v)
                    assert v not in seen
                    seen.add(v)
                    cover.add(v)
                assert targets <= cover
            assert len(seen) == len(tileset)*side**2 <= 25*M*M
            counts["matrices"] += 1
            counts["tiles"] += len(tileset)
            counts["original sites"] += M*M
            counts["enlarged sites"] += len(seen)
    print("tiling", dict(counts))


if __name__ == "__main__":
    lifts()
    indices()
    tiles()
