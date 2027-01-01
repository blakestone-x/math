#!/usr/bin/env python3
"""Exact symplectic and recurrence diagnostics for the mode-energy phase."""
import sympy as sp
J=sp.Matrix([[0,1],[-1,0]])
O=sp.diag(J,J); E=J
# Two commuting signal label directions represented by one ancillary mode.
B0=sp.Matrix([[1,0,0,0],[0,0,1,0]])
K=sp.BlockMatrix([[sp.zeros(4), O*B0.T*E],[B0,sp.zeros(2)]]).as_explicit()
Omega=sp.diag(O,E)
assert K.T*Omega+Omega*K==sp.zeros(6)
assert K**3==sp.zeros(6)
t=sp.symbols('t', real=True)
S=sp.eye(6)+t*K+t*t*K*K/2
assert sp.simplify(S.T*Omega*S-Omega)==sp.zeros(6)
X=S[:4,:4]; B=S[4:,:4]
assert B==t*B0
assert O-X.T*O*X==B.T*J*B
assert X[:,1]==sp.eye(4)[:,1] and X[:,3]==sp.eye(4)[:,3]
print("scarce-mode cross-generator exact symplectic column and fixed deterministic directions: PASS")
# Input dual linear mean-zero bit labels z1,z2, ancillary displacement y=J z/t.
z1,z2=sp.symbols('z1 z2', real=True)
u=sp.Matrix(sp.symbols('u1:5', real=True))
z=sp.Matrix([z1,z2])
y=J*z/t
assert sp.simplify((y.T*J*B*u)[0]-(z.T*B0*u)[0])==0
assert sp.simplify((y.T*y)[0]-(z1*z1+z2*z2)/t**2)==0
print("coherent ancillary displacement exact dual noise and t^-2 energy: PASS")
# Finite discrete binary characteristic: mean square on a full period.
s=sp.symbols('s', real=True)
assert sp.integrate(sp.cos(s)**2,(s,0,2*sp.pi))/(2*sp.pi)==sp.Rational(1,2)
print("binary recurrent characteristic mean-square fixture: PASS")
