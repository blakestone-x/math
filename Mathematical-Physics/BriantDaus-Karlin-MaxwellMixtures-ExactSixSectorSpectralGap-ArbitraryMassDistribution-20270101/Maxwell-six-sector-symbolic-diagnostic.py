#!/usr/bin/env python3
"""Exact polynomial checks; no finite-chaos computation replaces the proof."""
import sympy as S

x,z,u,t=S.symbols('x z u t', real=True)
y=1-x; delta=x*y
r2=x*x+y*y+2*delta*z; v=x+y*z
cases={(1,1):v,(2,0):r2,(2,2):(3*v*v-r2)/2,
       (3,1):r2*v,(3,3):(5*v**3-3*v*r2)/2,(4,0):r2*r2}
expected={(1,1):(x,S.Rational(1,2)),(2,0):(1-2*delta,S.Rational(1,2)),
          (2,2):(x*x,S.Rational(1,4)),
          (3,1):(x**3+S.Rational(5,3)*x*y*y,S.Rational(1,3)),
          (3,3):(x**3,S.Rational(1,8)),
          (4,0):(1-4*delta+S.Rational(16,3)*delta**2,S.Rational(1,3))}
for (k,l),expr in cases.items():
    A=S.factor(S.integrate(expr,(z,-1,1))/2)
    B=S.integrate(S.expand(u**S.Rational(k,2)*S.legendre(l,S.sqrt(u))),(u,0,1))
    assert S.expand(A-expected[k,l][0])==0 and B==expected[k,l][1]
    print('symbolic',k,l,'A=',A,'B/(2sqrt(delta))^k=',B)

# Exact rational finite probes of the inequality in equation (25), including
# extreme mass ratios and non-even profiles. No floating point comparisons.
def intlin(q):
    p=S.Poly(S.expand(q),z)
    return sum(c*S.Rational(1,j[0]+1) for j,c in p.terms() if j[0]%2==0)
def legpoly(k,l,rr,vv):
    coeffs=S.Poly(S.legendre(l,t),t).terms()
    return S.expand(sum(c*vv**j[0]*rr**((k-j[0])//2) for j,c in coeffs))
def rootfree_beta(k,l,profile):
    # q^{k/2}P_l(sqrt(q)) is polynomial in q because k,l have same parity.
    poly=S.Poly(S.legendre(l,t),t)
    q=(1-z)/2
    f=sum(c*q**((k+j[0])//2) for j,c in poly.terms())
    return intlin(profile*f)
profiles=[S.Integer(1),(1+z)**2,(1-z)**3,1+z*z,3+z]
xs=[S.Rational(1,10000),S.Rational(1,100),S.Rational(1,11),S.Rational(1,3),
    S.Rational(1,2),S.Rational(2,3),S.Rational(10,11),S.Rational(99,100),S.Rational(9999,10000)]
count=0
for X in xs:
    Y=1-X; d=X*Y
    rr=X*X+Y*Y+2*d*z; vv=X+Y*z
    for b in profiles:
        A40=intlin(b*rr**2)
        B40=(4*d)**2*rootfree_beta(4,0,b)
        for k in range(4,13):
            for l in range(k,-1,-2):
                A=intlin(b*legpoly(k,l,rr,vv))
                cB=rootfree_beta(k,l,b)
                assert abs(A)<=A40
                # Square coefficients to avoid odd-degree radicals.
                assert (4*d)**k*cB*cB <= B40*B40
                count+=1
print('exact mass/profile/high-degree coefficient comparisons:',count,'PASS')
print('All symbolic identities and exact rational probes PASS.')
