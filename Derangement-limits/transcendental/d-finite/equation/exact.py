"""Exact rational arithmetic and the data for the scalar equation.
Requires Python 3.10+ and python-flint 0.9.0. All checks need assertions.
"""

from pathlib import Path
from flint import fmpz_mpoly_ctx, fmpz_mpoly

if not __debug__:
    raise SystemExit("Enable assertions.")
folder = Path(__file__).resolve().parent
ctx = fmpz_mpoly_ctx.get(("z", "x", "t", "p"))
Z, X, U, V = ctx.gens()
one = ctx.constant(1)


def pol(x):
    return x if isinstance(x, fmpz_mpoly) else ctx.constant(x)


class F:
    def __init__(self, n, d=one):
        n = pol(n)
        d = pol(d)
        assert d
        if not n:
            n, d = one * 0, one
        elif d != one:
            g = n.gcd(d)
            if d.leading_coefficient() < 0:
                g = -g
            if g != one:
                n, d = n // g, d // g
        self.n = n
        self.d = d

    def __add__(self, b):
        if not isinstance(b, F):
            b = F(b)
        if not b.n:
            return self
        if not self.n:
            return b
        g = self.d.gcd(b.d)
        return F(self.n * (b.d // g) + b.n * (self.d // g), self.d * (b.d // g))

    __radd__ = __add__

    def __sub__(self, b):
        return self + (-b)

    def __rsub__(self, b):
        return -self + b

    def __neg__(self):
        return F(-self.n, self.d)

    def __mul__(self, b):
        if not isinstance(b, F):
            return F(self.n * b, self.d)
        return F(self.n * b.n, self.d * b.d)

    __rmul__ = __mul__

    def __truediv__(self, b):
        if not isinstance(b, F):
            return F(self.n, self.d * b)
        return F(self.n * b.d, self.d * b.n)

    def __rtruediv__(self, b):
        return F(self.d * b, self.n)

    def __pow__(self, n):
        return F(self.n**n, self.d**n) if n >= 0 else F(self.d ** (-n), self.n ** (-n))

    def __bool__(self):
        return bool(self.n)

    def __repr__(self):
        return f"({self.n})/({self.d})"


z, x, u, v = map(F, ctx.gens())


def coeffs(poly, k):
    l = [{} for _ in range(poly.degrees()[k] + 1)]
    for m, c in poly.terms():
        l[m[k]][m[:k] + (0,) + m[k + 1 :]] = c
    return [ctx.from_dict(r) for r in l]


def solve(A, b):
    n = len(A)
    rows = [
        list(map(lambda x: x if isinstance(x, F) else F(x), row + [rhs]))
        for row, rhs in zip(A, b)
    ]
    for i in range(n):
        k = next(j for j in range(i, n) if rows[j][i])
        rows[k], rows[i] = rows[i], rows[k]
        d = rows[i][i]
        rows[i] = [v / d for v in rows[i]]
        for k in range(n):
            if k != i and rows[k][i]:
                d = rows[k][i]
                rows[k] = [v - d * w for v, w in zip(rows[k], rows[i])]
    return [r[-1] for r in rows]


def reduce_mod(g, h, k=1):
    H = coeffs(h, k)
    n = len(H) - 1
    d = one
    m = [one * 0] * n
    for c in coeffs(g, k)[::-1]:
        t = m[-1]
        m = [a * H[-1] - b * t for a, b in zip([c * d] + m[:-1], H)]
        d *= H[-1]
    return [F(a, d) for a in m]


def proper(f, h):
    n = h.degrees()[1]
    M = [reduce_mod(f.d * X**i, h) for i in range(n)]
    b = reduce_mod(f.n, h)
    return solve(list(map(list, zip(*M))), b)


def diff(f, j=0):
    return F(f.n.derivative(j) * f.d - f.n * f.d.derivative(j), f.d**2)


def poly(a):
    return sum(v * x**i for i, v in enumerate(a))


discs = [
    1 - 4 * Z,
    Z**4 - 2 * Z**3 - Z**2 - 2 * Z + 1,
    Z**4 + 2 * Z**2 - 4 * Z + 1,
    -4 * Z**3 - 3 * Z**2 + 2 * Z + 1,
]
cubic_h = (
    Z**3 * X**3
    + 2 * Z**3 * X**2
    + Z**3 * X
    - 2 * Z**2 * X**2
    - 3 * Z**2 * X
    - Z**2
    - Z * X**2
    + X
)
D = X * (X - 4) * ((Z**2 * X - Z - 1) ** 2 - 4 * Z)
H = (
    z**2
    * (z**2 * x - 1)
    * (z**3 * x**2 + z**3 * x + 2 * z**2 * x - z**2 - z * x + 2 * z - 1)
    / (
        2
        * (z * x - 1)
        * (z**2 * x - z - 1)
        * (z**2 * x + z * x + 1)
        * (z - 1) ** 2
        * (z + 1) ** 2
    )
)


def load_data():
    data = []
    for line in (folder / "coefficients.txt").read_text().splitlines():
        label, n, d = line.split()

        def to_poly(c):
            return ctx.from_dict(
                {(i, 0, 0, 0): int(a) for i, a in enumerate(c.split(","))}
            )

        data.append(F(to_poly(n), to_poly(d)))
    assert len(data) == 8
    return data[0], data[1:5], data[5:]
