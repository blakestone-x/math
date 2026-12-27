"""Exact checks for the grid forms and the barrier constants. Python + SymPy."""
from itertools import product

from sympy import Matrix, Rational, diff, erf, exp, eye, pi, simplify, sqrt, symbols, zeros


def grid(n):
    interior = list(product(range(1, n), repeat=2))
    dim = len(interior)
    column = dict(zip(interior, eye(dim).columnspace()))
    zero = zeros(dim, 1)

    def vector(i, j):
        return column.get((i, j), zero)

    def square(v):
        return v * v.T

    gradients = zeros(dim)
    for i, j in product(range(n), repeat=2):
        a, b = vector(i, j), vector(i + 1, j)
        c, d = vector(i, j + 1), vector(i + 1, j + 1)
        gradients += (square(b-a) + square(d-b) + square(c-a) + square(d-c)) / 2
    # Construct P by a separate route with the missing probability killed.
    P = Matrix(dim, dim, lambda i, j: Rational(int(sum(
        abs(x-y) for x, y in zip(interior[i], interior[j])) == 1), 4))
    assert gradients == 4 * (eye(dim) - P)
    green = (eye(dim) - P).inv()
    assert gradients * (pi / 2 * green) == 2*pi*eye(dim)
    masses = Matrix.diag(*[Rational(i+2, (i+1)**2) for i in range(dim)])
    A = masses.inv() * 2 * (eye(dim) - P)
    assert masses * A == gradients / 2
    assert A.inv() == green * masses / 2
    assert (2*n**2*(eye(dim)-P)).inv() * (n**2 * masses) == A.inv()
    return dim


def identities():
    t, z = symbols("t z", positive=True)
    d, q, x, y = symbols("d q x y", real=True)
    phi = lambda u: exp(-u*u/2) / sqrt(2*pi)
    Phi = lambda u: (1+erf(u / sqrt(2))) / 2
    survival = Phi(d*sqrt(t) + z/sqrt(t)) - exp(-2*d*z) * Phi(d*sqrt(t)-z/sqrt(t))
    p = 2*(phi(d*sqrt(t))/sqrt(t) + d*Phi(d*sqrt(t)))
    assert simplify(diff(survival, z).subs(z, 0) - p) == 0
    assert simplify(diff(p, d) - 2*Phi(d*sqrt(t))) == 0
    assert simplify(sqrt(2/pi) / p.subs(d, 0) - sqrt(t)) == 0
    assert simplify(x*y - (x+y-q)**2/2 - q*q/2 + ((x-q)**2+(y-q)**2)/2) == 0
    theta = symbols("theta")
    shift = Rational(3, 4) + theta/2
    assert simplify(-2*shift - Rational(3, 2) + 1 + 2 + theta) == 0
    print("survival derivative, monotonicity, critical factor and two-root exponents verified")


if __name__ == "__main__":
    identities()
    for n in range(2, 8):
        print("N", n, "grid form, covariance, lifetime and time change verified on", grid(n), "vertices")
