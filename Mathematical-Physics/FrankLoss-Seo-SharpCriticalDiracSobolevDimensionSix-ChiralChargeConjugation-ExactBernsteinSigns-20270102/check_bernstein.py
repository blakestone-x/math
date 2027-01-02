#!/usr/bin/env python3
"""Exact d6 scalar inequalities for critical Dirac-Sobolev extension.
No floating point. Uses SymPy for rational polynomial arithmetic, Fraction
for Bernstein coefficients, and a single exact split x in [0,1/2] U [1/2,1]
for the second X² coefficient. All other signs on the unsplit unit box.
"""
import sympy as S
from fractions import Fraction as F
from math import comb
x,u,o=S.symbols('x u o')
d=6;c=S.Rational(5,6)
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
lo,hi=S.Rational(1840,1000),S.Rational(1841,1000)
assert F(1840,1000)<F(75,128)*pl<F(75,128)*ph<F(1841,1000)
# h comparator coordinate x=(a/(1-a))^(1/5)
a=x**5/(1+x**5);m=a*(1-a);z=1-2*a
g=(1-x)*(1+x**5)/(2*(1+x**6))
w=(1+x**5)**6/(1+x**6)**5
def da(f):return S.diff(f,x)/S.diff(a,x)
positive('w concavity',-da(da(w)),5*x**4*(x**2+1)**7*(x**4-x**2+1)**7,
         variables=(x,))
L=(o-w+o*m*(S.Rational(1,3)+4*g*g))/(z+4*m*g)
resid=3/m*(o-w-z*L)-da(L)
num,den=S.fraction(S.factor(resid));assert S.Poly(num,o).degree()==1
den0=15*(x-1)**2*(x+1)**2*(x**2+1)**5*(x**2-x+1)**2*(x**2+x+1)**2*(x**4-x**2+1)**5*(x**4-x**3+x**2-x+1)
assert S.expand(den-den0)==0
for v in (lo,hi):
    low=min(bern(num.subs(o,v),(x,)))
    assert low>0
    print('eta >= 5/2 omega',v,'positive minimum',low)

# Remaining inequalities coordinate x=(a/(1-a))^(1/10)
a=x**10/(1+x**10);m=a*(1-a);z=1-2*a
g=(1-x**2)*(1+x**10)/(2*(1+x**12))
r=m*u*u;sr=x**5*u/(1+x**10)
q=x**8-x**4+1
p=x**8-x**6+x**4-x**2+1
A=S.Rational(3,2);tc=S.Rational(3,10)*(1/m+4*g*g)
C=(A-sr-2*r)*tc-g*g*(30*A+36*r)
D2=(16*g*g*r)**2*(m-r)
E=4*r*(c*z*g-c*A*g*g-g*g*m+(4*c+1)*g*g*r)
positive('E0 C',C,20*x**10*(x**4+1)**2*q**2)
positive('E0 E',E,12*(x**2+1)**2*(x**4+1)**2*q**2*p**2,
         (x-1)**2*u**2*(x+1)**2*x**10)
positive('E0 determinant',4*C*E-D2,20*(x**2+1)**2*(x**4+1)**4*q**4*p**2,
         (x-1)**2*u**2*(x+1)**2)

kappa=S.Rational(29,20);b=S.Rational(3,5);G=S.Rational(5,2)-kappa*30*g*g
wh=1+kappa-S.Rational(4205,1841)*(1-a);wj=1+kappa
ah=S.Rational(3,10)/a*(1+2*a*g)**2
aj=S.Rational(3,10)/(1-a)*(1-2*(1-a)*g)**2
W=wh-b*(sr+2*r);Wj=wj-b*(sr+2*r)
C=W*ah+Wj*aj+G-b*36*g*g*r
D2=(16*b*g*g*r)**2*(m-r)
E=S.Rational(1,9)*G*r+b*(4*c*z*g*r-4*g*g*m*r+(16*c+4)*g*g*r*r)
positive('F W',W,36820*(x**2+1)**2*p**2)
positive('F Wj',Wj,20*(x**2+1)**2*p**2)
positive('F C',C,368200*x**10*(x**4+1)**2*q**2,split=True)
positive('F E',E,360*(x**2+1)**2*(x**4+1)**2*q**2*p**2,u**2*x**10)
positive('F determinant',4*C*E-D2,
         33138000*(x**2+1)**2*(x**4+1)**4*q**4*p**2,u**2)
t=F(111,100);k=F(29,20)
assert t**6>F(1841,1000)
assert (1+k)*t**4-k*t**6-1>0
print('PASS d6 all exact scalar signs and volume endpoint.')
