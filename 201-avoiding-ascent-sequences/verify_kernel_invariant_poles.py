#!/usr/bin/env python3
"""Exact rational certificates for the A202062 kernel invariant.

Run with Python and SymPy. All cancellations and remainders are exact.
This does not prove the quadratic identity for the counting boundary.
"""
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

# Algebraic alternative to using the quotient elliptic curve to infer the three critical values:
# P is the cubic with leading coefficient one and second coefficient a2.
T = s.cancel(sum(2 * Wprime.subs(U,q) for q in qs))
S = s.cancel(sum(2*q*Wprime.subs(U,q) + 4*W.subs(U,q) for q in qs))
A4 = s.cancel(a4 - 5*T)
A6 = s.cancel(a6 - 4*a2*T - 7*S)
v = s.symbols("v")
P = v**3 + a2*v**2 + A4*v + A6
Qz = s.QQ.frac_field(z)
JN, JD = (s.Poly(e, U, domain=Qz) for e in s.fraction(J))
WU = s.Poly(W,U,domain=Qz)
p2, p4, p6 = (s.Poly(e,U,domain=Qz) for e in (a2,A4,A6))
der_num = JN.diff()*JD - JN*JD.diff()
assert (WU*der_num**2 - JD*(JN**3+p2*JN**2*JD+p4*JN*JD**2+p6*JD**3)).is_zero

# Work directly in the quadratic quotient to verify invariance under x-root exchange.
Jx = s.cancel(J.subs(U,c/(1-t*x)))
num, den = s.fraction(Jx)
K = z**2*x*y**2+(1-t*x)*(t-z*x)*y-t*x*(1-t*x)
F = s.QQ.frac_field(z,y)
K = s.Poly(K,x,domain=F)
num_rem = s.Poly(num,x,domain=F) % K
den_rem = s.Poly(den,x,domain=F) % K
assert not den_rem.is_zero
def lin(p):
    return p.nth(1), p.nth(0)
num1,num0 = lin(num_rem)
den1,den0 = lin(den_rem)
assert s.cancel(num1*den0 - num0*den1) == 0

# Pole and normalization data for the quadratic boundary identity.
u = s.symbols("u")
regularized = s.cancel(u**2 * Jx.subs(x, 1+u))
assert s.cancel(regularized.subs(u,0) - 4*z**2/t**2) == 0
assert s.cancel(s.diff(regularized,u).subs(u,0) + 4*z*(z**2-3*z+1)/t**2) == 0
assert s.cancel(s.diff(regularized,u,2).subs(u,0)) == 0
assert s.cancel(s.cancel(x**2*Jx).subs(x,0)-4) == 0
assert s.cancel(Jx.subs(z,0)+4*(x-1)/x**2) == 0

# The near-1 critical locations are regular after the square-root rescaling z=r²,x=1+rh.
Jscaled = s.cancel(Jx.subs({x: 1+r*h, z:r**2})/r)
N,D = s.fraction(Jscaled)
D0 = D.subs(r,0)
assert D0.subs(h,1) != 0 and D0.subs(h,-1) != 0
J0 = s.cancel(N.subs(r,0)/D0)
assert s.cancel(J0 + 4*(h+1/h)) == 0

# The B contribution vanishes from the leading term of the rescaled square root.
# Keep an indeterminate B for the diagonal counting series evaluated at x=1+rh.
B = s.symbols("B")
f = -t*x**2/z+x/z**2+(t**2+t-1)/(z**2*t*(x-1))-1/(z*t*(x-1)**2)
Dx = (1-t*x)*B+z*f+t/z
a = -c
assert s.cancel(Dx.subs({x:0,B:0})) == 0
assert s.cancel((z*s.diff(f,x)).subs(x,0) + z/t) == 0
assert s.cancel(Dx.subs(x,1/t)) == 0
assert s.cancel(s.cancel(z*Dx).subs(z,0)-x**2/(x-1)) == 0
assert s.cancel(u**2*(Jx-a*Dx).subs(x,1+u)).subs(u,0) == 0
assert s.cancel(u*(Jx-a*Dx).subs(x,1+u)).subs(u,0) == 0
assert s.cancel(s.cancel(Jx-a*Dx).subs(x,1)-c*(z*B-t+(1+t)/z)) == 0
dxscaled = s.cancel((a*Dx).subs({x:1+r*h,z:r**2})/r)
DN,DD = s.fraction(dxscaled)
assert DD.subs({r:0,h:1}) != 0 and DD.subs({r:0,h:-1}) != 0
D0 = s.cancel(DN.subs(r,0)/DD.subs(r,0))
assert s.cancel(D0+4/h) == 0
Q0 = s.cancel(J0-2*D0)
assert s.cancel(Q0+4*(h-1/h)) == 0
assert s.diff(Q0,h).subs(h,1) == s.diff(Q0,h).subs(h,-1) == -8

print("Verified J quotient cubic, x-root invariance, pole normalization, and rescaled leading values in exact rational arithmetic.")
