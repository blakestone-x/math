"""Exact elimination for the five-cell derangement recurrence.

The small rank checks in certify=True supply the existence proof. No call to
pencil(), pivots() or the old 886-by-886 solve is made here.
"""

from math import gcd, prod
from pathlib import Path
import sys

from flint import fmpz_mat, fmpz_poly

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from span70 import exact_data, degree
from span import denominator
from exact import z, diff
from frontier import uni

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled.")

R = fmpz_poly(
    [
        16,
        -320,
        2372,
        -5712,
        -21590,
        160538,
        -193684,
        -1063687,
        3493802,
        1287349,
        -20795738,
        18302025,
        65249304,
        -121721603,
        -105671516,
        398770290,
        12584276,
        -841560839,
        365089232,
        1238670620,
        -976018414,
        -1312580897,
        1490523240,
        1010603968,
        -1579876912,
        -560757280,
        1236666782,
        218015312,
        -733745886,
        -56236017,
        332846588,
        9232931,
        -114884860,
        -1641746,
        29604938,
        764177,
        -5488344,
        -294901,
        685882,
        62188,
        -51192,
        -6684,
        1704,
        288,
    ]
)

# Extra rows are (power of z, coordinate within the block), zero-based.
EXTRA = [
    [(72, 0)],
    [(k, 0) for k in range(72, 76)],
    [(k, 0) for k in range(72, 76)],
    [(k, 0) for k in range(72, 75)],
    [(72, 1), (73, 0), (73, 1), (74, 0), (74, 1), (75, 0), (75, 1), (76, 0)],
    [(73, 3), (74, 0), (74, 1), (74, 3), (75, 0), (75, 1), (75, 3)],
]


def equations(ib, data, filter_poly):
    """Full coefficient rows for one nonrational block."""
    r, A, bounds, _, _ = data
    n = len(r)
    h = (4 * z + 5) if ib == 6 else z**0
    H = [h * z ** (-lo) for lo, hi in bounds]
    m = [hi + degree(g.n) for g, (lo, hi) in zip(H, bounds)]
    c = [
        [
            x * H[j] / H[i] - (z * diff(H[i]) / H[i] if i == j else 0)
            for j, x in enumerate(row)
        ]
        for i, row in enumerate(A)
    ]
    v = [f * filter_poly * g for f, g in zip(r, H)]
    D = denominator(sum(c, []) + v)
    assert D[(0, 0, 0, 0)]

    def clear(f):
        g = f * D
        assert g.d == 1
        return uni(g.n) if g else fmpz_poly()

    C = [[clear(f) for f in row] for row in c]
    V = [clear(f) for f in v]
    D = uni(D)
    width = max(D.degree(), max(f.degree() for row in C for f in row))
    bound = max(max(m) + width, max(f.degree() for f in V) + 27)
    rows = {}
    for k in range(bound + 1):
        for j in range(n):
            vals = {}
            for i in range(n):
                for l in range(max(0, k - width), min(k, m[i]) + 1):
                    e = int(D[k - l]) if i == j else 0
                    b = int(C[i][j][k - l]) + l * e
                    if b or e:
                        vals[l, i] = b, -e
            rhs = [int(V[j][k - q]) if k >= q else 0 for q in range(28)]
            if vals or any(rhs):
                rows[k, j] = (vals, rhs)
    return rows, m


def rank_certificate(ib, rows, idx, m):
    """Exact upper bound by adjoining constant and linear columns separately."""
    n = len(idx)
    L = []
    for vals, rhs in rows.values():
        u = [0] * n
        w = u.copy()
        for pair, (a0, a1) in vals.items():
            u[idx[pair]] = a0
            w[idx[pair]] = a1
        L.append(u + w + rhs)
    if ib == 6:
        # Restrict w=(4z+5)b + c(5,4,0,0). Leave rhs unrestricted.
        T = fmpz_mat(n, n - 3)
        col = 0
        for j, mj in enumerate(m):
            for k in range(mj):
                T[idx[k, j], col] = 5
                T[idx[k + 1, j], col] = 4
                col += 1
        assert col == n - 4
        T[idx[0, 0], col] = 5
        T[idx[0, 1], col] = 4
        M1 = fmpz_mat([a[:n] for a in L]) * T
        M2 = fmpz_mat([a[n : 2 * n] for a in L]) * T
        L = [a + b + c[2 * n :] for a, b, c in zip(M1.tolist(), M2.tolist(), L)]
        n -= 3
    rank = fmpz_mat(L).rank()
    assert rank == n + len(EXTRA[ib - 1])
    print(ib, len(rows), len(idx), n, rank, rank - n)


def prepare(ib, rows, m, certify):
    """Order the low rows to give a triangular block, then add selected tails."""

    def order(pair):
        k, j = pair
        if len(m) == 2:
            return k, -j
        return k, (j == 1, j)

    low = sorted(((k, j) for j, mj in enumerate(m) for k in range(mj + 1)), key=order)
    idx = {pair: i for i, pair in enumerate(low)}
    if certify:
        rank_certificate(ib, rows, idx, m)
    cols = [[] for _ in low]
    extra = EXTRA[ib - 1]
    assert not set(low).intersection(extra)
    V = []
    for p, key in enumerate(low + extra):
        vals, rhs = rows[key]
        V.append(rhs)
        for pair, (a, b) in vals.items():
            i = idx[pair]
            assert p >= i
            cols[i].append((p, a, b))
    for i, col in enumerate(cols):
        p, a, b = col[0]
        assert p == i and b and -a * b < 74 * b * b
    return cols, fmpz_mat(V)


def system(certify=False):
    data = exact_data()
    d = data[0][0][0].d
    r = d // d.content()
    assert degree(r) == 43 and uni(r) == R
    if certify:
        print("block rows columns restricted rank excess")
    B = [prepare(i, *equations(i, v, r), certify) for i, v in enumerate(data[1:], 1)]
    assert sum(len(c) for c, V in B) == 727
    assert sum(V.nrows() - len(c) for c, V in B) == 27
    return B


def schur(cols, V, t):
    """Return det(L)^(r-1) and the r residual rows scaled by det(L)."""
    n = len(cols)
    r = V.nrows() - n
    D = prod(c[0][1] + c[0][2] * t for c in cols)
    assert D
    W = [[0] * n + [D * int(i == j) for j in range(r)] for i in range(r)]
    for i in reversed(range(n)):
        _, a, b = cols[i][0]
        d = a + t * b
        vals = [(l, h + t * k) for l, h, k in cols[i][1:]]
        for w in W:
            w[i], rem = divmod(-sum(w[l] * u for l, u in vals), d)
            assert not rem
    return D ** (r - 1), (fmpz_mat(W) * V).tolist()


def cofactors(B, t):
    """Signed minors, ordering auxiliary rows first and tail rows last."""
    A = []
    c = e = 1
    for block in B:
        d, X = schur(*block, t)
        e *= d
        for row in X:
            g = gcd(*map(int, row))
            assert g
            c *= g
            A.append([v // g for v in row])
    U = fmpz_mat([r[1:] for r in A])
    v = fmpz_mat([[-r[0]] for r in A])
    f = U.det()
    assert f
    w = U.solve(v)
    assert U * w == v
    g, rem = divmod(c * f, e)
    assert not rem and g
    out = [g]
    for x in w.entries():
        h = x * g
        assert h.denominator == 1
        out.append(h.numerator)
    return out
