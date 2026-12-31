from fractions import Fraction as F
from itertools import product
def inertia2(a,b,c):
    det=a*c-b*b
    if det<0:return 1
    if det>0:return 2 if a<0 else 0
    raise AssertionError('unexpected singular Schur')
checks=0;repeated=0
for B,taus in ((5,(1,5,2)),(7,(2,3)),(4,(1,4))):
 q=len(taus);u=[F(i+1) for i in range(q)];v=[F((-1)**i*(i+2)) for i in range(q)]
 for alpha,beta,eta in product((0,1),(0,1),(0,2)):
  c=F(eta)+sum(u[i]*v[i]/taus[i] for i in range(q))
  delta=2 if alpha and beta else int(bool(alpha or beta or eta))
  for r in (20,40,80):
   lam=[F(1,B**k) for k in range(r)];S=sum(lam);L2=sum(x*x for x in lam)
   poles=sorted((x*t for x in lam for t in taus),reverse=True)
   for d in set(poles[-min(8,q*r):]):
    if poles.count(d)>1: repeated+=1
    for fac in (F(7,8),F(9,8)):
     z=d*fac
     if min(abs(z-t) for t in poles)<z/F(20):continue
     a=z-beta*beta*L2/z;b=-c*S;c2=z-alpha*alpha*L2/z
     for x in lam:
      for t,ui,vi in zip(taus,u,v):
       den=z*z-(x*t)**2
       a-=x*x*ui*ui*z/den
       c2-=x*x*vi*vi*z/den
       b-=x*x*ui*vi*x*t/den
     assert inertia2(a,b,c2)==delta,(B,r,d,alpha,beta,eta)
     checks+=1
print('exact finite Schur inertia bracket checks',checks,'repeated-pole cases',repeated)
