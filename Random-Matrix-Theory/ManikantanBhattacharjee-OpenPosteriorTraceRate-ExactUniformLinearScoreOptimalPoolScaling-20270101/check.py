import sympy as s
import itertools
alpha,t,d=s.symbols('alpha t d',positive=True)
h=1/alpha
lam=alpha-t*alpha/(1+alpha)
assert s.simplify(lam*h*h+(lam+t-1)*h-1)==0
assert s.simplify(s.diff(lam,t)+1/(1+h))==0
A,B,C=s.symbols('A B C',nonnegative=True)
F=B/(1+A)
assert s.simplify(-B*s.diff(F,A)-2*C*s.diff(F,B)-(-2*C/(1+A)+B**2/(1+A)**2))==0
z,l,a,b=s.symbols('z l a b',positive=True)
f=(b+z/l**2)/(1+a+z/l)
assert s.simplify(s.diff(f,z)-((1+a)/l**2-b/l)/(1+a+z/l)**2)==0
H,h0,j=s.symbols('H h0 j',positive=True)
assert s.simplify(-j*(1/(1+H)-1/(1+h0))-j*(H-h0)/((1+H)*(1+h0)))==0
# Exact rank-one decrement and its spectral derivative for a deterministic rational test family.
n=0
for dx in (2,3,4):
 for k,l0 in itertools.product(range(1,5),(s.Rational(1,4),s.Rational(2,3),s.Integer(2))):
  X=s.Matrix(dx,dx,lambda i,j:s.Rational((i+1)*(j+2)+k*((i+2*j)%3),k+dx))
  G=X*X.T
  y=s.Matrix([s.Rational(i+k+1,k+1) for i in range(dx)])
  R=(G+l0*s.eye(dx)).inv()
  R1=(G+y*y.T/dx+l0*s.eye(dx)).inv()
  A0=(y.T*R*y)[0]/dx
  B0=(y.T*R**2*y)[0]/dx
  C0=(y.T*R**3*y)[0]/dx
  assert s.simplify((s.trace(R1)-s.trace(R))/dx+B0/(dx*(1+A0)))==0
  assert s.simplify((-s.trace(R1**2)+s.trace(R**2))/dx+(-2*C0/(1+A0)+B0**2/(1+A0)**2)/dx)==0
  n+=1
print('CHARACTERISTIC MP ROOT AND SPEED: exact symbolic PASS')
print('RATIONAL DECREMENT DERIVATIVE, KERNEL GAIN AND SIGNED DRIFT: exact symbolic PASS')
print('RANK-ONE TRACE AND PARAMETER DERIVATIVE IDENTITIES:',n,'exact cases PASS')
