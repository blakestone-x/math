"""Generate and verify the minimal scalar differential operator.
Run without arguments for the short certificate, or use --expand to
emit all twelve integer polynomials as lists, constant coefficient first.
"""

import sys
import flint
from hashlib import sha256
from exact import *

P = 1000000007


def deg(a):
    return a.degrees()[1]


def elliptic():
    p = coeffs(D, 1)
    B = x**2 + F(p[-2], 2 * p[-1]) * x
    poles = [1 / z, (z + 1) / z**2, -1 / (z**2 + z)]
    basis = [F(1), B] + [1 / (x - a) for a in poles]

    def coords(f):
        v = []
        for a in poles:
            h = (x - a).n
            if f.d % h:
                v.append(F(0))
            else:
                v.append(proper(f * (x - a), h)[0])
        f -= sum(s * t for s, t in zip(v, basis[2:]))
        assert not deg(f.d) and deg(f.n) <= 2
        c = coeffs(f.n, 1) + [one * 0] * 2
        v = [F(c[0], f.d), F(c[2], f.d)] + v
        assert not (f - v[0] - v[1] * B)
        return v

    M = []
    for i, f in enumerate(basis):
        g = diff(f) - f * F(D.derivative(0), 2 * D)
        S = -diff(poles[i - 2]) * f if i >= 2 else F(0)
        R = S + poly(proper(f * F(D.derivative(0), D.derivative(1)) - S, D))
        g -= diff(R, 1) - R * F(D.derivative(1), 2 * D)
        assert not R.n.subs({1: 0}) and not R.n.subs({1: 4})
        assert R.d.subs({1: 0}) and R.d.subs({1: 4})
        M.append(coords(g))
    return coords(H), M


def cubic(co):
    h = cubic_h
    a, b, c, d = map(F, coeffs(h, 1))
    t1 = -c / d
    t2 = t1 * t1 - 2 * b / d
    w = F(-h.derivative(0), h.derivative(1))
    M = []
    for v, t in ((w, t1), (2 * x * w, t2)):
        f, g, i = proper(v - diff(t) / 3, h)
        assert not (f + (g * t1 + i * t2) / 3)
        M.append([g, i])
    assert not co[0] + (co[1] * t1 + co[2] * t2) / 3
    return co[1:], M


def evaluate(f, j, p):
    return int(f.n(j, 0, 0, 0)) * pow(int(f.d(j, 0, 0, 0)), -1, p) % p


def op(blocks):
    rows = []
    for r in range(12):
        rows.append([v for b, _ in blocks for v in b])
        blocks = [
            (
                [
                    diff(c) + sum(v * m for v, m in zip(b, col))
                    for c, col in zip(b, zip(*M))
                ],
                M,
            )
            for b, M in blocks
        ]
    return rows


def minimality(M):
    # Eliminate J[B] in favor of z J[1]'. Compare rational functions
    # term by term with the proof. Normalize the two outer simple poles.
    V = (4 * z - 1) / z
    U = (2 * z + 1) * (z**2 + z + 1) / (z * (z + 1) ** 2)
    A = (6 * z**2 + 3 * z - 2) / (z + 1)
    c = [A, F(0), 4 * V, F(0), U]
    assert all(
        not diff(j) + sum(v * w for v, w in zip(c, col)) for j, col in zip(c, zip(*M))
    )
    a, b = M[0][:2]
    l, m = M[1][:2]
    W = a + m + diff(b) / b
    L = diff(a) + b * l - a * (m + diff(b) / b)
    gamma = 4 * z**2 + 3 * z + 1
    F0 = z * (z - 1) * (4 * z - 1) * (4 * z + 5) * gamma
    assert not W * F0 + 256 * z**5 + 304 * z**4 - 216 * z**3 - 113 * z**2 - 20 * z + 5
    assert not L * F0 + 144 * z**4 + 252 * z**3 - 86 * z**2 - 35 * z - 5
    assert (
        not W
        + 1 / z
        + 1 / (z - 1)
        + 4 / (4 * z - 1)
        - 4 / (4 * z + 5)
        + diff(gamma) / gamma
    )
    tau = 4 * z**2 - z - 1
    for i, f, s, t, lam in [
        (
            2,
            V,
            -7 * (2 * z + 1) / (4 * z + 5),
            -(3 * z + 2) * (4 * z - 1) / (z * (4 * z + 5)),
            F(0),
        ),
        (
            3,
            F(1),
            -z
            * (2 * z - 1)
            * (20 * z**2 + 17 * z + 5)
            / (2 * (z + 1) * (4 * z + 5) * tau),
            -2 * z * (8 * z**3 + 2 * z**2 - 4 * z - 3) / ((z + 1) * (4 * z + 5) * tau),
            3 / (2 * z) - 1 / (2 * (z + 1)) - diff(tau) / (2 * tau),
        ),
    ]:
        assert not M[i][i] + diff(f) / f - lam
        assert not s - f * (M[i][0] - M[i][1] * a / b)
        assert not t - f * M[i][1] / (z * b)
        assert all(not M[k][j] for k in range(4) for j in range(2, 5) if j != k)
        # A rational primitive would be a linear combination of four
        # functions in each of two positions. The ninth row tests the target.
        rows = []
        for e in [F(1), z, 1 / (z + 1), 1 / (4 * z + 5)]:
            rows.extend(
                [
                    (diff(e) - lam * e, e / z),
                    (e * z * L, diff(e) + e * (W + 1 / z - lam)),
                ]
            )
        rows.append((s, t))
        mat = flint.nmod_mat(
            [[evaluate(v, j, P) for j in range(2, 7) for v in pair] for pair in rows], P
        )
        assert mat.rank() == 9
        print("Pole", i - 1, "obstruction rank", mat.rank(), "of 9")
    return A, V, U


