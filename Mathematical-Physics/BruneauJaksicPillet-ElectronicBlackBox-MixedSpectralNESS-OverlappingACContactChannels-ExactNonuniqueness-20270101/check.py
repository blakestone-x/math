import sympy as s
import numpy as np
b,x,y,e=s.symbols('b x y e',real=True)
F=b/(1-e**2*b*(x+s.I*y))
assert s.simplify(s.im(F)-e**2*b**2*y/((1-e**2*b*x)**2+e**4*b*b*y*y))==0
z=s.symbols('z',complex=True)
r=s.Rational(1,2); c=s.Rational(21,2)
FA=2/r**2*(-(z-c)+s.sqrt((z-c)**2-r*r))
assert s.simplify((r*r/4)*FA**2+(z-c)*FA+1)==0
print('CONTACT IMAGINARY-PART IDENTITY AND SEMICIRCLE QUADRATIC: exact symbolic PASS')
# Direct numerical comparison to a fine Gauss-Chebyshev quadrature for semicircle.
N=512;k=np.arange(1,N+1);nodes=10.5+.5*np.cos(k*np.pi/(N+1));weights=2/(N+1)*np.sin(k*np.pi/(N+1))**2
B=np.array([[0.,1.,0.],[1.,0.,1.],[0.,1.,0.]])
C=np.eye(3)[:,[0,2]]
eps=.005
n=0
for x0 in np.linspace(9.5,11.5,21):
 for y0 in (.1,.03,.01):
  zz=x0+1j*y0
  fa=2/.5**2*(-(zz-10.5)+np.sqrt(zz-10.5-.5)*np.sqrt(zz-10.5+.5))
  faq=np.sum(weights/(nodes-zz))
  assert abs(fa-faq)<1e-7
  RB=np.linalg.inv(B-zz*np.eye(3)); S=np.linalg.inv(B-zz*np.eye(3)-eps**2*fa*C@C.T)
  # Same Schur formula through the equivalent finite-rank Woodbury identity.
  W=RB+RB@C@np.linalg.inv(np.eye(2)-eps**2*fa*C.T@RB@C)@(eps**2*fa*C.T@RB)
  assert np.max(np.abs(W-S))<1e-12
  assert np.linalg.norm(S,2)<1
  n+=1
print('HIGH SEMICIRCLE TRANSFORM QUADRATURE AND SCHUR/WOODBURY:',n,'finite numeric cases PASS')
for x0 in np.linspace(10.01,10.99,29):
 fa=2/.5**2*(-(x0-10.5)+1j*np.sqrt(.5**2-(x0-10.5)**2))
 for b0 in (-.09,-.13,-.3):
  F0=b0/(1-eps**2*b0*fa);assert F0.imag>0
print('INTERIOR CONTACT AC DENSITY POSITIVITY: 87 finite cases PASS')
