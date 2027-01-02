#!/usr/bin/env python3
"""Exact scalar sign certificate for dimension-seven critical Dirac-Sobolev.
No floats. Exact rational Bernstein signs on [0,1] or [0,1]^2, with one
dyadic x subdivision for the second quadratic coefficient and determinant.
"""
import sympy as S
from fractions import Fraction as F
from math import comb
x,u,o=S.symbols('x u o')
d=7;c=S.Rational(6,7)
def frac(q):return F(int(q.p),int(q.q))
def bern(poly,vars,interval=(F(0),F(1))):
    if len(vars)==1:
        p=S.Poly(poly,vars[0]);N=p.degree();l,h=interval
        cs=[F(0)]*(N+1)
        for (i,),v in p.terms():
            for k in range(i+1):
                cs[k]+=frac(v)*comb(i,k)*l**(i-k)*(h-l)**k
        return [sum(cs[j]*F(comb(i,j),comb(N,j)) for j in range(i+1))
                for i in range(N+1)]
    p=S.Poly(poly,*vars);N,M=p.degree(vars[0]),p.degree(vars[1]);l,h=interval
    cs=[[F(0)]*(M+1) for _ in range(N+1)]
    for (i,j),v in p.terms():
        for k in range(i+1):cs[k][j]+=frac(v)*comb(i,k)*l**(i-k)*(h-l)**k
    bx=[[sum(cs[k][j]*F(comb(i,k),comb(N,k)) for k in range(i+1))
          for j in range(M+1)] for i in range(N+1)]
    return [sum(bx[i][k]*F(comb(j,k),comb(M,k)) for k in range(j+1))
            for i in range(N+1) for j in range(M+1)]
def positive(name,expr,denominator,factor=1,split=False,variables=(x,u)):
    num,den=S.fraction(S.factor(expr))
    assert S.expand(den-denominator)==0
    p=S.cancel(num/factor);assert S.denom(p)==1
    intervals=((F(0),F(1,2)),(F(1,2),F(1))) if split else ((F(0),F(1)),)
    low=min(min(bern(p,variables,j)) for j in intervals)
    assert low>0
    print(name,'positive minimum',low)
def atan_bounds(n):
    t=F(1,n);p=sum((-1)**j*t**(2*j+1)/F(2*j+1) for j in range(10))
    return p,p+t**21/F(21)
l5,h5=atan_bounds(5);l239,h239=atan_bounds(239)
pl=16*l5-4*h239;ph=16*h5-4*l239
lo,hi=S.Rational(1862,1000),S.Rational(1863,1000)
assert F(1862,1000)<F(1024,175)/ph<F(1024,175)/pl<F(1863,1000)
a=x**6/(1+x**6);m=a*(1-a);z=1-2*a
g=(1-x)*(1+x**6)/(2*(1+x**7));w=(1+x**6)**7/(1+x**7)**6
q=x**6-x**5+x**4-x**3+x**2-x+1
p=x**4-x**2+1
def da(f):return S.diff(f,x)/S.diff(a,x)
positive('w concavity',-da(da(w)),6*x**5*(x+1)**8*q**8,variables=(x,))
L=(o-w+o*m*(S.Rational(2,7)+4*g*g))/(z+4*m*g)
R=S.Rational(7,2)/m*(o-w-z*L)-da(L)
n,den=S.fraction(S.factor(R));assert S.Poly(n,o).degree()==1
den0=42*(x-1)**2*(x+1)**6*(x*x+1)*p*q**6*(x**6+x**5+x**4+x**3+x*x+x+1)**2
assert S.expand(den-den0)==0
H=(o-1)*(1-S.Rational(3,2)*a)
R2=da(H)-S.Rational(7,2)/m*(o-w-z*H)
n2,den2=S.fraction(S.factor(R2));assert S.Poly(n2,o).degree()==1
assert S.expand(den2-4*(x+1)**6*q**6)==0
for v in (lo,hi):
    low=min(bern(n.subs(o,v),(x,)));assert low>0
    print('eta >=3 omega',v,'positive minimum',low)
    low=min(bern(n2.subs(o,v),(x,)));assert low>0
    print('h upper omega',v,'positive minimum',low)
r=m*u*u;sr=x**3*u/(1+x**6)
A=S.Rational(3,2);tc=S.Rational(7,24)*(1/m+4*g*g)
C=(A-sr-2*r)*tc-g*g*(42*A+49*r);D2=(20*g*g*r)**2*(m-r)
E=4*r*(c*z*g-c*A*g*g-g*g*m+(4*c+1)*g*g*r)
positive('E0 C',C,48*x**6*(x+1)**2*q**2)
positive('E0 E',E,7*(x+1)**2*(x*x+1)**2*p**2*q**2,(x-1)**2*u**2*x**6)
positive('E0 det',4*C*E-D2,12*(x+1)**4*(x*x+1)**2*p**2*q**4,(x-1)**2*u**2)
k=S.Rational(46,25);b=S.Rational(4,5);G=3-42*k*g*g
wh=1+k-S.Rational(5178,1863)*(1-a)*(1-S.Rational(3,2)*a);wj=1+k
ah=S.Rational(7,24)/a*(1+2*a*g)**2
aj=S.Rational(7,24)/(1-a)*(1-2*(1-a)*g)**2
# Weighted cross estimate 2|<TH,TJ>| <= TH/5+5 TJ after multiplying sqrt(r).
W=wh-b*(sr/5+2*r);Wj=wj-b*(5*sr+2*r)
C=W*ah+Wj*aj+G-b*49*g*g*r
D2=(20*b*g*g*r)**2*(m-r)
E=S.Rational(4,49)*G*r+b*(4*c*z*g*r-4*g*g*m*r+(16*c+4)*g*g*r*r)
positive('F W',W,15525*(x*x+1)**2*p**2)
positive('F Wj',Wj,25*(x*x+1)**2*p**2)
positive('F C',C,372600*x**6*(x+1)**2*q**2,split=True)
positive('F E',E,1225*(x+1)**2*(x*x+1)**2*p**2*q**2,u**2*x**6)
positive('F det',4*C*E-D2,57054375*(x+1)**4*(x*x+1)**2*p**2*q**4,
         u**2,split=True)
t=F(1093,1000); k=F(46,25)
assert t**7>F(1863,1000)
assert (1+k)*t**5-k*t**7-1>0
print('PASS d7 exact scalar signs, h comparators, pi and volume endpoint.')
