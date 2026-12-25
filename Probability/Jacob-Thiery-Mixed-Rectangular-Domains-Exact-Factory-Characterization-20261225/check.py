from fractions import Fraction as F
import random, itertools
rng=random.Random(251225)
checks=0
for _ in range(2000):
 d=rng.randrange(5);b=rng.randrange(5)
 S={i for i in range(d) if rng.randrange(2)}
 face=[rng.randrange(3) for _ in range(b)] # 0 fixed0, 1 fixed1, 2 free
 x0=[F(rng.randrange(1,20),rng.randrange(1,10)) if i in S else F(0) for i in range(d)]
 p0=[F(v) if v!=2 else F(rng.randrange(1,10),10) for v in face]
 x=[F(rng.randrange(1,40),rng.randrange(1,20)) if i in S else F(rng.randrange(40),rng.randrange(1,20)) for i in range(d)]
 p=[F(rng.randrange(10),10) if v==0 else F(rng.randrange(1,11),10) if v==1 else F(rng.randrange(1,10),10) for v in face]
 pairs=[(F(1,2),F(1))]
 for i in S:pairs.append((F(1,2)/x0[i],min(x[i],1)))
 for j,v in enumerate(p0):
  if v>0:pairs.append((F(1,2)/v,p[j]))
  if v<1:pairs.append((F(1,2)/(1-v),1-p[j]))
 # actual theta uses x_i not min(x_i,1) in halfline ratios
 ratios=[F(1,2)]+[x[i]/(2*x0[i]) for i in S]+[p[j]/(2*v) for j,v in enumerate(p0) if v>0]+[(1-p[j])/(2*(1-v)) for j,v in enumerate(p0) if v<1]
 th=min(ratios); eta=min(a for a,z in pairs); B=F(1)
 for a,z in pairs:B*=z
 assert th>=eta*B>0
 wx=[(z-th*a)/(1-th) for z,a in zip(x,x0)];wp=[(z-th*a)/(1-th) for z,a in zip(p,p0)]
 assert all(y>=0 for y in wx) and all(0<=y<=1 for y in wp)
 assert all(th*a+(1-th)*y==z for a,y,z in zip(x0,wx,x)) and all(th*a+(1-th)*y==z for a,y,z in zip(p0,wp,p))
 checks+=1
 # test min inequality even beyond one for halfline
 for y,a in zip(x,x0):
  if a>0:assert y/(2*a)>=min(y,1)/(2*a)
print("PASS exact mixed two-point mean/face bound", checks)
