from fractions import Fraction as F
from itertools import product
checks=0;absent=0;repeated=0
for B,eigs in ((5,(1,5,-2)),(7,(-2,-3)),(4,(1,4)),(3,(1,-3,-1))):
 q=len(eigs);u=[F(i+1) for i in range(q)]
 for beta,eta,sign in product((0,1),(-2,0,2),(1,-1)):
  mu=[sign*t for t in eigs];c=sign*(F(eta)+sum(x*x/t for x,t in zip(u,eigs)))
  delta=int(bool(beta or sign*eta>0))
  for r in (20,40,80):
   lam=[F(1,B**k) for k in range(r)];S=sum(lam);L2=sum(x*x for x in lam)
   poles=sorted((x*t for x in lam for t in mu if t>0),reverse=True)
   ds=set(poles[-min(8,len(poles)):]) if poles else {F(1, B**(r+2))}
   for d in ds:
    if poles.count(d)>1:repeated+=1
    for fac in (F(7,8),F(9,8)):
     z=d*fac
     if poles and min(abs(z-t) for t in poles)<z/F(20):continue
     A=z-c*S-beta*beta*L2/z
     for x in lam:
      for t,ui in zip(mu,u): A-=x*x*ui*ui/(z-x*t)
     assert A and int(A<0)==delta,(B,r,d,beta,eta,sign)
     checks+=1;absent+=not poles
print('exact signed scalar Schur checks',checks,'absent-sign instances',absent,'repeated-pole instances',repeated)
