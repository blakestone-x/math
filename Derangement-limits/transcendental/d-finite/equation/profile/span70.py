"""Certify the uniform lower bound and generate a span-70 recurrence pencil.
Use Python 3.10+ with python-flint 0.9.0 and assertions enabled.
"""

from pathlib import Path
import sys

import flint

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from equation import build
from exact import F, Z, diff, one, z
from span import periods, denominator

P = 1_000_000_007
T = 123_456_789
S = 70
assert flint.fmpz(P).is_prime()


def degree(a):
    assert a and all(i == 0 for i in a.degrees()[1:])
    return int(a.degrees()[0])


def order(a):
    return min(int(m[0]) for m, _ in a.terms())


def pole(f, a):
    e = 0
    d = f.d
    while not d % (Z - a):
        d = d // (Z - a)
        e += 1
    return e


def finite(A, i):
    """Check a polynomial killing each nonzero finite residue of A/z."""
    n = len(A)
    d = denominator([f for row in A for f in row])
    h = d // Z ** order(d)
    assert h.gcd(h.derivative(0)).degrees()[0] == 0
    if degree(h) == 0:
        return
    # Mod h the residue matrix at a root is N/(z h'), N = h A.
    # A may have a simple pole at zero. Use N = z h A and denominator z^2 h'.
    N = [[f * h * Z for f in row] for row in A]
    assert all(f.d == one for row in N for f in row)
    w = Z**2 * h.derivative(0)
    # Residue eigenvalues, with repetitions allowed in the killing polynomial.
    roots = [(0, 1), (-1, 2), (-1, 1), (1, 2), (1, 3), (2, 3)]
    if i == 6:
        h, rem = divmod(h, 4 * Z + 5)
        assert not rem
        # At -5/4 the residue has row space spanned by (5,4,0,0),
        # and its second row is (5/4,1,0,0).
        a = 4 * Z + 5
        for k, row in enumerate(N):
            assert not (row[0].n * 4 - row[1].n * 5) % a
            assert not row[2].n % a and not row[3].n % a
            if k == 1:
                assert not (row[1].n - w) % a
    # Scale every factor by its integer denominator. Doing the reduction
    # only at the end keeps the divisibility tests over Z[z].
    J = [[one * int(j == k) for k in range(n)] for j in range(n)]
    for a, b in roots:
        for _ in range(n):
            J = [
                [
                    sum(J[j][l] * N[l][k].n * b for l in range(n)) - a * w * J[j][k]
                    for k in range(n)
                ]
                for j in range(n)
            ]
    # An integer scalar in h does not affect its roots.
    h = h // h.content()
    assert all(not f % h for row in J for f in row)


def exact_data():
    blocks = build()
    blocks[-1] = periods(*blocks[-1])
    data = []
    offset = 0
    for i, (r, M) in enumerate(blocks):
        A = [[z * f for f in row] for row in M]
        bounds = [
            (-int(k == 5), S + 1 + int(k in (7, 8)))
            for k in range(offset, offset + len(r))
        ]
        # If u_i has endpoint bounds lo_i,hi_i, multiplication by A_ij
        # preserves those of u_j. The shifts have degree at most S.
        for j, (lo, hi) in enumerate(bounds):
            if r[j]:
                assert order(r[j].n) - order(r[j].d) >= lo
                assert degree(r[j].n) - degree(r[j].d) + S <= hi
            for k, (l, h) in enumerate(bounds):
                f = A[j][k]
                if f:
                    assert order(f.n) - order(f.d) + lo >= l
                    assert degree(f.n) - degree(f.d) + hi <= h
        finite(A, i)
        a, b = [max(pole(f, c) for f in r) for c in (-1, 1)]
        q = denominator(r)
        simple = q // ((Z + 1) ** a * (Z - 1) ** b)
        assert simple.gcd(simple.derivative(0)).degrees()[0] == 0
        data.append((r, A, bounds, a, b))
        offset += len(r)
    assert [(a, b) for _, _, _, a, b in data] == [
        (3, 3),
        (2, 1),
        (0, 0),
        (2, 0),
        (2, 2),
        (3, 0),
        (2, 2),
    ]
    return data


def pencil(data):
    """Integer columns (constant, slope) of E_t and the shifted initial rows."""
    u = []
    v = [({}, {}) for _ in range(S + 1)]
    pos = 0
    for i, (r, A, bounds, a, b) in enumerate(data):
        n = len(r)
        d = denominator(r + [f for row in A for f in row])
        base = []
        for _, hi in bounds:
            base.append(pos)
            pos += degree(d) + hi + 1

        def put(C, j, f):
            f = f * d
            assert f.d == one
            if f:
                assert degree(f.n) <= degree(d) + bounds[j][1]
            for (m, _, _, _), c in f.n.terms():
                C[base[j] + int(m)] = int(c)

        def add(w):
            C, L = {}, {}
            for j, c in enumerate(w):
                put(C, j, z * diff(c) + sum(vv * row[j] for vv, row in zip(w, A)))
                put(L, j, -c)
            u.append((C, L))

        for j, (lo, hi) in enumerate(bounds):
            vals = [z**k for k in range(lo, hi + 1)]
            vals += [(z + 1) ** (-k) for k in range(1, a)]
            vals += [(z - 1) ** (-k) for k in range(1, b)]
            for val in vals:
                w = [F(0)] * n
                w[j] = val
                add(w)
            for k in range(S + 1):
                put(v[k][0], j, z**k * r[j])
        if i == 6:
            add([5 / (4 * z + 5), 4 / (4 * z + 5), F(0), F(0)])
    assert (pos, len(u), len(v)) == (955, 816, 71)
    return pos, u + v


def evaluate(columns, t, indices, p=None):
    def row(pair):
        c, l = pair
        return [c.get(i, 0) + t * l.get(i, 0) for i in indices]

    if p:
        return flint.nmod_mat([[x % p for x in row(pair)] for pair in columns], p)
    return flint.fmpz_mat([row(pair) for pair in columns])


def pivots(n, cols):
    # Work transposed. The first 886 columns of the original array are
    # full rank, including the shifts 0,...,69.
    M = evaluate(cols[:-1], T, range(n), P)
    R, rank = M.rref()
    assert rank == 886
    ids = []
    j = 0
    for i in range(rank):
        while not R[i, j]:
            j += 1
        ids.append(j)
        j += 1
    det = int(evaluate(cols[:-1], T, ids, P).det())
    print("rows", n, "columns", len(cols), "rank of first 886", rank)
    print("prime", P, "t", T, "pivot minor", det)
    assert det == 572123474
    return ids


def export(path, cols, ids):
    renumber = {v: i for i, v in enumerate(ids)}
    with path.open("w") as out:
        print("886 887", file=out)
        for j, (c, l) in enumerate(cols):
            for k in sorted(set(c) | set(l)):
                if k in renumber:
                    print(renumber[k], j, c.get(k, 0), l.get(k, 0), file=out)


def main():
    data = exact_data()
    print("Endpoint, pole and residue checks passed")
    n, cols = pencil(data)
    ids = pivots(n, cols)
    if len(sys.argv) == 3 and sys.argv[1] == "--export":
        export(Path(sys.argv[2]), cols, ids)
    else:
        assert len(sys.argv) == 1


if __name__ == "__main__":
    main()
