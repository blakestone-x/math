"""Exact coefficient and saddle checks, SymPy 1.14.0."""
from math import factorial as fac, comb
import sympy as S

y, z = S.symbols("y z")
for n in range(2, 21):
    # [z^n] exp(-y z/(1-z)) directly by negative binomial expansion.
    coeff = sum((-y)**h*comb(n-1,h-1)/fac(h) for h in range(1,n+1))
    B = S.assoc_laguerre(n-1,1,y)
    assert S.cancel(B+n*coeff/y) == 0
    V = y*S.exp(-y/2)*B
    assert S.expand(V.diff(y,2)+(n/y-S.Rational(1,4))*V) == 0
    D = S.Poly(S.expand(V.diff(y)*S.exp(y/2)),y)
    assert D.degree() == n
    assert -D.nth(1)/D.nth(0) == n-S.Rational(1,2)
print("PASS Laguerre coefficient, ODE and checkpoint reciprocal sum, n=2..20")

# Oscillatory saddle: b = cot(alpha/2), v = 4/(1+b^2).
b = S.symbols("b", positive=True)
v = 4/(1+b*b)
theta = 2*S.atan(1/b)
f = theta + b*v/2
assert S.cancel(f.diff(b)/v.diff(b)-b/2) == 0
# At fixed v, phase derivative in alpha is 1-v*(1+b^2)/4.
assert S.cancel(-v*b/2*(-(1+b*b)/2)-b) == 0

# Exterior saddle at xi=-a; theta derivative corresponds to i*w*d/dw.
a, w = S.symbols("a w", positive=True)
v = (1+a)**2/(2*a)
d = (1-a)/(1+a)
D = 2*v*w/(1+w)
op = lambda p: w*p.diff(w)
assert S.cancel(op(D).subs(w,a)-1) == 0
assert S.cancel(op(op(D)).subs(w,a)-d) == 0
H = -S.log(a)+D.subs(w,a)-v/2-S.log(3)
Hp = S.cancel(H.diff(a)/v.diff(a))
Hpp = S.cancel(Hp.diff(a)/v.diff(a))
assert S.cancel(Hp-2*a/(1+a)+S.Rational(1,2)) == 0
assert S.cancel(Hpp+1/(v**2*d)) == 0
a0 = S.Rational(1,3)
v0 = v.subs(a,a0)
d0 = d.subs(a,a0)
c0 = S.sqrt(4/v0-1)
assert (v0,d0,c0) == (S.Rational(8,3),S.Rational(1,2),1/S.sqrt(2))
assert all(S.simplify(F.subs(a,a0)) == 0 for F in (H,Hp))
assert Hpp.subs(a,a0) == -S.Rational(9,32)
A = S.sqrt(2/(S.pi*c0))
K = 1/(v0*A*S.sqrt(2*S.pi*d0))
assert S.simplify(K-3*2**S.Rational(1,4)/16) == 0
assert S.simplify(c0/2*S.sqrt(-2/Hpp.subs(a,a0))-4/(3*S.sqrt(2))) == 0
print("PASS both saddles, Gaussian curvature, prefactor K and pair-count coefficient")
