#!/usr/bin/env python3
"""Exact elimination for long-middle one-shared two-novel radius row 32."""
import sympy as s

x,y=s.symbols("x y")
def diff(v,w): return [u-z for u,z in zip(v,w)]
def dot(v,w): return s.cancel(sum(u*z for u,z in zip(v,w)))
def norm(v): return dot(v,v)
def solve(v,w,r,t):
    D=2*(v[0]*w[1]-v[1]*w[0])
    return [s.cancel((r*w[1]-t*v[1])/D),s.cancel((v[0]*t-w[0]*r)/D)]
def A(t): return [(1-t*t)/(1+t*t),2*t/(1+t*t)]
def square_chord(t): return 4*t*t/(1+t*t)

z=(y-x)/(1+x*y)
A0=[1,0]
A1,A2,A3=A(x),A(z),A(y)
sa,sc,sd=map(square_chord,(x,z,y))

# Near-to-far P=(a+b,N2,delta,U), Q=(a,N1,N2,U).
P=solve(diff(A2,A0),diff(A3,A0),sc-sd,sc-1)
Q=solve(diff(A3,A0),diff(P,A0),1-sa,norm(P)-1)
residuals=[
    norm(diff(P,A0))-sc,
    norm(diff(Q,A0))-1,
    norm(diff(P,A1))-norm(diff(Q,A1)),
]
polys=[s.fraction(s.cancel(f))[0] for f in residuals]
degrees=[s.Poly(p,x,y).total_degree() for p in polys]
R1=s.resultant(polys[0],polys[1],y)
R2=s.resultant(polys[0],polys[2],y)
G=s.Poly(s.gcd(R1,R2),x).monic()
expected=s.Poly(x**60*(x*x+1)**26*(3*x*x-1)**8,x).monic()
assert not R1==0 and not R2==0 and G==expected and degrees==[12,26,28]
print("row 32 exact residual total degrees:",degrees)
print("resultant GCD up to scalar: x^60 (x^2+1)^26 (3*x^2-1)^8")
print("PASS: no common support in the physical domain 0<x<1/sqrt(3)")
