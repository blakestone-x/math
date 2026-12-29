from itertools import product
from fractions import Fraction as F
from collections import Counter
from math import isqrt
P=[(1,1,3),(1,1,0),(1,3,0),(4,3,3),(0,3,3),(3,0,0),(3,4,0),(3,0,4),(0,3,1),(0,0,1),(4,0,1),(0,4,1),(4,2,3),(0,2,3),(0,0,3),(3,0,3),(0,3,0),(0,0,0),(2,0,0),(2,4,0),(4,0,2),(0,0,2),(0,4,2),(3,1,2)]
E=list(zip(P,P[1:]));seen={};rad=Counter();pairs=0
for i,(a,b) in enumerate(E):
 d=tuple(y-x for x,y in zip(a,b));j=next(j for j,x in enumerate(d) if x)
 for q in product(range(4),repeat=3):
  t=F(q[j]-a[j],d[j])
  if 0<=t<=1 and all(F(x)+t*y==z for x,y,z in zip(a,d,q)):seen.setdefault(q,[]).append(i)
 n=sum(x*x for x in d);k=max(k for k in range(1,isqrt(n)+1) if n%(k*k)==0);rad[n//(k*k)]+=k
 for c,f in E[:i]:
  v=tuple(y-x for x,y in zip(c,f));t=F(v[j],d[j]);u=F(c[j]-a[j],d[j])
  if all(t*x==y for x,y in zip(d,v)) and all(F(x)+u*y==z for x,y,z in zip(a,d,c)):
   assert max(F(0),min(u,u+t))>=min(F(1),max(u,u+t))
  pairs+=1
assert len(E)==23 and len(seen)==64 and rad=={1:46,2:14,3:9,6:4}
print(len(E),len(seen),sum(map(len,seen.values())),pairs,rad)
# 23 64 78 253 Counter({1:46,2:14,3:9,6:4})

