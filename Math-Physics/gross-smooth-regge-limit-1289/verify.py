"""Symbolic identities for the two barriers and the exceptional pair."""
import sympy as s

X,t = s.symbols('X t', real=True)
r,c,lam,delta,tau = s.symbols('r c lam delta tau', positive=True)
def check(f):
    assert s.simplify(f)==0, f
def harmonic(f):
    check(s.diff(f,X,2)+s.diff(f,t,2))

R = r/2
v = 2*X/R+(t**2-X**2)/R**2
harmonic(v)
check(v.subs(X,0)-t**2/R**2)
check(v.subs(t**2,R**2-X**2)-(1+2*(X/R)*(1-X/R)))
check(s.limit((tau*r+s.log(4))*v,r,s.oo)-4*tau*X)
print("PASS: half-disk harmonicity, boundary values and limit.")

k = s.pi/(2*c*r)
v = s.sinh(k*X)*s.cos(k*t)/s.sinh(k*lam*r)
harmonic(v)
check(v.subs(X,0))
check(v.subs(t,c*r))
check(v.subs(t,-c*r))
check(v.subs(X,lam*r)-s.cos(k*t))
eta = delta*s.pi/(2*c*s.sinh(s.pi*lam/(2*c)))
check(s.limit(delta*r*v,r,s.oo)-eta*X)
print("PASS: rectangle harmonicity, boundary values and limit.")

a,h,y,E,g1,g2,du = s.symbols('a h y E g1 g2 du')
d = y*(1-y)
A = 1-a-h*y
Q = (E-1)*A+E*d*g2
ref = (E-1)*A.subs(y,1-y)+E*d*g1
check(ref-Q-(d*E*(g1-g2)-h*d.diff(y)*(E-1)))
E0 = A/(A-d*du)
check(Q.subs({E:E0,g2:-du}))
a2,h2 = s.symbols('a2 h2')
check(Q.subs({a:a2,h:h2})-Q-(E-1)*(a-a2+(h-h2)*y))
print("PASS: reflected ODE, exceptional cancellation and two-pair comparison.")
