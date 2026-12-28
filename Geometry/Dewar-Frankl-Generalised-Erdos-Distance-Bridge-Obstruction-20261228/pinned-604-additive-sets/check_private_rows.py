"""Finite diagnostics for private-rows.md, using exact arithmetic."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb, gcd, prod


if not __debug__:
    raise RuntimeError("Please run with assertions enabled.")


def echelon(rows):
    basis = {}
    for row in rows:
        v = list(row)
        for j in range(len(v)):
            if not v[j]:
                continue
            if j not in basis:
                basis[j] = v
                break
            w = basis[j]
            v = [a*w[j]-b*v[j] for a, b in zip(v, w)]
            g = gcd(*v)
            if g:
                v = [a//g for a in v]
    return list(basis.values())


def rank(rows):
    return len(echelon(rows))


def monomial_table(v, d):
    return tuple(prod(v[i] for i in ix)
                 for ix in combinations_with_replacement(range(len(v)), d))


def moment_curve(t, r):
    return [t**i for i in range(r)]


def polynomials():
    # Expand squared Vandermonde times monomial symmetric polynomials.
    d, r = 3, 12
    delta = Counter()
    for sig in permutations(range(d)):
        inversions = sum(sig[i] > sig[j] for i, j in combinations(range(d), 2))
        delta[sig] = (-1)**inversions
    square = Counter()
    for a, b in product(delta, repeat=2):
        square[tuple(x+y for x, y in zip(a, b))] += delta[a]*delta[b]
    family = []
    for h in combinations_with_replacement(range(d+1), d):
        poly = Counter()
        for a, b in product(square, set(permutations(h))):
            ix = tuple(sorted(x+y for x, y in zip(a, b)))
            assert max(ix) < r
            poly[ix] += square[a]
        family.append(poly)

    columns = sorted(set().union(*family))
    assert rank([[p[c] for c in columns] for p in family]) == comb(2*d, d)
    w = [i*i-2*i+9 for i in range(r)]

    def evaluate(poly, line, t):
        v = [x+t*y for x, y in zip(w, line)]
        return sum(a*prod(v[i] for i in key) for key, a in poly.items())

    nonconstant = 0
    for poly in family:
        for t in range(-3, 5):
            line = moment_curve(t, r)
            a, b, c, e = (evaluate(poly, line, s) for s in range(4))
            assert b-a == c-b == e-c
            nonconstant += b != a
    assert nonconstant
    print("Moment curve, degree", d, "ambient", r, "family", len(family),
          "affine restrictions", 8*len(family), "nonconstant", nonconstant)


def tables():
    # Two different arrays share the label parameters. In the second
    # the evaluation rank is deficient since the local points lie on a conic.
    r, d = 4, 3
    labels = list(range(r*10))
    V = [(1, a, b) for a in range(d+1) for b in range(d+1-a)]
    W = [(1, i, i*i) for i in range(10)]
    arrays = [[V[i % 10] for i in labels], [W[7*i % 10] for i in labels]]
    for j, points in enumerate(arrays):
        ranks = []
        for degree in range(d+1):
            local = [monomial_table(u, degree) for u in points]
            m = rank(local)
            for ell in range(r):
                assert rank(local[10*ell:10*(ell+1)]) == m
            matrix = [[x*y for x in moment_curve(i+1, r) for y in local[i]]
                      for i in labels]
            assert rank(matrix) == r*m
            ranks.append(m)
        print("Common parameters, array", j+1, "evaluation ranks", ranks,
              "tensor test ranks", [r*m for m in ranks])


def coverage(rows):
    n = len(rows)
    sizes = Counter()
    private = Counter()
    for t in range(n+1):
        for T in combinations(range(n), t):
            B = echelon(row for x in T for row in rows[x])
            for x in range(n):
                if x in T:
                    continue
                for v in rows[x]:
                    if rank(B+[v]) > len(B):
                        sizes[t] += 1
                        private[tuple(sorted(T+(x,)))] += 1
    for j in range(1, n+1):
        # Recompute privacy on all j-subsets by testing each label's
        # private rows via its quotient by the other label span.
        total = 0
        for T in combinations(range(n), j):
            p = 0
            for x in T:
                other = [w for i in T if i != x for w in rows[i]]
                quotient = {tuple(v) for v in rows[x]
                            if rank(other+[v]) > rank(other)}
                p += sum(tuple(v) in quotient for v in rows[x])
            assert p == private[T]
            total += p
        assert Fraction(total, j*comb(n, j)) == Fraction(sizes[j-1], (n-j+1)*comb(n, j-1))
    print("Uncovered totals over subsets", [sizes[t] for t in range(n+1)],
          "private in full list", private[tuple(range(n))])
    return sizes


def examples():
    s = 4
    n = 2**s
    cube = [[tuple(int(i == y)-int(i == y+(1 << x)) for i in range(n))
             for y in range(n) if not (y >> x) & 1] for x in range(s)]
    totals = coverage(cube)
    assert all(totals[t] == comb(s, t)*(s-t)*n//2 for t in range(s+1))


    rows = []
    for x in range(6):
        block = []
        a = [1, x, x*x]
        for y in (0, 2, 4):
            z = 2*((y//2+x) % 3)+1
            v = [0]*18
            v[3*y:3*y+3] = a
            if x != 2 or y:
                v[3*z:3*z+3] = [-i for i in a]
            block.append(tuple(v))
        rows.append(block)
    rows[-1].append(rows[-1][0])  # multiplicity at one label
    rows[1].append(rows[0][0])  # repetition across labels
    totals = coverage(rows)
    assert totals[0] == 20 and 0 < totals[5] < totals[0]


if __name__ == "__main__":
    polynomials()
    tables()
    examples()
