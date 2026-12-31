import sympy as s
import numpy as np
from itertools import product
z=s.symbols('z')
J=s.Matrix([[0,1],[1,0]])
rng=np.random.default_rng(261248704)
def build(c,u,v,E,B,r):
  h,w=E.rows,E.cols
  N=s.zeros(1+r*h,1+r*w);S=sum(B**k for k in range(r))
  N[0,0]=c*S
  for k in range(r):
    a=1+k*h;b=1+k*w;l=B**k
    N[0,b:b+w]=l*u.T;N[a:a+h,0]=l*v;N[a:a+h,b:b+w]=l*E
  return N
cases=0
for h,w,r in product((1,2,3),(1,2,3),(1,2,3)):
  B=(h+1)*(w+1)
  E=s.Matrix(h,w,[int(x) for x in rng.integers(-2,3,size=h*w)])
  u=s.Matrix([int(x) for x in rng.integers(-2,3,size=w)])
  v=s.Matrix([int(x) for x in rng.integers(-2,3,size=h)])
  c=int(rng.integers(-2,3));N=build(c,u,v,E,B,r)
  H=s.zeros(h+w);H[:h,h:]=E;H[h:,:h]=E.T
  C=s.zeros(2,h+w);C[0,h:]=u.T;C[1,:h]=v.T
  d=s.zeros(N.rows+N.cols);d[:N.rows,N.rows:]=N;d[N.rows:,:N.rows]=N.T
  P=d.charpoly(z).as_expr()
  S=sum(B**k for k in range(r)); V=z*s.eye(2)-c*S*J;fac=1
  for k in range(r):
    l=B**k;A=z*s.eye(h+w)-l*H
    f=A.det(method='domain-ge');fac*=f
    V-=l*l*C*A.inv()*C.T
  Q=s.cancel(fac*V.det())
  assert s.expand(P-Q)==0,(h,w,r)
  cases+=1
print('exact characteristic polynomial identities',cases)
for a,b in product((0,1),repeat=2):
  for eta in (0,2):
    E=s.diag(3,s.Rational(3,2),0);u=s.Matrix([1,2,b]);v=s.Matrix([-1,1,a])
    c=eta+(u.T*s.diag(s.Rational(1,3),s.Rational(2,3),0)*v)[0]
    delta=2 if a and b else 1 if a or b or eta else 0
    vals=[]
    for r in (1,2,3,5,8):
      M=np.array(build(c,u,v,E,4,r)).astype(float);sing=np.linalg.svd(M,compute_uv=False)
      vals.append(float(sing[2*r+delta-1]/1.5))
    print('diagnostic',a,b,eta,vals)
