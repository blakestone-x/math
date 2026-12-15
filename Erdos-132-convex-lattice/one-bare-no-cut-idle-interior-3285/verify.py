#!/usr/bin/env python3
"""Exact scalar guards. Requires SymPy for two rational polynomial identities."""
from fractions import Fraction as F
import sympy as s

x = s.symbols("x")
D=1+x
B=1-x
p=D*D-1
def H(Z,W):
    return (4*Z-(p-Z)**2)*(4*W-(p-W)**2)-(p+Z)**2*(p+W)**2
rows=[
    (3*x**9+22*x**8+59*x**7+40*x**6-146*x**5-156*x**4+327*x**3+44*x**2-43*x-6,
      4*x**5*(1+x)**2*(2+x)**4/((1-x)**4*(3+x)**2*(1+3*x)**2)),
    (4*x**7+16*x**6+7*x**5+24*x**4+126*x**3+21*x**2-15*x-3,
      16*x**3*(1+x)**2*(2+x)**2/((1-x)**2*(3+x)**2*(1+3*x)**2))
]
for i,(P,A) in enumerate(rows):
    k=(4*B*B-B**4/D**2)
    W=p*p if i%2==0 else B*B
    assert s.cancel(H(p*p/k,W)+P*A)==0
    assert sum(c*s.Rational(1,25)**e[0] for e,c in s.Poly(P,x).terms() if c>0)<1

# Independent rational bounds used by the two-exit and five-edge checks.
u=F(26,25)
P=u*u-1
assert (2+F(17,10))/4 > 1/u**2 and F(17,10)**2<3
assert u*u < 2*(1-P)
assert P/F(17,10)==F(48,1000)
assert F(867,1000)**2>F(3,4) and 1-F(183,200)**2>F(4,25)
assert (2-F(4,9))/(F(4,9)+P)>F(5,2)
assert (1+F(3,2)*P)/2<F(3,5)
assert F(867,1000)+P/(4*F(3,5))<F(11,12)
assert 1-F(2,5)**2/2>F(11,12)
assert F(9,20)-F(9,20)**3/6>F(5,12)
z,delta=s.symbols("z delta")
A=1-(z+delta/z)**2/4-(1-delta/z**2)**2*(1-z**2/4)
assert s.cancel(A-delta*(2*z**2-z**4-delta)/z**4)==0
print("PASS exact vacant-endpoint polynomials and two-exit scalar guards")
