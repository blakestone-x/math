"""Recompute cubic surfaces, line orbits and determinant estimates with SymPy."""
from math import factorial
import sympy as S
from sympy.polys.rings import ring

k, p, u, e, d, h = S.symbols('k p u e d h')
v, b, c, z, w = S.symbols('v b c z w')
F = (12*(-4*k*k*p + 3*k*k*u + 2*p**3 - u**3)
     + (6*h+28)*k*k + 8*k*p + 24*k*u - 128*p*p + 96*p*u
     + (18*d-7*h-42)*k + (18*e+8*h+144)*p - (9*d+12*h+132)*u
     + h*h+6*h-27*e)
special = {(0, 0, -2): (2, 0), (0, 0, 2): (1, 0),
           (1, 0, -2): (2, -S.Rational(1, 2))}


def line_orbits():
    f = F.subs({k:v*z+b, p:z, u:w*z+c}).expand()
    slope = f.coeff(z, 2).coeff(b)
    assert slope == 72*v*w-96*v
    assert S.expand(f.coeff(z, 3) - 12*((3*w-4)*v*v+2-w**3)) == 0
    intercept = -f.coeff(z, 2).subs(b, 0)/slope
    planes = [S.cancel(slope**2*f.coeff(z, j).subs(b, intercept)).expand()
              for j in (1, 0)]
    R, _, _, _ = ring('c,v,w', S.ZZ)
    T, W = ring('w', S.ZZ)
    counts = {}
    for j in (0, 1):
        for i in (0, 1):
            for a in range(-18-j, 3+j):
                sub = {d:j, e:i, h:a}
                g = F.xreplace(sub)
                eq = [g] + [g.diff(x) for x in (k, p, u)]
                prime = next(q for q in (7, 11, 13, 17, 19, 23, 29, 31, 37, 41)
                             if S.groebner(eq, k, p, u, modulus=q).polys[0].is_one)
                C, D = [R.from_expr(L.xreplace(sub)) for L in planes]
                assert C.degree(0) == 2 and D.degree(0) == 3
                A = C.resultant(D)
                rem = [T.zero, T.zero]
                m = A.degree(0)//2
                for (l, t), coeff in A.items():
                    rem[l%2] += coeff*W**t*(2-W**3)**(l//2)*(4-3*W)**(m-l//2)
                H = rem[0]**2*(4-3*W) - rem[1]**2*(2-W**3)
                divisor = (3*W-4)**12*(W**3-2)**4
                U, rest = divmod(H, divisor)
                assert rest == 0 and U.degree() == 27
                assert U.gcd((3*W-4)*(W**3-2)).degree() == 0
                factors = S.factor_list(U.as_expr())[1]
                degrees = tuple(sorted(int(S.degree(x)) for x, _ in factors))
                assert all(exp == 1 for _, exp in factors)
                if (j, i, a) in special:
                    assert degrees == (1, 10, 16)
                    b0, c0 = special[j, i, a]
                    assert g.subs({k:-z+b0, p:z, u:z+c0}).expand() == 0
                else:
                    assert degrees == (27,)
                counts[degrees] = counts.get(degrees, 0) + 1
                print(f'd={j} e={i} h={a:3}  smooth mod {prime:2}  slope factors {degrees}')
    assert counts == {(27,): 85, (1, 10, 16): 3}
    print('Line-orbit counts:', counts)


def algebra():
    K, V, J, T, x, y, Z, X = S.symbols('K V J T x y Z X')
    r, s = S.sqrt(2), S.sqrt(3)
    zeta = 4*r-3*s
    beta = (114-4*r-12*s-48*r*s)/9
    tau = (3*beta-h)/2
    alpha = (4*zeta-5)/3
    P = J-r*K
    L = V-zeta*K-tau*T
    U = (4*P-L-tau*T)/6
    C0 = beta*T+2*L/3
    Q = (6*r*P**2-12*alpha*P*T-12*s*U**2+12*alpha*U*T+(8*r-12*s-7)*C0*T
         + ((6-3*s)*d+6*r*e-44*s-14+48*r)*T**2)
    C = (K*L+Q/2).expand()
    R = (P**3+(16+6*e-24*C0)*P/2-4*U**3+(12*C0-20-3*d)*U
         +3*C0**2+6*C0-9*e).subs(T, 1)
    F0 = (18*F.subs({k:K/2, p:J/2, u:(4*J-V)/6})).expand()
    assert (F0-54*(K*C.subs(T, 1)+R)).expand() == 0
    assert all(a.is_Integer for a in S.Poly(F0).coeffs())
    E = -10*J**3+48*V*J**2-12*V**2*J+V**3-27*V*K**2
    assert S.Poly(F0-E, K, J, V).total_degree() == 2
    for j in (0, 1):
        for i in (0, 1):
            for a in range(-18-j, 3+j):
                sub = {d:j, e:i, h:a}
                assert abs(tau.subs(sub)) < 16
                assert max(abs(t) for t in S.Poly(F0.subs(sub)).coeffs()) < 2**16
    assert C.coeff(J, 2) == 3*r-8*s/3 and abs(C.coeff(J, 2)) > S.Rational(1, 4)
    for f in [P**2, P*L, L**2, C]:
        c0 = S.Poly(f, J, V, K, T).coeff_monomial
        assert (c0(J*K)+2*r*c0(J**2)+zeta*c0(J*V)).expand() == 0
    forms = [K**2, K*P, C, K*T, P**2, P*L, P*T, L**2, L*T, T**2]
    orig = [K**2, K*J, K*V, K*T, J**2, J*V, J*T, V**2, V*T, T**2]
    mat = S.Matrix([[S.Poly(f, J, V, K, T).coeff_monomial(m) for m in orig]
                    for f in forms])
    assert mat.det() == 1
    a, b = S.symbols('a b')
    core = a*L**2+b*L*T
    jac = S.hessian(core, (K, V, T))
    assert jac.det().expand() == 0
    assert all(t.expand().coeff(a) == 0 for t in jac.adjugate())
    assert (core-L*core.diff(V)+a*L**2).expand() == 0
    assert [(i, j, l) for i in range(4) for j in range(4) for l in range(4)
            if i+10*j+16*l == 27] == [(1, 1, 1)]
    expansion = S.expand(E.subs({K:x*X, J:r*x*X+y, V:zeta*x*X+Z/X})/(27*X))
    main = x*(2*x*Z+(6*r-16*s/3)*y**2)
    err = S.expand(expansion-main)
    assert S.limit(err, X, S.oo) == 0
    # Bound the error after substituting binary forms of coefficient
    # heights lambda, 8 and 120. Each cubic monomial costs at most 8.
    errsum = 0
    for (i, j, l), coeff in S.Poly(err, x, y, Z).terms():
        assert i <= 1
        powers = S.Poly(S.expand(coeff.subs(X, 1/X)), X)
        assert powers.eval(0) == 0
        errsum += 8*8**j*120**l*sum(abs(t) for t in powers.all_coeffs())
    assert errsum < 2**30
    print('Corrected score, determinant, conic cancellation and leading cubic verified.')


def bounds():
    from fractions import Fraction as Fr
    from math import comb
    # X >= 2^16384 and lambda = X^(1/8192).
    def dominated(log_constant, power):
        return log_constant + 2*power < 16384

    weights = (2, 1, -1, 1, 0, -1, 0, -2, -1, 0)
    assert sum(weights) == -1 and sum(max(0, j) for j in weights) == 4
    assert factorial(9)*2**(14*9) < 2**146
    assert dominated(200+3*205, 16) and dominated(800, 12)
    assert dominated(1400+2*1700+1, 20+2*24)
    assert 8*3*240 < 2**13
    assert 4*8*120**3 < 2**26
    assert 10*27**3*240**9 < 2**90
    assert dominated(30+90+19+13*27, 3+9+27)
    assert factorial(8)*2**(13*16) < 2**230
    assert 20*27*2**(16+23*3) < 2**100
    assert 2**(100+2+2*31) < 2**170
    assert factorial(3)*2**3*2**3 < 2**9
    assert factorial(6)*2**(9*5) < 2**60
    assert 3*factorial(3)*2*6**2 < 2**12
    assert 56+(75+170+18*230)+4*(8+16+8*230) < 12000
    assert 5+18*16+4*(1+8*16) == 809 and dominated(12000, 809)
    print('Cofactor, plane, pencil and denominator cutoffs verified.')
    assert 120*16**3 < 2**19 and 19 < 16384*(1-3*Fr(32, 100))
    assert 10*factorial(9)*4**10 < 2**45
    assert 45+9*2 < 16384*(10*Fr(901, 1000)-9)
    assert 16384*Fr(32, 100) > 5200 and 8192*Fr(32, 100) > 2600
    assert 120*32**2 < 2**17 and 360*32 < 2*2**13
    assert Fr(17, 5200)+Fr(1, 2600)-1-Fr(2, 9) < -Fr(121, 100)
    assert Fr(13, 5200)+Fr(1, 2600)-Fr(1, 9) < -Fr(1, 10)
    assert sum(Fr(comb(50000, j), 8192**j) for j in range(20)) > 400
    windows = 4*10**31*50000
    assert windows == 2*10**36 and windows*88*12 < 22*10**38
    print('Simultaneous approximation and absolute counts verified.')


if __name__ == '__main__':
    assert __debug__
    algebra()
    bounds()
    line_orbits()
