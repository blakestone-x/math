import sympy as s
from sympy.matrices.normalforms import smith_normal_form
from random import Random
from itertools import combinations_with_replacement
x,y,z=s.symbols('x y z')
rng=Random(3801)
def chain(a,b,Wform):
 h=len(a); assert len(b)==h+1
 W=sum(b)-sum(a)
 assert all(b[i+1]>=a[i] and (b[i]-a[i])%2==0 and (b[i+1]-a[i])%2==0 for i in range(h))
 BB=s.zeros(h,h+1)
 for i in range(h): BB[i,i]=x**((b[i]-a[i])//2);BB[i,i+1]=y**((b[i+1]-a[i])//2)
 AA=[0]*(h+1)
 starts=[sum(b[i]-a[i] for i in range(j)) for j in range(h+1)]
 for (k,kk),v in s.Poly(Wform,x,y).terms():
  assert k+kk==W
  j=next(j for j in range(h+1) if starts[j]<=k<=starts[j]+b[j])
  AA[j]+=(-1)**h*v*x**(k-starts[j])*y**(b[j]-k+starts[j])
 S=s.diag(*AA).row_join(BB.T).col_join(BB.row_join(s.zeros(h)))
 assert s.expand(S.det(method='domain-ge')-Wform)==0
 assert BB.subs({x:0,y:1}).rank()==h and BB.subs({x:1,y:0}).rank()==h
 return S
cases=[([2],[6,4]),([6,4],[8,6,4]),([3,1],[7,5,3]),([4,4,2],[6,6,4,2]),([1,1,1],[3,3,3,1])]
for a,b in cases:
 W=sum(b)-sum(a)
 F=sum(rng.randrange(-4,5)*x**k*y**(W-k) for k in range(W+1))
 S=chain(a,b,F)
 print("chain PASS",a,b,"degree",W,"size",S.rows)
N=0
for h in range(1,5):
 for a in combinations_with_replacement((2,4,6),h):
  a=a[::-1]
  for b in combinations_with_replacement((0,2,4,6,8),h+1):
   b=b[::-1]
   if not all(b[i+1]>=a[i] for i in range(h)): continue
   W=sum(b)-sum(a); starts=[sum(b[i]-a[i] for i in range(j)) for j in range(h+1)]
   assert set(range(W+1))==set(k for j in range(h+1) for k in range(starts[j],starts[j]+b[j]+1))
   N+=1
print("interval coverage exact PASS",N)
# Rank-two examples in full projective charts, arbitrary repeated orders.
A,B,C=5,3,1
F=x**2*y**4
c=x+y # root -1 avoids F
b=y**3 # F(-1,1)=1, need i
b=s.I*b
aa=s.div(F+b*b,c,x)[0]
assert s.expand(aa*c-b*b-F)==0
T=s.Matrix([[aa,b],[b,c]])
assert s.expand(T.det()-F)==0
g=x*y # adds one to both at zero/infinity
Tg=g*T
for X,Y,expected in [(z,1,(1,3)),(1,z,(1,5))]:
 A0=Tg.subs({x:X,y:Y})
 vals=[s.Poly(v,z).as_dict().keys() for v in A0 if v!=0]
 lo=min(min(k[0] for k in ks) for ks in vals)
 total=min(k[0] for k in s.Poly(s.expand(A0.det()),z).as_dict())
 assert (lo,total-lo)==expected
 print("rank2 local Smith order PASS",expected)
