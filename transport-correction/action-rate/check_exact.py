"""Exact algebraic checks for the action-rate supplement.

Run with Python 3 and SymPy.  Assertions must be enabled.
"""
import sympy as s

if not __debug__:
    raise RuntimeError("assertions are required")


def zero(expr):
    assert s.simplify(expr) == 0, expr


r, k = s.symbols("r k", positive=True)
w = s.Function("w")(r)
d = lambda f, n=1: s.diff(f, r, n)
energy = lambda f, q: d(f, 2) ** 2 / q**2 + 2 * d(f) ** 2 + q**2 * f**2

# Half-line square identity, including its exact boundary derivative.
square = (d(w, 2) - 4 * d(w) / r + (6 / r**2 - 1) * w) ** 2
boundary = (
    -4 * d(w) ** 2 / r
    + 2 * (6 / r**2 - 1) * w * d(w)
    + (4 / r - 12 / r**3) * w**2
)
zero(square - energy(w, 1) + 8 * w**2 / r**2 - d(boundary))

u = r**2 * s.exp(-r) / s.sqrt(2)
zero(square.subs(w, u).doit())
zero(s.integrate(energy(u, 1), (r, 0, s.oo)) - 1)
zero(s.integrate(u**2 / r**2, (r, 0, s.oo)) - s.Rational(1, 8))

# Two-wall localization; the boundary term vanishes at a clamped wall and
# at the free midpoint because p and p' vanish together there.
p = (1 - 2 * r) ** 2
bd = (
    2 * p * d(p) * d(w) ** 2
    + 2 * p * d(p, 2) * w * d(w)
    + (d(p) * d(p, 2) - p * d(p, 3)) * w**2
) / k**2 + 2 * p * d(p) * w**2
zero(energy(p * w, k) - p**2 * energy(w, k) + 16 * p * w**2 - d(bd))
zero(bd.subs(r, s.Rational(1, 2)))
zero(bd.subs({w: 0, d(w): 0}))

# Exact dilation and the Laplace-mask transform of the kernel.
A = s.symbols("A", positive=True)
zero(energy(s.sqrt(A) * w.subs(r, r / A), k / A) - energy(w, k).subs(r, r / A) / A)
a = s.symbols("a", positive=True)
K = lambda t: 4 * t**3 * s.exp(-2 * t)
zero(K(r) * s.exp(-2 * a * r) - K((1 + a) * r) / (1 + a) ** 3)
zero(s.integrate(K(r) / r, (r, 0, s.oo)) - 1)

# Reciprocal Taylor cancellation and Lambert normalization.
x, delta = s.symbols("x delta", positive=True)
zero(1 / (x + delta) - 1 / x + delta - delta * (1 - x ** -2) - delta**2 / (x**2 * (x + delta)))
U, T, C = s.symbols("U T C", positive=True)
D0 = C / 4 - 1
zero((4 * (U - D0) + C - 4) / 2 - 2 * U)
zero(16 * U * (2 * U + 4) - 32 * U * (U + 2))

z = s.symbols("z", positive=True)
U0 = 1 / z + D0 - D0 * z
zero(s.series(U0 - 1 / z + s.log(U0 * z) - D0, z, 0, 2).removeO())
zero(
    s.series(
        s.sqrt(U0 * (U0 + 2)) - 1 / z - C / 4 - (s.Rational(1, 2) - C / 4) * z,
        z,
        0,
        2,
    ).removeO()
)

print("PASS half-line factorization and normalization")
print("PASS free-midpoint localization and exact dilation")
print("PASS kernel mask transform and reciprocal cancellation")
print("PASS Lambert conversion and first correction coefficient")
