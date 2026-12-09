#!/usr/bin/env python3
"""Exact ancillary identities for the /6 exceptional four-dimensional 3+2 chart."""
from itertools import combinations, product
import sympy as S

x,y,X,Y=S.symbols('x y X Y', real=True)
J=S.I
a=S.sqrt(3)
b=S.sqrt(2)
c=(S.sqrt(6)+b)/4
s=(S.sqrt(6)-b)/4
r=2-a
z=a/2+J/2
w=c+J*s
om=-S.Rational(1,2)-J*a/2
U=x+J*y
V=z*(X+J*Y)
def ex(v):return S.simplify(S.expand_complex(v))
def norm(v):return S.expand(v*S.conjugate(v))
def key(v):return S.expand(v)
def keys(seq):return {key(v) for v in seq}
def equal(f,g):assert ex(f-g)==0,(f,g)

equal(w*w,z)
equal(om*om,J*z)
equal(om**3,1)
equal(om,z**8)
equal(1+om,z**10)
m=[0,V-U,(om-1)*U,om*V-U,(om**2-1)*U]
u=[1,z,om,om*z,om**2]
# Reference block order 04,23,24,34,14 in the D4 atlas.
for (i,j),(h,k),q in (((0,4),(0,2),10),((2,3),(0,1),8),((2,4),(0,2),8),
                      ((3,4),(1,2),8),((1,4),(0,3),10)):
 equal(m[j]-m[i],z**q*(m[k]-m[h]))
print('five atlas midpoint equations; exactly four real degrees of freedom')

p0=ex((V-U)/w)
p1=ex((V-om*U)/w**3)
pp=ex((V-om**2*U)/z)
L0=c*(X-x)-s*(Y+y)
T0=s*(X+x)+c*(Y-y)
L1=c*(X+x)+s*(Y-y)
T1=-s*(X-x)+c*(Y+y)
P=X+y
Q=Y-x
equal(p0,L0+J*T0);equal(p1,L1+J*T1);equal(pp,P+J*Q)
R0=L0*L0+T0*T0
R1=L1*L1+T1*T1
RU=x*x+y*y;RV=X*X+Y*Y
F1=[s*s+RR+e*2*s*T for RR,T in ((R0,T0),(R1,T1)) for e in (-1,1)]
F2=[S.Rational(1,4)+3*RR+e*a*T for RR,T in ((RU,y),(RV,Y)) for e in (-1,1)]
F3=[S.Rational(1,2)+P*P+Q*Q+b1*P+b2*Q for b1,b2 in product((-1,1),repeat=2)]
F4=[S.Rational(3,4)+3*RR+e*3*T for RR,T in ((RU,x),(RV,X)) for e in (-1,1)]
F5=[c*c+RR+e*2*c*L for RR,L in ((R0,L0),(R1,L1)) for e in (-1,1)]
u=list(map(S.sympify,u))
geom=[norm(m[j]+e2*u[j]/2-m[i]-e1*u[i]/2)
      for i,j in combinations(range(5),2) for e1,e2 in product((-1,1),repeat=2)]
assert [len(keys(f)) for f in (F1,F2,F3,F4,F5)]==[4,4,4,4,4]
assert len(keys(geom))==20
assert keys(geom)==keys(F1+F2+F3+F4+F5)
print('40 cross squares exactly covered by five strata of four formal values')

mono=((y-r*X,Y+r*x),(y,Y),(P,Q),(x,X),(X-r*y,x+r*Y))
for A,B in combinations(mono,2):
 G=S.Matrix([list(S.expand(f).coeff(v) for v in (x,y,X,Y)) for f in A+B])
 assert S.simplify(G.det())!=0
equal((R0-R1).subs({y:r*X,Y:-r*x}),-4*c*c*(1-r*r)**2*X*x)
equal((R0-R1).subs({X:r*y,x:-r*Y}),-4*c*c*(1-r*r)**2*Y*y)
print('all ten pairs of monochromatic strata force the origin')

h=S.symbols('h',real=True,nonzero=True)
for e in (-1,1):
 D={x:h,y:e*h,X:-e*h,Y:h}
 assert len(keys([v.subs(D) for v in F1]))==3
 assert len(keys([v.subs(D) for v in F5]))==3
equal(r/(a*(1-r*r)),S.Rational(1,6))
assert S.simplify(1/(1-r*r)-1/(2*a)).is_positive
assert S.simplify(1/(a*(1-r*r))-1/(2*a)).is_positive
print('perpendicular diagonal case and exact 1/6 intra-short coincidence')

d=1/b-S.Rational(1,2)
L=S.sqrt(5+2*a)+b
alpha=(S.Rational(1,4)+d*d)/(L+2*a*d)
R=S.Rational(3,50)
assert S.simplify(R-alpha).is_positive
assert S.simplify(d-a*R).is_positive
assert all(S.simplify(t).is_positive for t in
 (S.Rational(1,2)-a*R-(s+2*R),1/b-2*R-(s+2*R),
  c-2*R-(S.Rational(1,2)+a*R),c-2*R-(1/b+2*R)))
print('exact radical radius bound and all four unaffected interval separations')
