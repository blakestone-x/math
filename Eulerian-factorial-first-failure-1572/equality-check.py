"""Exact checks for equality.md; SymPy 1.14.0."""
import sympy as S
q = S.Rational
a, w, s, delta = S.symbols("a w s delta", positive=True)
a0 = q(1,3)
v = (1+a)**2/(2*a)
c = S.sqrt(4/v-1)
d = (1-a)/(1+a)
g = -S.log(a)+2*v*a/(1+a)
H = g-v/2-S.log(3)
K = S.sqrt(c/d)/(2*v)
k = c/2
def at(f):
    return S.simplify(f.subs(a,a0))
def dv(f):
    return S.cancel(f.diff(a)/v.diff(a))

assert (at(v), at(c), at(d)) == (q(8,3), 1/S.sqrt(2), q(1,2))
assert at(K) == 3*2**q(1,4)/16
assert (at(H),at(dv(H)),at(dv(dv(H)))) == (0,0,-q(9,32))
assert at(dv(K)/K) == -q(15,16)
D = 2*v*w/(1+w)
derivs = []
for _ in range(4):
    D = w*D.diff(w)
    derivs.append(at(D.subs(w,a)))
assert derivs == [1, q(1,2), -q(1,8), -q(5,8)]
print("PASS exterior derivatives and logarithmic amplitude")

# Gaussian average of quartic term plus half the squared cubic.
correction = derivs[3]*(S.I*s)**4/24 + (derivs[2]*(S.I*s)**3/6)**2/2
G = S.exp(-at(d)*s*s/2)
C = S.integrate(correction*G,(s,0,S.oo))/S.integrate(G,(s,0,S.oo))
assert C == -q(65,192)
p = C+delta*at(dv(K)/K)+delta**2*at(dv(dv(H)))/2
R = S.sqrt(705)/9
center = -q(10,3)
assert S.expand(p-q(9,64)*(R**2-(delta-center)**2)) == 0
assert 0<R<3 and 0<at(k)<q(1,2)
assert S.simplify(at(k)*R-S.sqrt(705)/(18*S.sqrt(2))) == 0
assert at(1-v/2) == -q(1,3) and at(v*c/2) == 2*S.sqrt(2)/3
print("PASS Gaussian correction, risk interval, phase and density constants")
