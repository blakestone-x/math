"""Exact checks for the count of tree ties. Requires Python 3.10+ and SymPy."""
from fractions import Fraction as Fr
from math import comb, factorial

import sympy as S


r, s = S.sqrt(2), S.sqrt(3)
zeta = 4*r - 3*s
theta = (114 - 4*r - 12*s - 48*r*s)/3
alpha = (4*zeta - 5)/3
x, y = S.symbols("x y")


def norm1(expr, *symbols):
    return sum(abs(a) for a in S.Poly(expr, *symbols).coeffs())


def approximation():
    A = (487704*x*x*y - 24777232*x*x + 10188*x*y*y - 895632*x*y
         + 8617712*x - 2997*y**3 - 34758*y*y + 607596*y + 4283016)
    B = (650272*x**3 + 1200000*x*x + 11988*x*y*y - 1881072*x*y
         - 2509008*x + 351*y**3 - 48654*y*y - 101916*y - 4183560)
    assert Fr(46, 100) < zeta < Fr(47, 100) and -11 < theta < -10
    for g in (A, B):
        assert S.Poly(g, x, y).total_degree() == S.degree(g, y) == 3
        assert norm1(g, x, y) < 2**26
        for i in (1, -1):
            for j in (1, -1):
                sub = {x: 4*i*r - 3*j*s, y: (114-4*i*r-12*j*s-48*i*j*r*s)/3}
                assert g.subs(sub).expand() == 0
                assert g.diff(y).subs(sub).expand() == 0
        for derivative in (g.diff(x), g.diff(y, 2)):
            assert sum(abs(v)*16**sum(p) for p, v in
                       S.Poly(derivative, x, y).terms()) < 2**40
    quartic = x**4 - 118*x**2 + 25
    linear = 1698929*x - 856244
    resultant = S.resultant(A, B, y)
    assert S.expand(resultant + 73065140452604936208384*linear*quartic**2) == 0
    assert S.Poly(quartic, x).is_irreducible and quartic.subs(x, zeta).expand() == 0
    assert linear.subs(x, Fr(1, 2)) < 0
    # The extra factor is genuine. Find the common rational y exactly.
    extra = Fr(856244, 1698929)
    root = S.gcd(A.subs(x, extra), B.subs(x, extra))
    assert S.degree(root, y) == 1
    print("Auxiliary cubics vanish with vertical derivatives at 4 conjugate points.")
    print("Resultant:", S.factor(resultant))
    print("Residual common root:", extra, S.solve(root, y)[0])
    assert 120 + 360**2 < 2**18
    print("Rational factor above 1/2, quartic irreducible, derivative bounds verified.")


def score():
    K, V, J, d, e, h = S.symbols("K V J d e h")
    k, p, u = K/2, J/2, (4*J-V)/6
    n = 2*k*k + (h-5*k-12*u+16*p)/3
    D3 = (3*n*n + (3*k-6*k*k+6+12*u-24*p)*n + 4*k**3 - 6*k*k
          + (6*d-4)*k - 9*e + 12*u*k*k - 4*u**3 - (20+3*d)*u
          + 8*p**3 + (16+6*e)*p)
    G = (54*D3).expand()
    assert all(a.is_Integer for a in S.Poly(G).coeffs())
    assert S.Poly(G, K, V, J).total_degree() == 3 and G.coeff(J, 3) == -10
    P, L = S.symbols("P L")
    tau = (theta-h)/2
    U = (4*P-L-tau)/6
    c = (theta+2*L)/3
    Q = (6*r*P**2 - 12*alpha*P - 12*s*U**2 + 12*alpha*U
         + (8*r-12*s-7)*c + (6-3*s)*d + 6*r*e - 44*s - 14 + 48*r)
    R = (P**3 + (16+6*e-24*c)*P/2 - 4*U**3 + (12*c-20-3*d)*U
         + 3*c**2 + 6*c - 9*e)
    C = K*L + Q/2
    assert (G.subs({J: P+r*K, V: L+zeta*K+tau}) - 54*(K*C+R)).expand() == 0
    assert C.expand().coeff(P, 2) == 3*r-8*s/3
    assert abs(3*r-8*s/3) > Fr(1, 4)
    m = 0
    for dd in (0, 1):
        for ee in (0, 1):
            for hh in range(-18-dd, 3+dd):
                m += 1
                assert abs(tau.subs(h, hh)) < 16
                assert G.subs({d: dd, e: ee, h: hh}).coeff(J, 3) == -10
    assert m == 88
    print("Checked 54(3D) = 54(KC+R), integral cubic and J^3 coefficient in 88 shifts.")
    const = (s - 3*r)*alpha**2 - 44*s - 14 + 48*r
    completed = (6*r*(P-alpha/r)**2 - 12*s*(U-alpha/(2*s))**2
                 + (8*r-12*s-7)*c + (6-3*s)*d + 6*r*e + const)
    assert (Q-completed).expand() == 0 and const > -26
    assert 8*r-12*s-7 < -16 and theta/3 < Fr(-333, 100)
    assert -12*2*Fr(1, 2)**2 + 16*Fr(333, 100) - 26 > 20
    assert (1-abs(1-1/s))/2+Fr(7, 2**32) < Fr(1, 2)
    assert (1-abs(0-1/s))/2+Fr(7, 2**32) < Fr(1, 2)
    print("Completed squares and lower bound on -KL verified.")


