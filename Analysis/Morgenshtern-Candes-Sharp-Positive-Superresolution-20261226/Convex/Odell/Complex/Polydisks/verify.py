"""Exact identities for the odd-degree and exceptional-set proofs.
Run with Python 3 and SymPy. These tests do not prove the general theorems.
"""
from math import gcd
import sympy as S

t, s = S.symbols("t s", real=True)
i = S.I
f, g = (1+i)/4, (-1+i)/4
phases = [(-1,0),(0,-1),(0,1),(1,0),(1,1),(0,0)]


def D(q, z):
    return S.expand((1+q*z)*(1+S.conjugate(q)*z))


def numerator(a, b, z):
    p = 1+i*z
    for j,q in [(a,f),(b,g)]:
        p *= (1+q*z)**(1+j)*(1+S.conjugate(q)*z)**(1-j)
    return S.expand(p)


def phases_check():
    P = [numerator(a,b,s) for a,b in phases]
    denominator = D(f,s)*D(g,s)
    C = [S.expand(S.re(p*S.conjugate(p.subs(s,t)))) for p in P]
    for p,c in zip(P,C):
        assert S.expand(p*S.conjugate(p)-(1+s**2)*denominator**2) == 0
        den = denominator*S.sqrt(1+s**2)
        derivative = c.diff(s)*den-c*den.diff(s)
        assert S.simplify(derivative.subs(s,t)) == 0
    B = S.Matrix([[c.subs(t,0).coeff(s,k) for c in C]
                  for k in (0,2,3,4,5)])
    assert B[:,:5].det() == -S.Rational(9,8192)
    weights = S.Matrix([13,13,3,3,4])/36
    assert B[:,:5]*weights == B[:,5]
    assert S.expand(sum(w*c.subs(t,0) for w,c in zip(weights,C))-denominator)==0
    print("Six unimodular phases, stationary derivatives, determinant -9/8192")
    print("Center solution (13, 13, 3, 3, 4)/36 verified in every coefficient")
    # All C_j have the two common full denominators removed here.
    total = D(f,t)*D(f,s)*(C[0]-C[3])+D(g,t)*D(g,s)*(C[1]-C[2])
    d = S.Rational(1,8)
    W = denominator*denominator.subs(s,t)
    assert S.expand(total-2*(s-t)**2*(1+d*t*s)*W) == 0
    p = 1+t*s
    L = (1+t*t)*(1+s*s)
    assert S.expand(C[5]-p*W) == 0
    assert S.expand(total/2+(p*(1+d*t*s)-d*L)*C[5]-(1-d)*L*W) == 0
    print("Separable transverse identity verified as a bivariate polynomial")


def norms_check():
    x, T, A = S.symbols("x T A")
    assert S.hessian(1+t*t+s*s, (t,s)).det() == 4
    assert S.eye(3).rank() == 3
    count = 0
    for a in range(1,17):
        for b in range(1, 14, 2):
            if gcd(a,b) != 1:
                continue
            assert S.resultant(x**b-T**a, A+x, x)==A**b+T**a
            assert S.gcd(1+T**a, a*T**(a-1)) == 1
            if a % 2:
                assert S.rem(1+T**a, 1+T, T)==0
            count += 1
    print(count, "odd-denominator norm identities, simple factors and parity checks")


if __name__ == "__main__":
    phases_check()
    norms_check()
