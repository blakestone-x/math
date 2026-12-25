from fractions import Fraction as F
import random
rng=random.Random(251225)
def slack(x):a,b=x;return (a,b,a+1-b)
def basis(x): # a fixed measurable decomposition on D={(a,b):a>=0,b>=0,b<=a+1}
 a,b=x
 p=min(b,F(1)); t2=b-p;t1=a-t2
 assert 0<=p<=1 and t1>=0 and t2>=0
 return p,t1,t2
def clip(x,j):
 p,a,b=basis(x);a=min(a,j);b=min(b,j)
 return a+b,p+b
def point():
 p=F(rng.randrange(11),10)
 t1=F(rng.randrange(80),rng.randrange(1,15));t2=F(rng.randrange(80),rng.randrange(1,15))
 return t1+t2,p+t2
clipchecks=0;mixchecks=0
for _ in range(1500):
 x=point();old=clip(x,1);s1=slack(old)
 for j in range(1,11):
  u=clip(x,j);s=slack(u)
  assert all(0<=a<=b<=j*a for a,b in zip(s1,s))
  assert all(b>=a for a,b in zip(slack(old),s))
  old=u;clipchecks+=1
 a=point();y=point();sa=slack(a);sy=slack(y);I=[i for i,v in enumerate(sa) if v>0]
 B=F(1)
 for i in I:B*=min(sy[i],1)
 if not B:continue
 th=min([F(1,2)]+[sy[i]/(2*sa[i]) for i in I]);eta=min([F(1,2)]+[1/(2*sa[i]) for i in I])
 w=tuple((b-th*c)/(1-th) for b,c in zip(y,a))
 assert th>=eta*B and all(v>=0 for v in slack(w))
 assert tuple(th*c+(1-th)*d for c,d in zip(a,w))==y
 mixchecks+=1
print('PASS nonrectangular slack truncation',clipchecks,'two-point bounds',mixchecks)
