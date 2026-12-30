from itertools import product
from math import comb,prod
import random
rng=random.Random(46112)
def hull(points):
 p=sorted(set(points))
 if len(p)<2:return p
 def cr(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
 lo=[];hi=[]
 for x in p:
  while len(lo)>=2 and cr(lo[-2],lo[-1],x)<=0:lo.pop()
  lo.append(x)
 for x in p[::-1]:
  while len(hi)>=2 and cr(hi[-2],hi[-1],x)<=0:hi.pop()
  hi.append(x)
 return lo[:-1]+hi[:-1]
def agg(t,w):return tuple(sum(w[i]*p[j] for i,p in enumerate(t)) for j in range(2))
cases=0;post=0
for _ in range(100):
 n=rng.randrange(1,5)
 P=[sorted(set((rng.randrange(0,8),rng.randrange(0,8)) for a in range(rng.randrange(1,5)))) for i in range(n)]
 allT=list(product(*P));one=[1]*n
 V=set(hull(agg(t,one) for t in allT))
 cat=[t for t in allT if agg(t,one) in V]
 assert len(cat)==len(V) # unique tuple per vertex
 for w in product(range(3),repeat=n):
  if not sum(w):continue
  U=set(hull(agg(t,w) for t in allT))
  assert U==set(hull(agg(t,w) for t in cat))
  post+=1
 cases+=1
sharp=0
for d in range(1,7):
 for h in range(1,13):
  count=0
  for sign in product((-1,1),repeat=h):
   roots=[2*i+1 for i in range(h-1) if sign[i]!=sign[i+1]]
   if len(roots)>d-1:continue
   v=[prod(2*i-r for r in roots) for i in range(h)]
   assert all(v)
   a=sign[0]*(1 if v[0]>0 else -1)
   assert all((1 if a*x>0 else -1)==y for x,y in zip(v,sign))
   count+=1
  assert count==2*sum(comb(h-1,j) for j in range(min(d,h)))
  sharp+=count
print(cases,'exact plane hull catalogues,',post,'weighted posterior hull equalities,',sharp,'sharp Vandermonde sign witnesses PASS')
