#!/usr/bin/env python3
"""Exact scalar-gain PPT / non-EB example checks (not a substitute for proof)."""
import sympy as S
R = S.Rational
t, r, y = S.symbols("t r y", real=True)
n = y*r/4
lam = (r+1)/2
P = R(1,4)-R(2,5)*S.laguerre(1,2*t)+R(7,20)*S.laguerre(2,2*t)
assert S.expand(P) == R(1,5)-R(3,5)*t+R(7,10)*t**2
assert S.discriminant(P,t) == -R(1,5)
assert P.subs(t,R(3,7)) == R(1,14)
assert S.integrate(S.exp(-t)*P,(t,0,S.oo)) == 1
print("Wigner quadratic exact; minimum 1/14; integral 1")
u = n/(lam-1)-(n+1)/lam
up = -n/(lam-1)**2+(n+1)/lam**2
qratio = S.factor(1+R(11,10)*r*u+R(7,40)*r**2*(u*u+up))
num = 7*r**4*y*y+(-12*r**4+28*r**3-44*r**2)*y+8*r**4-24*r**3+64*r**2-88*r+40
assert S.cancel(qratio-num/(40*(r-1)**2*(r+1)**2)) == 0
assert S.factor(S.discriminant(num,y)+16*r**4*(5*r**4-3*r*r-51)) == 0
print("Scaled Fock coefficients exact; discriminant negative for r>=2")
p = [R(1,4),R(2,5),R(7,20)]
assert sum(p)==1 and sum(j*x for j,x in enumerate(p))==R(11,10)
g2=S.symbols("g2",positive=True)
assert S.solve(2/(1+g2)-R(11,10),g2)==[R(9,11)]
assert S.solve(2*g2/(1+g2)-R(11,10),g2)==[R(11,9)]
print("Scarce cutoff mean 11/10; non-EB interval (9/11,11/9) exact")
