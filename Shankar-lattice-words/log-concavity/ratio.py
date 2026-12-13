"""Exact proof that n! c_n is strictly log-concave, where
c_n=(a_n-d_n)/(2n+1)!.

Assumes the order-six recurrence in rec.py and the initial six terms
computed by unc.py. Requires SymPy and Python 3.10 or later.
"""
from math import comb, prod

from sympy import Matrix, Poly, QQ, Rational, cancel, symbols

from rec import P
from unc import lead


N = 1000
lam = [Rational(1), Rational(8, 9), Rational(5, 9), Rational(1, 9),
       Rational(4192038997487, 5921851938327)]
radius = [Rational(1, 10)] + [Rational(1, 200)] * 4
delta = sum(radius)
V = Matrix([[x**i for x in lam] for i in range(5)])
e = V.inv()[:, 4]


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def value(row, t):
    return sum(c * t**j for j, c in enumerate(row))


def initial():
    a = lead(5)
    require(len(P) == 7 and len(a) == 6, "wrong recurrence order")
    require(a == [1, 6, 41, 299, 2269, 17690], "initial terms")
    for n in range(N):
        num = -sum(value(P[j], n) * a[n+j] for j in range(6))
        den = value(P[6], n)
        z, r = divmod(num, den)
        require(den > 0 and r == 0 and z > 0, f"recurrence at {n}")
        a.append(z)
    d = []
    for n in range(len(a)):
        v = 2*(n+1)*(n+2)
        z, r = divmod(2**n * comb(2*n, n) * (v + 3*n), v)
        require(r == 0, f"nonintegral correction at {n}")
        d.append(z)
    b = [x-y for x, y in zip(a, d)]
    require(b[:4] == [0, 1, 11, 103] and min(b[1:]) > 0, "sign")
    for n in range(1, N+1):
        require((4*n-3)*b[n]**2 * (2*n+2)*(2*n+3) > 4*(n+1)*b[n-1]*b[n+1] * (2*n)*(2*n+1),
                f"log-concavity at {n}")
        require((2*n+1)*2**n*comb(2*n,n) <= 12*b[n], f"separated bound at {n}")
    require(N*N*d[N] < a[N], "initial correction bound")
    # Common factor 9**N cancels in the box inequalities.
    w = [Rational((N+j)*a[N+j], 9**j) for j in range(6)]
    X = V.inv() * Matrix([N*(y-x) for x, y in zip(w, w[1:])])
    for xi, ri in zip(X, radius):
        require(abs(xi) <= ri*w[0], "initial coordinate bound")
    print(f"Uniform margins and separated bounds at 1..{N}. Initial box and correction verified.")


def nonnegative(f):
    # Coefficients in powers of n-N, with exact rational arithmetic.
    return min(f.shift(N).all_coeffs()) >= 0


def absolute(f):
    g = -f if f.LC() < 0 else f
    require(nonnegative(g), "sign of transformed coefficient")
    return g


def invariant():
    n = symbols('n')
    t = Poly(n, n, domain=QQ)
    A = [Poly(9**j * value(row, n) * prod(n+i for i in range(7) if i != j),
              n, domain=QQ) for j, row in enumerate(P)]
    require(nonnegative(A[6]) and A[6].eval(N) > 0, "leading polynomial")
    G = [sum(A[j] * sum(x**i for i in range(j)) for j in range(7)) for x in lam]
    for i in range(5):
        B = [-sum(A)*t*e[i]]
        for j in range(5):
            B.append((A[6]*lam[i] if i == j else 0) - G[j]*e[i])
        row_bound = sum(absolute(f)*r for f, r in zip(B, [1] + radius))
        margin = (t-delta)*radius[i]*A[6] - (t+1)*row_bound
        require(nonnegative(margin), f"invariant row {i+1}")
        print(f"Row {i+1} verified, margin degree {margin.degree()}.")

    # Strict inequalities for the correction induction and the ratio test.
    def check_positive(f, name):
        num, den = cancel(f).as_numer_denom()
        for p in (num, den):
            q = Poly(p, n, domain=QQ)
            require(nonnegative(q) and q.eval(N) > 0, name)

    check_positive(9*(n-delta)/(n+1) - 8*(n+1)**2/n**2, "correction")
    lower = 9*(n-delta)*(1-(n+1)**-2)/((n+1)*(2*n+2)*(2*n+3))
    upper = 9*(n+delta)/((n+1)*(2*n+2)*(2*n+3)*(1-n**-2))
    check_positive((n+Rational(1,4))*lower - (n+2)*upper.subs(n, n+1), "successive ratios")
    print(f"Correction induction and successive ratio bounds verified for n >= {N}.")


if __name__ == '__main__':
    initial()
    invariant()