def build():
    q, d, b = load_data()
    v, m = elliptic()
    A, V, U = minimality(m)
    r = v[4] / U
    q += 3 * r
    v[0] -= A * r
    v[2] -= 4 * V * r
    blocks = [([q], [[F(0)]])]
    blocks.extend(([w], [[F(-j.derivative(0), 2 * j)]]) for w, j in zip(d, discs))
    blocks.extend([cubic(b), (v[:4], [row[:4] for row in m[:4]])])
    return blocks


def primitive(row):
    gcd = one * 0
    lcm = one
    for f in row:
        gcd = gcd.gcd(f.n)
        lcm = lcm * (f.d // lcm.gcd(f.d))
    return [F(f.n // gcd * (lcm // f.d)) for f in row]


def eliminate(rows):
    n = len(rows) - 1
    rows = [
        primitive(r + [F(int(i == j)) for j in range(n + 1)])
        for i, r in enumerate(rows)
    ]
    for i in range(n):
        assert rows[i][i]
        a = rows[i]
        for j in range(i + 1, n + 1):
            b = rows[j]
            d = b[i].n.gcd(a[i].n)
            r = b[i].n // d
            t = a[i].n // d
            rows[j] = primitive([F(t * v.n - r * w.n) for w, v in zip(a, b)])

    return [v.n for v in rows[-1][n:]]


def operator():
    rows = op(build())
    A = flint.nmod_mat([[evaluate(v, 2, P) for v in r] for r in rows[:-1]], P)
    assert A.det() == 5932498
    print("Cyclic determinant at z=2 modulo", P, int(A.det()))
    h = eliminate(rows)
    # Recheck all eleven identities after elimination.
    assert all(not sum(v * c for v, c in zip(col, h)) for col in zip(*rows))
    if h[11][(2, 0, 0, 0)] < 0:
        h = [-v for v in h]
    degrees = [v.degrees()[0] for v in h]
    assert degrees == [709] + list(range(717, 728))
    print("Polynomial degrees", *degrees)
    print(
        "Maximum coefficient bits",
        max(abs(int(c)).bit_length() for v in h for c in v.coeffs()),
    )
    d = [{int(i): int(c) for (i, j, k, l), c in v.terms()} for v in h]
    assert [min(a) for a in d] == [0] * 10 + [1, 2]
    const = 81039319408703648563200
    assert [d[9][0], d[10][1], d[11][2]] == [63 * const, 25 * const, 2 * const]
    print("Multiplier for (k+1)...(k+9)(k+7)(2k+9)", const)
    print("Operator SHA256", sha256(expansion(d).encode()).hexdigest())
    return d


def expansion(d):
    return "".join(
        ",".join(str(v.get(j, 0)) for j in range(max(v) + 1)) + "\n" for v in d
    )


if __name__ == "__main__":
    if sys.argv[1:] == ["--expand"]:
        import contextlib

        with contextlib.redirect_stdout(sys.stderr):
            d = operator()
        print(expansion(d), end="")
    else:
        assert not sys.argv[1:]
        operator()
