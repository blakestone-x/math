"""Minimum degree at the shortest span. Integer filters, low powers first."""

import sys
from argparse import ArgumentParser
from pathlib import Path
from math import prod
from flint import nmod_mat

from flint import fmpz, fmpz_poly as Z, nmod_poly as F

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from evaluate import R, load_cache

if not __debug__:
    raise RuntimeError("Enable Python assertions")

t = Z([0, 1])
P = 1000000009
assert fmpz(P).is_prime()


def red(a):
    return F([int(x) % P for x in a], P)


def split(H):
    if not H:
        raise ValueError("The filter must be nonzero")
    u = next(i for i, v in enumerate(H) if v)
    H = H // t**u
    D = H.gcd(R)
    K = H // D
    assert D * K == H and K[0]
    return u, D, K


def pairing(A, K):
    """Sum of products of multiplicities, without factoring either polynomial."""
    loss = 0
    while A.degree() > 0:
        B = A.gcd(A.derivative())
        C = A // B
        V = K
        while True:
            W = C.gcd(V)
            if W.degree() <= 0:
                break
            loss += W.degree()
            V = V // W
        A = B
    return loss


def remainders(K):
    """Vectors of lc(K)^28 times z^j modulo K, j=0,...,f+27."""
    f = K.degree()
    c = K[f]
    fact = c**28
    rows = [[fact * int(i == j) for j in range(f)] for i in range(f)]
    for _ in range(28):
        v = rows[-1]
        a, b = divmod(v[-1], c)
        assert not b
        rows.append([x - a * K[i] for i, x in enumerate([0] + v[:-1])])
    return rows


def determinant(rows):
    """Fraction-free elimination over Z[t] or F_p[t] with exact divisions."""
    if not rows:
        return 1
    a = [list(v) for v in rows]
    n = len(a)
    prev = sign = 1
    for k in range(n - 1):
        i = next((i for i in range(k, n) if a[i][k]), None)
        if i is None:
            return a[k][k] * 0
        if k != i:
            a[k], a[i] = a[i], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                z = pivot * a[i][j] - a[i][k] * a[k][j]
                if k:
                    z, rem = divmod(z, prev)
                    assert not rem
                a[i][j] = z
        prev = pivot
    return sign * a[-1][-1]


def lagged(Q, f, modular):
    var = red(t) if modular else t
    q = list(map(red, Q)) if modular else Q
    return [q] + [[a(var - i) for a in q] for i in range(1, f + 1)]


def cofactor_rows(q, K, modular):
    f = K.degree()
    rem = remainders(K)
    M = []
    for i, row in enumerate(q):
        v = [row[0] * 0 for _ in range(f)]
        for j, h in enumerate(row):
            for a, x in enumerate(rem[i + j]):
                if x:
                    v[a] += h * (int(x) % P if modular else x)
        M.append(v)
    return M


def raw_gcd(q, K, modular, target):
    """Gcd in t of the coefficients of the unnormalized determinant."""
    f = K.degree()
    M = cofactor_rows(q, K, modular)
    # The two endpoints alone often give a sharp upper bound.
    left = determinant(M[1:])
    right = (-1) ** f * determinant(M[:-1])
    first, last = left * q[0][0], right * q[-1][-1]
    if modular and min(first.degree(), last.degree()) != target:
        return None
    assert max(first.degree(), last.degree()) == target
    common = first.gcd(last)
    if common.degree() > 593 * f:
        w = (
            [left]
            + [(-1) ** i * determinant(M[:i] + M[i + 1 :]) for i in range(1, f)]
            + [right]
        )
        for j in range(1, 27 + f):
            b = sum(w[i] * q[i][j - i] for i in range(max(0, j - 27), min(j, f) + 1))
            common = common.gcd(b)
            if common.degree() == 593 * f:
                break
    assert common.degree() >= 593 * f
    return common.degree()


def interpolate(first, values):
    """Lagrange interpolation at consecutive nodes, using a product tree."""
    n = len(values)
    w = 1
    for i in range(1, n):
        w = w * i % P
    coef = [pow(w, -1, P)]
    for i in range(1, n):
        coef.append(coef[-1] * (n - i) * pow(i, -1, P) % P)
    x = red(t)

    def block(a, b):
        if b == a + 1:
            sign = (-1) ** ((n - 1 - a) % 2)
            return F([sign * values[a] * coef[a] % P], P), x - (first + a)
        mid = (a + b) // 2
        u, v = block(a, mid)
        s, h = block(mid, b)
        return u * h + s * v, v * h

    return block(0, n)[0]


def endpoint_test(Q, K, degree):
    """Interpolate the two extreme coefficients after removing all shifts of G."""
    f = K.degree()
    q = list(map(red, Q))
    X = red(t)
    g = q[0].gcd(q[-1](X - 1))
    assert g.degree() == 593
    start = f + 100
    values = {n: [int(a(n)) for a in q] for n in range(start - f, start + degree + 1)}
    factors = {n: int(g(n)) for n in values}
    if not all(factors.values()):
        return False
    # M is the product of the lag-coefficient array with the remainder map.
    D = nmod_mat([[int(x % P) for x in row] for row in remainders(K)], P)
    left, right = [], []
    for n in range(start, start + degree + 1):
        h = pow(prod(factors[n - i] for i in range(f)), -1, P)
        B = nmod_mat([[0] * i + values[n - i] + [0] * (f - i) for i in range(f + 1)], P)
        M = (B * D).tolist()
        left.append(values[n][0] * int(nmod_mat(M[1:], P).det()) * h % P)
        right.append(values[n - f][-1] * int(nmod_mat(M[:-1], P).det()) * h % P)
    U = interpolate(start, left)
    V = interpolate(start, right)
    return U.degree() == V.degree() == degree and U.gcd(V) == 1


def minimum(Q, H, exact=False):
    u, D, K = split(H)
    f = K.degree()
    A = Z([a[603] for a in Q])
    loss = pairing(A, K)
    target = 603 * (f + 1) - loss
    if not f:
        return 70 - D.degree(), 603, f, loss, 0, "constant"
    if not exact and K[f] % P:
        bound = target - 593 * f
        if f >= 5 and bound < P and endpoint_test(Q, K, bound):
            return 70 - D.degree(), bound, f, loss, 0, "interpolation"
        g = raw_gcd(lagged(Q, f, True), K, True, target)
        if g == 593 * f:
            return 70 - D.degree(), target - g, f, loss, 0, "modular"
    g = raw_gcd(lagged(Q, f, False), K, False, target)
    return 70 - D.degree(), target - g, f, loss, g - 593 * f, "integer"


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("cache", help="CSV from ../expand.py --export")
    parser.add_argument("coefficients", nargs="+", type=int, help="H_0 H_1 ...")
    parser.add_argument("--times-R", action="store_true", help="multiply H by R")
    parser.add_argument(
        "--exact", action="store_true", help="force integer determinants"
    )
    args = parser.parse_args()
    H = Z([fmpz(c) for c in args.coefficients])
    if not H:
        parser.error("zero filter")
    if args.times_R:
        H *= R
    print("span degree residual_degree symbol_loss defect certificate")
    print(*minimum(load_cache(args.cache), H, args.exact))


if __name__ == "__main__":
    main()
