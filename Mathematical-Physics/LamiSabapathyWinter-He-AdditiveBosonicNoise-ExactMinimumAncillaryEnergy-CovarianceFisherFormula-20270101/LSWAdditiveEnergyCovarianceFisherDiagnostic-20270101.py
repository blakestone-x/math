#!/usr/bin/env python3
"""Exact arithmetic checks for the additive Gaussian-dilation energy formula."""
import sympy as sp
F=sp.diag(3,1)
M=sp.Matrix([[2,1],[1,2]])
C=M*F*M
assert C*F!=F*C
# For 2x2 positive eigenvalues, tr(sqrt(P))^2=tr(P)+2sqrt(det(P)).
roottrace=sp.sqrt(sp.trace(C*F)+2*sp.sqrt((C*F).det()))
assert roottrace==sp.trace(M*F)==8
assert sp.trace(M.inv()*C)+sp.trace(M*F)==2*roottrace
assert sp.trace(C)+sp.trace(F)>2*roottrace
print("noncommuting covariance/Fisher optimum and geometric mean fixture: PASS")
b=sp.symbols('b', positive=True)
x=sp.symbols('x', real=True)
C_lap=2*sp.integrate(x*x*sp.exp(-x/b)/(2*b),(x,0,sp.oo))
F_lap=2*sp.integrate(sp.exp(-x/b)/(8*b**3),(x,0,sp.oo))
assert sp.simplify(C_lap-2*b*b)==0
assert sp.simplify(F_lap-1/(4*b*b))==0
assert sp.simplify(sp.sqrt(C_lap*F_lap)-sp.Rational(1,2)-(1/sp.sqrt(2)-sp.Rational(1,2)))==0
print("Laplace exact scale-free energy Cramér–Rao deficit: PASS")
F_gauss=sp.Rational(1,4)*C.inv()
assert C*F_gauss==sp.eye(2)/4
print("Gaussian zero-energy invariant fixture: PASS")
