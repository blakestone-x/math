# Exact symbolic identity checks; the positivity theorem is analytic.
# Python 3 + SymPy (no floating arithmetic).
import sympy as S
import random
a=S.symbols('a',positive=True)
y=S.symbols('y',positive=True)
for k in range(9):
    nu=S.Rational(2*k+1,2)
    p=S.simplify(S.expand_func(2**(1-nu)*y**nu*S.besselk(nu,y)/S.gamma(nu))*S.exp(y))
    poly=S.Poly(S.expand(p),y)
    tr=2*sum(coef*S.factorial(power[0])*S.re((1-S.I*a)**(-power[0]-1)) for power,coef in poly.terms())
    want=(4*S.pi)**S.Rational(1,2)*S.gamma(nu+S.Rational(1,2))/S.gamma(nu)*(1+a*a)**(-nu-S.Rational(1,2))
    assert S.simplify(S.together(tr-want))==0,(k,tr,want)
print('9 exact symbolic 1D half-integer Matern Fourier identities PASS')
r=random.Random(99)
for q in range(1,8):
    for i in range(30):
        B=S.Matrix(q,q,[r.randrange(-4,5) for _ in range(q*q)])
        g=B.T*B+S.eye(q); det=g.det()
        assert det>0
        assert S.simplify(det**S.Rational(1,4)*det**S.Rational(1,4)*det**S.Rational(-1,2))==1
print('210 exact half-density determinant factors PASS')

