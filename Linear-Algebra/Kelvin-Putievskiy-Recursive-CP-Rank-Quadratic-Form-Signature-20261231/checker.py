from itertools import permutations,product
from fractions import Fraction as Q
from collections import Counter
import sympy as S
C=Counter();ex={};checks=0
for pp in permutations(range(1,8)):
 g=(0,)+pp
 a,b,c=map(Q,(g[4],g[2],g[1]))
 d,e,f=g[6]-a-b,g[5]-a-c,g[3]-b-c
 h=g[7]-g[6]-g[5]-g[3]+a+b+c
 if h or not(d*e*f):continue
 t1=(a*f-b*e-c*d)/(2*d*e);t2=(b*e-a*f-c*d)/(2*d*f);t3=(c*d-a*f-b*e)/(2*e*f)
 assert a+d*t2+e*t3==b+d*t1+f*t3==c+e*t1+f*t2==0
 gamma=-(d*t1*t2+e*t1*t3+f*t2*t3)
 sign=(gamma*d*e*f>0)-(gamma*d*e*f<0);C[sign]+=1;ex.setdefault(sign,(g,d,e,f,gamma))
 for r in (1,2,3):
  for ds in product(range(2),repeat=3*r):
   direct=sum(8**s*g[4*ds[3*s]+2*ds[3*s+1]+ds[3*s+2]] for s in range(r))
   # After e_old = e_new + t e0, e_new evaluated at original digit = digit-t.
   # Original expression: gamma + pair interactions of (digit-t).
   got=sum(8**s*(gamma+d*(ds[3*s]-t1)*(ds[3*s+1]-t2)+e*(ds[3*s]-t1)*(ds[3*s+2]-t3)+f*(ds[3*s+1]-t2)*(ds[3*s+2]-t3)) for s in range(r))
   assert got==direct;checks+=1
print('binary zero-fixing permutation count',dict(C),'direct digit checks',checks,'examples',ex)
# Exact general q=2,3 independently constructed nonsymmetric pair matrices
# via three rational changes of contrasts, then recover normalization.
tests=0;entries=0
for q in (1,2,3):
 I=S.eye(q)
 for signs in ([1]*q,[-1]*q,[1]*(q-1)+[-1]):
  J=S.diag(*signs)
  for seed in range(1,5):
   X=[I.copy() for _ in range(3)]
   for i in range(3):
    for j in range(q-1):X[i][j,j+1]=S.Rational(seed+i+j,seed+i+j+1)
   # X transformations send A,B to J, C to J.
   A=X[0].inv()*J*X[1].T.inv();B=X[0].inv()*J*X[2].T.inv();C0=X[1].inv()*J*X[2].T.inv()
   Z=A.T.inv()*C0*B.inv();assert Z==Z.T and Z.det()!=0
   # Take Y1=J X1, which gives A,B=I, C=J. Check exact general construction.
   Y1=J*X[0];Y2=Y1.T.inv()*A.T.inv();Y3=Y1.T.inv()*B.T.inv()
   assert Y1*A*Y2.T==I and Y1*B*Y3.T==I and Y2*C0*Y3.T==J
   Y1=J*Y1
   assert Y1*A*Y2.T==Y1*B*Y3.T==Y2*C0*Y3.T==J
   a,b,c=[S.Matrix([S.Rational(seed+i+j,2+seed) for j in range(q)]) for i in range(3)]
   t1=J*(a-b-c)/2;t2=J*(b-a-c)/2;t3=J*(c-a-b)/2
   assert a+J*t2+J*t3==b+J*t1+J*t3==c+J*t1+J*t2==S.zeros(q,1)
   base=S.Rational(seed-2,3)
   gamma=base-(t1.T*J*t2+t1.T*J*t3+t2.T*J*t3)[0]
   # independent evaluation of all finite tensor coordinates after shift.
   for i,j,k in product(range(q+1),repeat=3):
    kvec=lambda i:S.Matrix([int(i==x+1) for x in range(q)])
    u,v,w=map(kvec,(i,j,k))
    orig=base+(a.T*u+b.T*v+c.T*w+u.T*J*v+u.T*J*w+v.T*J*w)[0]
    u,v,w=u-t1,v-t2,w-t3
    got=gamma+(u.T*J*v+u.T*J*w+v.T*J*w)[0]
    assert orig==got;entries+=1
   tests+=1
print('general pair congruence and shift tests',tests,'entries',entries)
# Explicit rank-one complex CW certificates q=1..5, central δ=0,±1
# Use exact Gaussian/surd symbolic arithmetic; choose nonzero t_i², sum=δ.
ncheck=0
for m in range(1,6):
 for delta in (-1,0,1):
  if m==1 and delta==0:continue
  sq=[S.Integer(2)]*(m-1)+[S.Integer(delta-2*(m-1))]
  if not sq[-1]:sq[0]+=1;sq[-1]-=1
  assert sum(sq)==delta and all(sq)
  t=list(map(S.sqrt,sq))
  for i,j,k in product(range(m+1),repeat=3):
   got=S.Integer(0)
   for s,ts in enumerate(t,1):
    v=lambda a,b: (int(a==s)+b*ts*int(a==0))
    got+=(v(i,1)*v(j,1)*v(k,1)-v(i,-1)*v(j,-1)*v(k,-1))/(2*ts)
   want=delta if i==j==k==0 else int(sum(x==0 for x in (i,j,k))==1 and len(set(x for x in (i,j,k) if x))==1)
   assert S.simplify(got-want)==0;ncheck+=1
print('complex rank-one decomposition exact entries',ncheck)