def matrix_checks():
    # Universal triangular determinant, with no nonvanishing discriminant assumed.
    P, t, J, a, b, q, Z, z = S.symbols("P t J a b q Z z")
    m, n, o, p, w = S.symbols("m n o p w")
    C = z*P**2 + (a+b*x)*P + m + n*x + o*x**2
    full = ([x**i for i in range(5)] + [P*x**i for i in range(4)]
            + [x*x*C, x*P*C, C*C, C, x*C, P*C])
    monos = [x**i*P**j for j in range(5) for i in range(5-j)]
    mat = S.Matrix([[S.Poly(f, x, P).coeff_monomial(u) for u in monos] for f in full])
    assert mat.det() == z**7
    assert sum(i*(5-i) for i in range(5)) == 20
    G = -10*J**3 + (a+b*t)*J*J + (m+n*t+o*t**2)*J + p + w*t + z*t**3
    tail = [G, t*G/Z, (J-r*(x+q*t))*G]
    proj = S.Matrix([[S.Poly(f, t, J).coeff_monomial(u)
                      for u in (J**3, t*J**3, J**4)] for f in tail])
    assert proj.det() == -1000/Z
    assert comb(6, 2) == 15 and 15 - comb(3, 2) == 12
    print("Basis determinant:", mat.det(), "  coefficient extraction:", proj.det())
    print("Input scaling Z^20, output scaling Z^(-1), net exponent 19.")


def estimates():
    # Polynomial 1-norm bounds with ||L|| <= 180/X, ||K|| <= 2 X lambda.
    assert (4+1+16)/6 < 4 and (11+2)/3 < 5
    assert 12 + 24 + 24*4**2 + 24*4 + 47*5 + 6 + 12 + 88 + 14 + 96 < 2**12
    assert 1 + (22+24*5)/2 + 4*4**3 + (12*5+23)*4 + 3*5**2 + 6*5+9 < 2**12
    assert 360 + 2**11 < 2**12
    # Each division by a leading coefficient costs 4, plus an update by C.
    assert 1 + 4*2**12 < 2**15
    assert 4*(1+2**15+2**30)*2**12 < 2**46
    assert 46+15 <= 65
    # Perturbing the 3-by-3 determinant: <= 6*7 terms, at most two large entries.
    assert 42 * 2**65 < 2**71
    assert 72+5*4 < 16384
    assert 54**3 > 2
    assert factorial(12)*4**5*2**48 < 2**88
    assert 1000*4**7*2**88 < 2**112
    assert 3*112 + 19*58 + 57*4 < 2*16384
    print("Coefficient errors, evaluation bound and incompatible powers verified.")
    # A rational upper bound on log 300 from the positive exponential series.
    assert sum(Fr(571, 100)**i/factorial(i) for i in range(20)) > 300
    assert 10**8 * 2**20 * 10**14 * Fr(25, 4) * Fr(571, 100) + 18 < 375*10**27
    assert sum(Fr(comb(50000, j), 8192**j) for j in range(20)) > 400
    total = 375*10**27 * 88 * 50000 * 12 + 2
    assert total < 2*10**37
    print("Global count including two census ties is below", total)


if __name__ == "__main__":
    assert __debug__
    approximation()
    score()
    matrix_checks()
    estimates()
