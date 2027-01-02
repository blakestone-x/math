#!/usr/bin/env python3
"""Exact scalar sign certificate for the dimension-five Dirac-Sobolev theorem.
Requires SymPy. No floating point or numerical integration is used.
All polynomial signs are certified by exact Bernstein coefficients on [0,1] or
[0,1]^2. The analytic proof reduces to these eight polynomial inequalities,
one comparison residual at two rational endpoints, and w concavity.
"""
import sympy as S
from fractions import Fraction as F
from math import comb

x,u,o=S.symbols('x u o')
a=x**4/(1+x**4)
m=a*(1-a)
z=1-2*a
g=(1-x)*(1+x**4)/(2*(1+x**5))
w=(1+x**4)**5/(1+x**5)**4
r=m*u*u
sr=x**2*u/(1+x**4)
d=5
c=S.Rational(4,5)

def frac(q):
    return F(int(q.p),int(q.q))

def bern1(poly):
    p=S.Poly(poly,x)
    n=p.degree()
    cs=[frac(p.nth(j)) for j in range(n+1)]
    return [sum(cs[j]*F(comb(i,j),comb(n,j)) for j in range(i+1))
            for i in range(n+1)]

def bern2(poly):
    p=S.Poly(poly,x,u)
    n,k=p.degree(x),p.degree(u)
    cs=[[F(0)]*(k+1) for _ in range(n+1)]
    for (i,j),q in p.terms(): cs[i][j]=frac(q)
    b1=[[sum(cs[j][l]*F(comb(i,j),comb(n,j)) for j in range(i+1))
          for l in range(k+1)] for i in range(n+1)]
    return [[sum(b1[i][l]*F(comb(j,l),comb(k,l)) for l in range(j+1))
             for j in range(k+1)] for i in range(n+1)]

def rational_pi_bounds():
    # Machin's identity pi = 16 arctan(1/5)-4 arctan(1/239).
    # The upper/lower alternating Taylor sums bracket each arctangent.
    def bounds(n):
        t=F(1,n)
        p=sum((-1)**j*t**(2*j+1)/F(2*j+1) for j in range(10))
        return p,p+t**21/F(21)
    l5,h5=bounds(5); l239,h239=bounds(239)
    pl=16*l5-4*h239; ph=16*h5-4*l239
    assert F(314159,100000)<pl<ph<F(314160,100000)
    assert F(1810,1000)<F(256,45)/ph<F(256,45)/pl<F(1811,1000)
rational_pi_bounds()

def derivative_a(f):
    return S.diff(f,x)/S.diff(a,x)

# concavity of w; denominator strictly positive for 0<x<=1.
conc=S.factor(-derivative_a(derivative_a(w)))
num,den=S.fraction(conc)
assert S.expand(den-4*x**3*(x+1)**6*(x**4-x**3+x**2-x+1)**6)==0
assert min(bern1(num))>0
print('w concavity: positive univariate Bernstein minimum',min(bern1(num)))

# h(a) comparison subsolution bound eta>=2. Denominator positive on 0<x<1.
L=(o-w+o*m*(S.Rational(2,5)+4*g*g))/(z+4*m*g)
resid=S.factor(S.Rational(5,2)/m*(o-w-z*L)-derivative_a(L))
num,den=S.fraction(resid)
expected=10*(x-1)**2*(x+1)**4*(x**4+1)*(x**4-x**3+x**2-x+1)**4*(x**4+x**3+x**2+x+1)**2
assert S.expand(den-expected)==0
assert S.Poly(num,o).degree()==1
for ov in (S.Rational(1810,1000),S.Rational(1811,1000)):
    b=bern1(num.subs(o,ov))
    assert min(b)>0
    print('eta comparison omega',ov,': positive Bernstein minimum',min(b))

# For each expression, factor out only the explicit nonnegative monomial
# factors displayed in the analytic proof, and certify the residual strictly
# positive by ALL its Bernstein coefficients. Denominators are exactly the
# listed strictly positive expressions on 0<x<=1.
def sign(name,expr,factor,denominator):
    n,q=S.fraction(S.factor(expr))
    assert S.expand(q-denominator)==0
    p=S.cancel(n/factor)
    assert S.denom(p)==1
    bc=bern2(p)
    low=min(map(min,bc))
    assert low>0
    print(name,'degrees',S.Poly(p,x,u).degree(x),S.Poly(p,x,u).degree(u),
          'min positive Bernstein coefficient',low)

# A E0 + div Y, A=3/2.
A=S.Rational(3,2)
tc=S.Rational(5,16)*(1/m+4*g*g)
C=(A-sr-2*r)*tc-g*g*(20*A+25*r)
D2=(12*g*g*r)**2*(m-r)
E=4*r*(c*z*g-c*A*g*g-g*g*m+(4*c+1)*g*g*r)
q=x**4-x**3+x**2-x+1
sign('E0_C',C,1,32*x**4*(x+1)**2*q**2)
sign('E0_E',E,(x-1)**2*u**2*x**4,5*(x+1)**2*(x**4+1)**2*q**2)
sign('E0_det',4*C*E-D2,(x-1)**2*u**2,8*(x+1)**4*(x**4+1)**2*q**4)

# E1+E0+(2/5)div Y, using eta>=2, h <= omega-1, h>=0.
b=S.Rational(2,5)
G=2-20*g*g
wh=2-S.Rational(3244,1811)*(1-a)
wj=2
ah=S.Rational(5,16)/a*(1+2*a*g)**2
aj=S.Rational(5,16)/(1-a)*(1-2*(1-a)*g)**2
W=wh-b*(sr+2*r)
Wj=wj-b*(sr+2*r)
C=W*ah+Wj*aj+G-b*25*g*g*r
D2=(12*b*g*g*r)**2*(m-r)
E=S.Rational(4,25)*G*r+b*(4*c*z*g*r-4*g*g*m*r+(16*c+4)*g*g*r*r)
sign('F_W',W,1,9055*(x**4+1)**2)
sign('F_Wj',Wj,1,5*(x**4+1)**2)
sign('F_C',C,1,14488*x**4*(x+1)**2*q**2)
sign('F_E',E,u**2*x**4,25*(x+1)**2*(x**4+1)**2*q**2)
sign('F_det',4*C*E-D2,u**2,45275*(x+1)**4*(x**4+1)**2*q**4)

# 1 <= s <= omega^(1/5) < 113/100 and
# 2s^3-s^5-1 >= 0 on this interval (increase then decrease).
t=F(113,100)
assert t**5>F(1811,1000)
assert 2*t**3-t**5-1>0
print('PASS: all exact pointwise signs, omega and volume endpoint.')
