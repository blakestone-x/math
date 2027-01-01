import sympy as S
from itertools import combinations
from sympy import I, sqrt
def basis(n,i):return S.eye(n)[:,i]
def assertzero(A):assert all(S.simplify(x)==0 for x in A)
cases=0
for d in range(4,9):
 m=d-2
 for z in [S.Integer(2),S.Integer(d-1),S.Rational(7,2)]:
  q=1/(z+d-1);u=z*q;H=4*u*q/(u+q)
  edges=list(combinations(range(d),2));N=1+len(edges)
  flags={ij:basis(N,l+1) for l,ij in enumerate(edges)}
  e0=basis(N,0)
  K=[sqrt(u)*S.eye(d)]
  for i,j in edges:
   ei,ej=basis(d,i),basis(d,j)
   K.append(sqrt(q)*(ei*ej.T-ej*ei.T))
  fp=(basis(d,0)+I*basis(d,1))/sqrt(2);fm=fp.conjugate()
  def C(v):
   W=S.Matrix.hstack(*[k*v for k in K])
   return W.T*W.conjugate()
  C0=C(fp);C1=C(fm);CR=sum((C(basis(d,k)) for k in range(2,d)), S.zeros(N))/m
  h=(sqrt(q)*e0-I*sqrt(u)*flags[0,1])/sqrt(u+q)
  rows=[h]+[(flags[0,k]-I*flags[1,k])/sqrt(2) for k in range(2,d)]+[flags[i,j] for i,j in combinations(range(2,d),2)]
  P=S.Matrix.hstack(*rows)
  assertzero(P.H*P-S.eye(len(rows)))
  assertzero(C0*P)
  assertzero(P.H*C1*P-S.diag(*([H]+[q]*m+[0]*(m*(m-1)//2))))
  assertzero(P.H*CR*P-S.diag(*([H/4]+[q/m]*m+[2*q/m]*(m*(m-1)//2))))
  cases+=1
m,z,a=S.symbols('m z a')
A=(z+1)**2-m**2-16*z/(z+1)
B=z+1-m-4*z/(z+1);C=m-1+z/(z+1)
P=(m+1)*z**3+(m-6)*z**2-(m-1)*(m*m+9)*z-m*(m-1)**2
assert S.simplify((z+1)*(A*C+B**2)-P)==0
assert S.factor(P.subs(z,m-1))==-16*(m-1)**2
assert S.expand(P.subs(z,m+1)-4*(m*(m-2)*(m+1)+1))==0
v=(m+1)*(16*m+31)/(16*m+33)
p=S.Poly(S.cancel(P.subs(z,v)*(16*m+33)**3).subs(m,a+2),a)
assert p.all_coeffs()==[15360,258112,1700736,5460284,8464680,5002304,36272]
print('PASS:',cases,'exact circular Kraus kernel/compression checks; Fisher polynomial identity, root signs, 1/(32d) certificate')
