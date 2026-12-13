"""Independent series tests. Supply the expansion emitted by equation.py.
The long comparison integrates polynomial moments term by term, without
the first-order system. The small comparison uses census.cpp.
"""

from pathlib import Path
from math import comb
import sys
import flint
from flint import fmpz_poly, fmpq_series
from hashlib import sha256
from exact import folder, load_data, discs, Z, X, H, coeffs

LIMIT = 1024
flint.ctx.cap = LIMIT + 1


def series(v):
    return fmpq_series([v[(i, 0, 0, 0)] for i in range(v.degrees()[0] + 1)])


def evaluate(f):
    return series(f.n) / series(f.d)


def algebraic():
    q, d, b = load_data()
    r = evaluate(q)
    for f, dis in zip(d, discs):
        r += evaluate(f) * series(dis).rsqrt()
    # Small cubic root by Newton iteration from 0.
    z = fmpq_series([0, 1])
    x = fmpq_series([0])
    a, b1, c, d1 = z**3, 2 * z**3 - 2 * z**2 - z, z**3 - 3 * z**2 + 1, -(z**2)

    def h(x):
        return ((a * x + b1) * x + c) * x + d1

    for _ in range((LIMIT + 1).bit_length()):
        x -= h(x) / ((3 * a * x + 2 * b1) * x + c)
    assert x.prec > LIMIT and not h(x).length()
    return r + sum(evaluate(v) * x**i for i, v in enumerate(b))


def elliptic():
    # Expand G=2H/(z^2 sqrt(Q)) as a series in z with polynomial
    # coefficients in w, by its logarithmic derivative A G'=B G.
    U = H.n // Z**2
    V = H.d
    Q = (Z**2 * X - Z - 1) ** 2 - 4 * Z

    def by_z(poly):
        return [
            fmpz_poly([c[(0, i, 0, 0)] for i in range(c.degrees()[1] + 1)])
            for c in coeffs(poly, 0)
        ]

    A = by_z(2 * U * V * Q)
    B = by_z(
        2 * (U.derivative(0) * V - U * V.derivative(0)) * Q - U * V * Q.derivative(0)
    )
    assert A[0] == 4 and U.subs({0: 0}) == 1 and V.subs({0: 0}) == 2
    G = [fmpz_poly([1])]
    moments = [comb(2 * i, i) for i in range(LIMIT + 1)]
    out = [0, 0, 1]
    for n in range(1, LIMIT - 1):
        t = sum(b * G[n - j - 1] for j, b in enumerate(B[:n]))
        t -= sum(a * G[n - j] * (n - j) for j, a in enumerate(A[1:n], 1))
        g = t // (4 * n)
        assert g * (4 * n) == t and g.degree() <= n
        G.append(g)
        out.append(sum(m * c for m, c in zip(moments, g.coeffs())))
    return fmpq_series(out) / 2


def main(source):
    values = algebraic() + elliptic()
    assert values.prec > LIMIT
    assert all(values[i].denominator == 1 for i in range(LIMIT + 1))
    d = fmpz_poly([values[i].numerator for i in range(LIMIT + 1)])
    census = [
        list(map(int, row.split()))
        for row in (folder / "census.txt").read_text().splitlines()
    ]
    assert census == [[i, int(d[i])] for i in range(51)]
    print("Direct displacement automaton agrees through n=50")
    lines = Path(source).read_text()
    print("Operator SHA256", sha256(lines.encode()).hexdigest())
    polys = [fmpz_poly(list(map(int, line.split(",")))) for line in lines.splitlines()]
    assert len(polys) == 12 and polys[-1].degree() == 727
    g = d
    check = fmpz_poly()
    for v in polys:
        check += g * v
        g = g.derivative()
    assert check.truncate(LIMIT - 8) == 0
    print("All differential coefficients at z^0 through z^1015 vanish")
    print("d_0 through d_16", *list(d.coeffs())[:17])
    print("d_50", d[50])
    print("d_100", d[100])
    print("d_1024 mod 1000000007", int(d[LIMIT]) % 1000000007)
    print(
        "Counts SHA256",
        sha256(("".join(str(n) + "\n" for n in d.coeffs())).encode()).hexdigest(),
    )


if __name__ == "__main__":
    main(sys.argv[1])
