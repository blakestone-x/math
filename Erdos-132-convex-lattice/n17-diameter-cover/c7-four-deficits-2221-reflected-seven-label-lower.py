#!/usr/bin/env python3
"""Incompatibility of two C7 reflected rectangle collisions."""
import sympy as sp
r,C=sp.symbols('r C')
S=C+r-sp.Rational(1,2)
F=sp.Poly(2*((1-r*r)*(1-S*S)-(sp.Rational(1,2)+r*(C-sp.Rational(1,2)-r))**2),C)
G=sp.Poly(4*((1-C*C)*(1-S*S)-(C+r-C*S)**2),C)
H=sp.Poly(sp.resultant(F.as_expr(),G.as_expr(),C),r,domain=sp.QQ).primitive()[1]
P=sp.Poly(2048*r**11-4096*r**9+2688*r**7-192*r**6-672*r**5+192*r**4+88*r**3-40*r**2-16*r-1,r,domain=sp.QQ)
assert H in (P,-P)
coeff=[sum(P.nth(j)*sp.Rational(1,2)**j*sp.binomial(i,j)/sp.binomial(11,j) for j in range(i+1)) for i in range(12)]
assert all(x<0 for x in coeff)
print('primitive resultant degree',P.degree())
print('Bernstein coefficients on [0,1/2]:',coeff)
