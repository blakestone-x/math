#!/usr/bin/env python3
"""Exact algebra check for the threshold's constant correction.
Requires SymPy; not a substitute for the analytic sign proof."""
import sympy as s
x,y,t,A=s.symbols('x y t A',real=True)
rt=s.sqrt(3)
q=x/(1+s.sqrt(1-x*x))
q1=-q*(1-s.sqrt(1-x*x))/(1-x*x)
M=1+2*t
Q=q.subs(x,2*y/M)
R=(q+x*s.diff(q,x)).subs(x,2*y/M)
X=t-y*Q
G=A*X**2-X-y*R
Hq=(q1/M).subs(x,2*y/M)
HR=((q1+x*s.diff(q1,x))/M).subs(x,2*y/M)
Ge=-(2*A*X-1)*y*Hq-y*HR
sub={A:8,y:rt/4,t:(rt-1)/2}
g1=s.simplify((-56*s.diff(G,A)+5*rt/4*s.diff(G,y)+Ge).subs(sub))
dG=s.simplify(s.diff(G,t).subs(sub))
shift=s.simplify(-g1/dG)
assert s.simplify(g1-(-s.Rational(56,9)-20*rt/9))==0
assert s.simplify(dG-20*rt/9)==0
assert s.simplify(shift-(1+14*rt/15))==0
print("H(theta*) =",g1)
print("G'(theta*) =",dG)
print("cutoff correction =",shift)
print("PASS exact symbolic identities")

