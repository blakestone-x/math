#!/usr/bin/env python3
"""Exact rational certificates behind the direct A202062 pole reduction."""
import sympy as s

z, U, x, y, r, h = s.symbols("z U x y r h")
t = 1 - z
c = 4 * z**2 / t
a2 = -2 * c + (t**2-z)**2 / t**2
a4 = c**2 + 2 * (t**2-z)*c*z/t**2
a6 = (c*z/t)**2
W = U**3 + a2*U**2 + a4*U + a6
Wprime = s.diff(W, U)
qs = (0, c, c/z)
J = s.cancel(U + sum(2 * Wprime.subs(U,q)/(U-q) + 4 * W.subs(U,q)/(U-q)**2 for q in qs))

Jx = s.cancel(J.subs(U,c/(1-t*x)))


B,B1,Bp,V,Q = s.symbols("B B1 Bp V Q")
u = x-1
d = 1-t*x
f = -t*x**2/z+x/z**2+(t**2+t-1)/(z**2*t*u)-1/(z*t*u**2)
D = d*B+z*f+t/z
H = s.cancel(Jx+c*D)
b = c*(z*B1-t+(1+t)/z)
assert s.cancel(H - (c*d*B-4*z**2*x+4*z/t+c/d-4*(z**2-z+1)/(t*x)+4/x**2)) == 0
assert s.cancel(H.subs({x:1,B:B1})-b) == 0

# At x=0 substitute the proven B(0), B'(0) Taylor jet.
Dred = z*t*u**2*V+z*x-1-z
assert s.cancel(z*t*u**2*D.subs(B,x*z/t+x**2*V)-x**2*d*Dred) == 0

# At x=1 substitute the proven B(1), B'(1) Taylor jet.
Hnum = s.cancel(t*x**2*d*(H-b))
assert s.cancel(Hnum-(4*z**2*x**2*d**2*B-4*z**2*t*x**3*d+4*z*x**2*d+4*z**2*x**2
    -4*(z**2-z+1)*x*d+4*t*d-x**2*d*(t*b))) == 0
jp = s.Poly(Hnum.subs({B:B1+u*Bp+u**2*Q,x:1+r}, simultaneous=False).expand(),r)
assert s.cancel(jp.nth(0)) == 0
assert s.cancel(jp.nth(1)-4*z**3*(z*(Bp+1)-t*B1)) == 0

# The normalized quotient (Bprime1 enters through the branching count).
Hred = (4*z**2*x**2*d**2*Q
    + 4*(B1*z**2*t*(1-3*z)+2*Bp*z**3*(2*z-1)+3*z**4-2*z**3-z**2+1)
    + u*4*z*(B1*z*t*(2-3*z)+Bp*z*(6*z**2-6*z+1)+3*z**3-4*z**2+1)
    + u**2*4*z**2*(B1*t**2+2*Bp*t*(1-2*z)+t**2)
    + u**3*4*z**2*Bp*t**2)
assert s.cancel(Hnum.subs(B,B1+u*Bp+u**2*Q)-u*4*z**3*(z*(Bp+1)-t*B1)-u**2*Hred) == 0
print("Verified the exact H decomposition, both normalizations, and the direct double-zero reduction.")
