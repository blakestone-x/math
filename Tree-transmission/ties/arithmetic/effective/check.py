"""Exact algebra and bounds for the height theorem. Python 3.10+, SymPy."""
from math import factorial
from fractions import Fraction as Fr

import sympy as S
from sympy.polys.rings import ring

k, p, u, e, d, h = S.symbols('k p u e d h')
v, b, c, z, w = S.symbols('v b c z w')
r, s = S.sqrt(2), S.sqrt(3)
alpha = (-5+16*r-12*s)/3
beta = (114-4*r-12*s-48*r*s)/9
F = (12*(-4*k*k*p+3*k*k*u+2*p**3-u**3)
     + (6*h+28)*k*k+8*k*p+24*k*u-128*p*p+96*p*u
     + (18*d-7*h-42)*k + (18*e+8*h+144)*p - (9*d+12*h+132)*u
     + h*h+6*h-27*e)


def algebra():
    n = 2*k*k+(-5*k-12*u+16*p+h)/3
    D3 = (3*n*n+(3*k-6*k*k+6+12*u-24*p)*n+4*k**3-6*k**2
          + (6*d-4)*k-9*e+12*u*k**2-4*u**3-(20+3*d)*u
          + 8*p**3+(16+6*e)*p)
    assert S.expand(3*D3-F) == 0
    assert -2 < alpha < -1 and -S.Rational(17, 5) < beta < -3
    h0 = S.expand(3*beta+6*alpha/s-8*alpha/r)
    assert -S.Rational(77, 10) < h0 < -S.Rational(769, 100)
    for j in (0, 1):
        radius = 8+6*(1-abs(j-1/s))+S.Rational(300, 2**32)
        assert -19-j < h0-radius < -18-j and 2+j < h0+radius < 3+j
    print("Cubic F=9D and the two h intervals verified.")
    x, y, A, B = S.symbols('x y A B')
    normalized = S.expand(F.subs({k:1/(6*z), p:x/(6*z), u:y/(6*z)})*18*z**3)
    assert all(a.is_Integer for a in S.Poly(normalized).coeffs())
    G0 = A*(x*x-2)+B*(y*y-3)
    J = S.Matrix([normalized.subs(z, 0), G0]).jacobian([x, y]).subs({x:r, y:s})
    adj = S.Matrix([[s*B, 3], [-r*A, 4]])
    delta = 2*(4*s*B+3*r*A)
    assert (adj*J-S.eye(2)*delta).expand() == S.zeros(2)
    print("Integer normalization and inverse Jacobian verified.")


def line_polys(infinite):
    # If w is finite the direction is (v,1,w), otherwise (v,0,1).
    f = F.subs({k:v*z+b, p:c if infinite else z,
                u:z if infinite else w*z+c}).expand()
    lin = f.coeff(z, 2)
    slope = lin.coeff(b)
    assert slope == (72*v if infinite else 72*v*w-96*v)
    assert S.expand(f.coeff(z, 3) - 12*((3*v*v-1) if infinite
                       else ((3*w-4)*v*v+2-w**3))) == 0
    sub = {b:-lin.subs(b, 0)/slope}
    out = [S.cancel(slope**2*f.coeff(z, j).subs(sub)).expand() for j in (1, 0)]
    assert [S.degree(P, c) for P in out] == [2, 3]
    return out


def residual_lines():
    intercepts = S.solve([F.coeff(k, 2), F.coeff(k, 1)], [p, u])
    assert intercepts == {p:(-54*d+33*h+182)/120, u:(-27*d+9*h+56)/45}
    at_O = F.coeff(k, 0).subs(intercepts).expand()
    finite, infinite = line_polys(False), line_polys(True)
    R, _, _, _ = ring('c,v,w', S.ZZ)
    T, W = ring('w', S.ZZ)
    expected = (3*W-4)**6*(W**3-2)**2
    for j in (0, 1):
        for i in (0, 1):
            counts = [0, 0, 0]
            for a in range(-18-j, 3+j):
                sub = {d:j, e:i, h:a}
                assert at_O.xreplace(sub) != 0
                counts[0] += 1
                # Both opposite v values would have to annihilate the
                # cubic/quadratic resultant, hence both remainders vanish.
                C, D = [R.from_expr(L.xreplace(sub)) for L in finite]
                A = C.resultant(D)
                assert A and A.degree(0) >= 1
                rem = [T.zero, T.zero]
                m = A.degree(0)//2
                for (l, t), coeff in A.items():
                    rem[l%2] += coeff*W**t*(2-W**3)**(l//2)*(4-3*W)**(m-l//2)
                common = rem[0].gcd(rem[1]).primitive()[1]
                assert common == expected, (sub, common)
                counts[1] += 1
                C, D = [L.xreplace(sub) for L in infinite]
                A = S.resultant(C, D, c)
                assert S.resultant(A, 3*v*v-1, v) != 0
                counts[2] += 1
            print(f"d={j} e={i}  h={-18-j}..{2+j}   O / finite / infinite  {counts}")
    print("Every primitive gcd = (3*w-4)^6*(w^3-2)^2.")


def bounds():
    # Strict contraction and Cauchy coefficient bounds on the complex disc.
    assert Fr(24**2, 2**19) < Fr(1, 64)
    assert 38*Fr(1, 128)+1324*Fr(128, 2**19) < 1
    assert 76*Fr(1, 128)+1024*Fr(24, 2**19) < 1
    assert 24**2*2**19 < 2**29
    # Rows of extra equations and orders of the extra columns.
    exps = [sum([6, 6, 6, 5][:j])-sum(range(4-j, 5)) for j in range(5)]
    assert max(exps) == 13 and factorial(28)*4**28 < 2**160
    assert 29*4*2**160 < 2**167
    print("Cofactor weight differences =", exps)
    # Strict domination of the Taylor tail and upper bound after clearing.
    assert 669+29*89 < 3300 and 89*4 == 356
    assert 168+29*20 < 3300 and 20*4 < 356
    assert 3300+36*356 < 16384
    assert Fr(3300, 16384)+Fr(356, 450) < 1
    print("K <= 2^3300 H^356. Beyond the census H > K^(1/450) and H > 2^36.")
    # Bounds in the Evertse-Ferretti interval estimate.
    assert sum([2, 1, -1, 1, 0, -1, 0, -2, -1, 0]) == -1
    assert sum(Fr(5, 1)**i/factorial(i) for i in range(12)) > 120
    assert sum(Fr(6, 1)**i/factorial(i) for i in range(12)) > 300
    assert 3*10*Fr(5, 2)*5 < 400
    m = 10**8*2**20*10**14*Fr(25, 4)*6
    assert 88*(m+18) < 4*10**31
    assert 400**2 > 19*450 and factorial(9)*4**9 < 2**16384
    print("Separated sequence length < 4*10^31.")


if __name__ == '__main__':
    assert __debug__
    algebra()
    residual_lines()
    bounds()
