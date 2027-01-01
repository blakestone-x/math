import itertools,random,math,json
import numpy as np
from scipy.optimize import linprog
from fractions import Fraction
rng=random.Random(7140927)
fixtures=[]
for n in range(3,9):
 pairs=list(itertools.combinations(range(n),2))
 for j in range(35):
  E={tuple(sorted((v,rng.randrange(v)))) for v in range(1,n)}
  E.add(rng.choice([e for e in pairs if e not in E]))
  E.update(e for e in pairs if rng.random()<0.23)
  E=sorted(E);m=len(E);d=n+3*m
  A=[];h=[];eq=[];rhs=[]
  def row():return [0]*d
  for i,(u,v) in enumerate(E):
   b=n+i;pu=n+m+2*i;pv=pu+1
   for a in [u,v]:
    r=row();r[b]=1;r[a]=-1;A.append(r);h.append(0)
   r=row();r[u]=r[v]=1;r[b]=-1;A.append(r);h.append(1)
   r=row();r[pu]=r[pv]=1;r[b]=-1;A.append(r);h.append(0)
  for v in range(n):
   r=row();r[v]=-1;t=row();t[v]=-1
   for i,(u,w) in enumerate(E):
    if v in (u,w):
     other=w if v==u else u
     r[other]=-1;r[n+i]=1
     t[n+m+2*i+(v==w)]=1
   A.append(r);h.append(-1);eq.append(t);rhs.append(0)
  cost=([1]*n+[0]*(3*m)) if j%2 else [rng.randrange(-3,4) for _ in range(n+m)]+[0]*(2*m)
  s=linprog(cost,A_ub=A,b_ub=h,A_eq=eq,b_eq=rhs,bounds=[(0,1)]*d,method='highs')
  if not s.success:raise ValueError(s.message)
  z=[Fraction(float(x)).limit_denominator(10000) for x in s.x]
  assert all(sum(x*y for x,y in zip(r,z))<=b for r,b in zip(A,h))
  assert all(sum(x*y for x,y in zip(r,z))==b for r,b in zip(eq,rhs))
  K=math.lcm(*(x.denominator for x in z))
  if K<=64:fixtures.append([n,E,K,[int(K*x) for x in z]])
with open('fixtures.json','w') as f:json.dump(fixtures,f,separators=(',',':'));f.write('\n')
print(len(fixtures),max(f[2] for f in fixtures))
