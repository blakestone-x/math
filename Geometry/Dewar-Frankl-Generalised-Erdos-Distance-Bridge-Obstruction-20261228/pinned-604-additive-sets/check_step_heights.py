"""Exact examples for step-heights.md, using only the standard library."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import combinations, product
from math import isqrt, lcm, prod

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def nullspace(rows):
    """A rational basis of the nullspace of a nonempty evaluation matrix."""
    rows = [list(map(F, row)) for row in rows]
    n = len(rows[0])
    pivots = []
    for col in range(n):
        r = len(pivots)
        pivot = next((i for i in range(r, len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        pivots.append(col)
        rows[pivot], rows[r] = rows[r], rows[pivot]
        rows[r] = [a / rows[r][col] for a in rows[r]]
        for i, row in enumerate(rows):
            if i != r and row[col]:
                rows[i] = [a - row[col] * b for a, b in zip(row, rows[r])]
    basis = []
    for j in sorted(set(range(n)) - set(pivots)):
        v = [F(int(i == j)) for i in range(n)]
        for col, row in zip(pivots, rows):
            v[col] = -row[j]
        basis.append(tuple(v))
    return basis


def dot(u, v):
    return sum(a * b for a, b in zip(u, v, strict=True))


def transpose(A):
    return tuple(zip(*A))


def mt(a, b, c, d):
    return ((F(a), F(b)), (F(c), F(d)))


def scale(q, A):
    return tuple(tuple(q * a for a in row) for row in A)


def sub(A, B):
    return tuple(tuple(a - b for a, b in zip(r, s)) for r, s in zip(A, B))


def mul(A, B):
    return tuple(tuple(dot(r, s) for s in transpose(B)) for r in A)


def inv(A):
    (a, b), (c, d) = A
    return scale(F(1) / (a*d - b*c), mt(d, -b, -c, a))


def act(A, v):
    return tuple(dot(row, v) for row in A)


def normalize(G):
    return scale(1 / G[0][0], G)


def check_reflections():
    # G=C=I, z=a=0 in (6). Sample either one or two v per u.
    def monomials(u, v, r):
        q = [u[0]**2, u[0]*u[1], u[1]**2]
        return [v[i]*w for i in range(2) for w in q] + [r*a for a in u] + q

    for count in (1, 2):
        data = []
        for slope in range(8):
            u = (1, slope)
            for h in range(2, 2*count + 1, 2):
                v = (h, slope*h)
                x = (h//2, h*slope//2)
                r = 2*dot(u, x)
                assert dot(v, v) == 2*dot(v, x)
                data.append((u, v, r))
        rows = [monomials(*args) for args in data]
        basis = nullspace(rows)
        assert all(dot(b, row) == 0 for b in basis for row in rows)
        ranks = Counter()
        for u, v, r in data:
            c = monomials(u, (0, 0), 0)
            lin = [tuple(x-y for x, y in zip(monomials(u, v0, r0), c))
                   for v0, r0 in [((1, 0), 0), ((0, 1), 0), ((0, 0), 1)]]
            A = [tuple(dot(row, t) for t in lin) for row in basis]
            ker = nullspace(A)
            ranks[3-len(ker)] += 1
            assert len(ker) == count - 1
            for a, b, d in ker:
                assert d and (a/d, b/d) == tuple(F(x, dot(u, u)) for x in u)
        print("direction interpolation", len(rows), "rows,", len(basis),
              "basis vectors, ranks", dict(ranks))

    triples = 0
    for C in [mt(2, 3, 0, 5), mt(F(7, 3), -2, 4, F(3, 11))]:
        for G in [mt(1, 0, 0, 1), mt(1, F(1, 7), F(1, 7), F(4, 3))]:
            U = inv(G)
            V = mul(inv(C), U)
            for u1, u2, u3 in combinations([(1, 0), (1, 1), (0, 1),
                                             (2, 1), (1, -2)], 3):
                d = [tuple(a / dot(u, act(U, u)) for a in act(V, u))
                     for u in (u1, u2, u3)]
                P = transpose((u1, u2))
                b = act(inv(P), u3)
                c = act(inv(transpose(d[:2])), d[2])
                a, f = (x/y for x, y in zip(c, b))
                g = (1 - b[0]**2*a - b[1]**2*f) / (2*b[0]*b[1])
                U0 = mul(transpose(inv(P)), mul(mt(a, g, g, f), inv(P)))
                V0 = mul(mul(transpose(d[:2]), mt(a, 0, 0, f)), inv(P))
                assert mul(U0, inv(V0)) == C and normalize(inv(U0)) == G
                triples += 1
    print("three-direction recoveries of metric and transition", triples)


I = mt(1, 0, 0, 1)
J = mt(0, -1, 1, 0)
conj = mt(1, 0, 0, -1)


def maps(A, B, E, R):
    return mul(inv(E), mul(sub(I, R), A)), mul(inv(E), mul(R, B))


def check_maps():
    rotations = [scale(F(1, t*t+1), mt(t*t-1, -2*t, 2*t, t*t-1))
                 for t in range(-3, 4)]
    steps = [I, mt(1, F(3, 13), 0, 5), mt(2, F(-1, 17), -3, F(-7, 4))]
    checks = 0
    for A, B in product(steps, repeat=2):
        for R, S in combinations(rotations, 2):
            E, L = steps[1:]
            P, Q = maps(A, B, E, R)
            F0, U = maps(A, B, L, S)
            B1, B2 = scale(-1, mul(inv(P), Q)), scale(-1, mul(inv(F0), U))
            W = sub(B1, B2)
            Z = mul(inv(W), B1)
            a = (Z[0][0] + Z[1][1]) / 2
            C = scale(2, sub(B1, scale(a, W)))
            assert C == mul(inv(A), B)
            assert normalize(mul(J, mul(W, inv(C)))) == normalize(mul(transpose(A), A))
            R, S = mul(R, conj), mul(S, conj)
            P, Q = maps(A, B, E, R)
            F0, U = maps(A, B, L, S)
            Q21 = mul(U, inv(Q))
            assert (sub(F0, mul(Q21, P)), Q21) == maps(A, E, L, mul(S, inv(R)))
            checks += 1
    print("rotation trace and composition of two reflections", checks)


def check_translations():
    # A huge common shift imposes a hyperplane on the displacement quadruple.
    M = 6
    v = list(product(range(1-M, M), repeat=2))
    offset = 10**50
    solutions = []
    for (a, b), (c, d) in product(v, repeat=2):
        if (offset+a)**2 + b*b == c*c + (offset+d)**2:
            solutions.append((a, b, c, d, 1))
            assert d == a and (b == c or b == -c)
    ker = nullspace(solutions)
    assert len(ker) == 1 and abs(ker[0][0]) == abs(ker[0][3]) == 1
    print("translated equalities on two affine branches", len(solutions),
          "hyperplane", tuple(map(int, ker[0])))


def check_projections():
    primes = [5, 13, 17]
    supports = [((1, 0), (0, 3)), ((0, 2), (3, 1)), ((4, 7), (5, 8))]
    modulus = prod(primes)
    outputs = [set(), set()]
    for residues in product(*(range(p) for p in primes)):
        for k in range(2):
            freq = tuple(sum(r*vec[k][i]*(modulus//p)
                             for p, r, vec in zip(primes, residues, supports)) % modulus
                         for i in range(2))
            assert freq not in outputs[k]
            outputs[k].add(freq)
    print("distinct projected frequencies", *(len(s) for s in outputs))


@cache
def factors(n):
    assert n >= 1
    result = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            result[p] = result.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        result[n] = 1
    return result


@cache
def split_prime(p):
    for a in range(1, isqrt(p)+1):
        b = isqrt(p-a*a)
        if a*a+b*b == p:
            return a, b
    raise AssertionError(p)


@cache
def valuation(z, p):
    """One Gaussian prime over p, fixed once for every arm."""
    assert z != (0, 0)
    a, b = split_prime(p)
    den = lcm(*(v.denominator for v in z))
    x, y = (int(v*den) for v in z)
    e = -factors(den).get(p, 0)
    while True:
        u, v = a*x+b*y, a*y-b*x
        if u % p or v % p:
            return e
        x, y = u//p, v//p
        e += 1


def split_support(z):
    den = lcm(*(v.denominator for v in z))
    n = int(dot(z, z)*den**2)
    return {p for p in factors(den).keys() | factors(n).keys() if p % 4 == 1}


def ratio(z, y):
    q = dot(y, y)
    return dot(z, y)/q, (z[1]*y[0] - z[0]*y[1])/q


def check_groups():
    M, X = 6, 13
    box = list(product(range(M), repeat=2))
    pins = [tuple(map(F, v)) for v in box]
    used = set(pins)
    coefficients, bad, singular, points = [], [], [], []
    for a, b, q in [(2, 1, 5), (1, 2, 5), (1, 4, 17), (4, 1, 17)]:
        A = scale(F(1, q), mt(a, -b, b, a))
        for _ in range(4):
            A = mul(J, A)
            c = act(A, (1, 1))
            coeff = [c, *transpose(A), *transpose(scale(-1, I))]
            coefficients.append(coeff)
            bad.append(set.union(*(split_support(z) for z in coeff)))
            singular.append({p for matrix in (A, inv(A)) for row in matrix
                             for v in row for p in factors(v.denominator)})
            grid = {act(A, (s+1, t+1)) for s, t in box}
            points.append(sorted(grid - used))
            used |= grid
    base = [{p: min(valuation(z, p) for z in coeff) for p in exc}
            for coeff, exc in zip(coefficients, bad)]
    groups, labels, rotations = defaultdict(list), defaultdict(set), defaultdict(set)
    total = failed = forbidden = different = comparisons = 0
    for x in pins:
        for j, targets in enumerate(points):
            for y in targets:
                total += 1
                d = (y[0]-x[0], y[1]-x[1])
                support = split_support(d) | bad[j]
                extras = {p: valuation(d, p)-base[j].get(p, 0) for p in support}
                assert all(b >= 0 for b in extras.values())
                if any(p <= X and p not in singular[j] and b for p, b in extras.items()):
                    failed += 1
                    continue
                if any(p > X and p in bad[j] and b for p, b in extras.items()):
                    forbidden += 1
                    continue
                length = dot(d, d)
                code = prod(p**b for p, b in extras.items() if p <= X)
                label = tuple(sorted((p, b) for p, b in extras.items() if p > X and b))
                assert all(b <= factors(length.numerator).get(p, 0) for p, b in label)
                groups[x, length, label].append((j, d, code))
                labels[x, length].add(label)
    for (_, length), choices in labels.items():
        assert len(choices) <= prod(e+1 for p, e in factors(length.numerator).items()
                                   if p > X and p % 4 == 1)
    for arms in groups.values():
        for (j, d, c), (k, e, f) in product(arms, repeat=2):
            u = ratio(e, d)
            assert dot(u, u) == 1
            for p in split_support(u) | bad[j] | bad[k] | factors(c).keys() | factors(f).keys():
                predicted = (base[k].get(p, 0)-base[j].get(p, 0)
                             + factors(f).get(p, 0)-factors(c).get(p, 0))
                assert valuation(u, p) == predicted
            rotations[j, k, c, f].add(u)
            different += int(c != f)
            comparisons += 1
    units = {(1, 0), (-1, 0), (0, 1), (0, -1)}
    for values in rotations.values():
        root = next(iter(values))
        assert len(values) <= 4 and all(ratio(u, root) in units for u in values)
    assert different and forbidden and failed and max(map(len, labels.values())) > 1
    print("Gaussian arms", total, "failed tests", failed, "large bad exclusions",
          forbidden, "survivors", total-failed-forbidden)
    print("pin-length pairs", len(labels), "groups", len(groups),
          "maximum groups per pin-length pair", max(map(len, labels.values())))
    print("ordered comparisons", comparisons, "unequal small codes", different,
          "max rotations per fixed indices and codes", max(map(len, rotations.values())))


def check_exclusions():
    # Step maps integral at p on both sides, or singular at that prime.
    # A shift with denominator p can be the unique minimizing coefficient.
    tally = Counter()
    for p in [5, 13, 17]:
        for A in [I, mt(p, 1, 2, 1), mt(p, 0, 0, 1),
                  mt(F(1, p), 1, 0, 1), scale(F(1, p), I)]:
            singular = any(v.denominator % p == 0 for B in (A, inv(A))
                           for row in B for v in row)
            target_order = min(valuation(v, p) for v in transpose(A))
            if not singular:
                assert target_order == 0
            for shift in [(F(1, p), F(0)), (F(1), F(1))]:
                e = min(valuation(shift, p), 0, target_order)
                if singular:
                    tally["exceptional"] += 1
                elif e < 0:
                    tally["constant only"] += 1
                    for i, j in product(range(4), repeat=2):
                        x, y = act(A, (i, j))
                        assert valuation((x+shift[0]-j, y+shift[1]-i), p) == e
                else:
                    tally["two blocks"] += 1
    print("small-prime cases", dict(tally))

    # Row congruences with several denominators in (19).
    for q, row in [(6, (3, 2, 0, 0)), (10, (5, 4, 2, 0)),
                   (12, (8, 3, 2, 4)), (15, (5, 3, 0, 6))]:
        assert lcm(*(F(a, q).denominator for a in row)) == q
        counts = Counter(dot(row, s) % q for s in product(range(q), repeat=4))
        assert len(counts) == q and set(counts.values()) == {q**3}
    print("composite row congruence densities verified at 6, 10, 12, 15")


if __name__ == "__main__":
    check_reflections()
    check_maps()
    check_translations()
    check_projections()
    check_groups()
    check_exclusions()
