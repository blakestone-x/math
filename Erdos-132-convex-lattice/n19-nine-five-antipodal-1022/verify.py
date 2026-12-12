from itertools import product,combinations
from collections import Counter
from sympy import QQ
from sympy.polys.rings import ring
R,t=ring('t',QQ);one=R.one;z=R.zero
E=1+t*t;U=1-t*t;W=2*t
Z=[(one,z)]
for i in range(4):x,y=Z[-1];Z.append((U*x-W*y,W*x+U*y))
P=[(x*E**(4-i),y*E**(4-i))for i,(x,y)in enumerate(Z)];V=P+[(-x,-y)for x,y in P]
def norm(P):x,y=P;return x*x+y*y
def dist(P,Q):return norm((P[0]-Q[0],P[1]-Q[1]))
assert all(norm(P)==E**8 for P in V)
D=[]
for a,b in combinations(V,2):
 d=dist(a,b)
 if d not in D:D.append(d)
assert len(D)==9
A,B,C=V[:3];a,b=2*(B[0]-A[0]),2*(B[1]-A[1]);c,d=2*(C[0]-A[0]),2*(C[1]-A[1]);den=a*d-b*c
bad=[E,den,*D,*[x-y for x,y in combinations(D,2)]]
def strip(p,fs):
 for f in fs:
  if not f:continue
  while p and p.degree()>0:
   g=p.gcd(f)
   if g.degree()==0:break
   p=p.exquo(g)
 return p
stats=Counter();res=[]
for idx,(l,m,n) in enumerate(product(D,repeat=3)):
 X=(l-m)*d-b*(l-n);Y=a*(l-n)-(l-m)*c;g=X.gcd(Y).gcd(den);X=X.exquo(g);Y=Y.exquo(g);dd=den.exquo(g);dd2=dd*dd
 radius=norm((X,Y));rho=radius-E**8*dd2
 if not radius or not rho:stats['circle/center identity']+=1;continue
 G=strip(norm((X-A[0]*dd,Y-A[1]*dd))-l*dd2,bad+[dd,radius,rho])
 if G and G.degree()==0:stats['initial excluded']+=1;continue
 constraints=[]
 for Q in V[3:]:
  val=norm((X-Q[0]*dd,Y-Q[1]*dd));fs=[val-h*dd2 for h in D]
  if not any(not f for f in fs):constraints.append(fs)
 if not G:
  assert constraints,(idx,'generic extra')
  branches=[strip(f,bad+[dd,radius,rho])for f in constraints[0]];branches=[f for f in branches if f.degree()>0]
 else:branches=[G]
 for G in branches:
  for fs in constraints:
   F=one
   for f in fs:F=(F*f)%G
   G=G.gcd(F)
   if G.degree()==0:break
  if G.degree()>0:res.append((idx,str(G.monic())));print('RES',res[-1],flush=True)
 stats['compatibility processed']+=1
 if idx%50==0:print('PROGRESS',idx,dict(stats),'residual',len(res),flush=True)
print('DONE',dict(stats),'residual',len(res),flush=True)

assert idx==728 and not res
assert stats==Counter({'circle/center identity':21,'initial excluded':100,'compatibility processed':608})
print('PASS all729 exact old-anchor assignments: every extra point lies on original circle or atcenter.')
