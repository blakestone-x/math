import sympy as s
import itertools, math
r,u,v=s.symbols('r u v',positive=True)
rho=1-v
th=(u-1)/(2*v*u)
m=v*u+rho*u*u
# 1-2vth=1/u and conditional cumulant log L1=.5 log u+rho th u.
I=s.Rational(1,2)*(u-1-s.log(u))+rho*(u-1)**2/(2*v)
assert s.simplify(th*m-(s.log(u)/2+rho*th*u)-I)==0
assert s.simplify(s.diff(I,u)-th*s.diff(m,u))==0
assert s.simplify(s.diff(th,u)/s.diff(m,u)-1/(2*v*u*u*(v+2*rho*u)))==0
# Gaussian entropy and variance for the joint quadratic log likelihood.
w,g=s.symbols('w g')
def E(p):
 p=s.Poly(s.expand(p),w,g)
 def mom(k): return 0 if k%2 else (1 if k==0 else s.factorial2(k-1))
 return s.expand(sum(c*mom(i)*mom(j) for (i,j),c in p.terms()))
c=(rho/v)*(u-1)**2
A=s.symbols('A',real=True) # cross coefficient before wg
l=((u-1)*g*g+2*A*w*g+c*w*w)/2
assert s.simplify(E(l)-s.log(u)/2-I)==0
V=E(l*l)-E(l)**2
V=s.expand(V).subs(A**2,rho/v*(u-1)**2*u)
assert s.simplify(V-((u-1)**2+2*rho/v*(u-1)**2*u+c*c)/2)==0
# Endpoint expansion residual and inverse relation across rational rho and u.
N=0
for vv in (s.Rational(1,10),s.Rational(1,2),s.Rational(9,10),s.Integer(1)):
 for uu in (s.Rational(1,5),s.Rational(4,7),s.Integer(1),s.Rational(5,3),s.Integer(4)):
  mm=m.subs({v:vv,u:uu})
  if vv<1:
   recovered=(s.sqrt(vv**2+4*(1-vv)*mm)-vv)/(2*(1-vv))
  else: recovered=mm
  assert s.simplify(recovered-uu)==0
  assert (th.subs({v:vv,u:uu})<1/(2*vv))==True
  N+=1
print('LEGENDRE, DERIVATIVE, STRICT CONVEXITY: exact symbolic PASS')
print('JOINT GAUSSIAN LOG-LIKELIHOOD MEAN AND VARIANCE: exact symbolic PASS')
print('POSITIVE ROOT AND TILT DOMAIN:',N,'exact cases PASS')
