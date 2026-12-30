from itertools import product
from collections import defaultdict
from functools import lru_cache
class Ring:
 def __init__(self,p,d,k):
  self.p=p; self.exps=sorted((e for e in product(range(k),repeat=d) if sum(e)<k),key=lambda e:(sum(e),e));self.N=p**len(self.exps)
  self.dig=list(product(range(p),repeat=len(self.exps))) # index replaced by low constant digit convention
  self.dig=[tuple((i//p**j)%p for j in range(len(self.exps))) for i in range(self.N)]
  self.mi=[[self.exps.index(tuple(x+y for x,y in zip(a,b))) if sum(a)+sum(b)<k else -1 for b in self.exps] for a in self.exps]
 @lru_cache(None)
 def add(self,a,b):return sum(((x+y)%self.p)*self.p**j for j,(x,y) in enumerate(zip(self.dig[a],self.dig[b])))
 @lru_cache(None)
 def mul(self,a,b):
  c=[0]*len(self.exps)
  for i,x in enumerate(self.dig[a]):
   if x:
    for j,y in enumerate(self.dig[b]):
     z=self.mi[i][j]
     if z>=0 and y:c[z]=(c[z]+x*y)%self.p
  return sum(x*self.p**j for j,x in enumerate(c))
 @lru_cache(None)
 def power(self,a,n):
  v=1
  for _ in range(n):v=self.mul(v,a)
  return v
def independent(vs,p):
 A=[list(v) for v in vs]; n=len(A)
 for j in range(n):
  i=next((i for i in range(j,n) if A[i][j]%p),None)
  if i is None:return False
  A[i],A[j]=A[j],A[i]; u=pow(A[j][j],-1,p)
  A[j]=[(x*u)%p for x in A[j]]
  for i in range(j+1,n):
   l=A[i][j]; A[i]=[(x-l*y)%p for x,y in zip(A[i],A[j])]
 return True
def test(p,d,k,Q,n):
 R=Ring(p,d,k);m=list(range(0,R.N,p));tuples=list(product(m,repeat=n));zero=(0,)*n
 E=list(product(range(Q),repeat=n)); roots=defaultdict(set)
 for x in range(R.N):roots[x%p].add(R.power(x,Q))
 powers=set().union(*roots.values())
 def pos(a):
  vv=[]
  for e in E:
   x=1
   for ai,ei in zip(a,e):x=R.mul(x,R.power(ai,ei))
   vv.append(x)
  return vv
 def image(a):
  C={0}
  for x in pos(a):C={R.add(c,R.mul(s,x)) for c in C for s in powers}
  return frozenset(C)
 groups={a:image(a) for a in tuples};pairs=0
 for a in tuples:
  states={(0,zero)}
  for e,x in zip(E,pos(a)):
   opts=[]
   if not any(e):
    opts=[(R.mul(z,x),None,0) for z in roots[0]]
   elif sum(e)==1:
    j=e.index(1);opts=[(R.mul(z,x),j,r) for r in range(p) for z in roots[r]]
   else:opts=[(R.mul(z,x),None,0) for z in powers]
   states={(R.add(c,z),v if j is None else v[:j]+(r,)+v[j+1:]) for c,v in states for z,j,r in opts}
  by=defaultdict(set)
  for c,v in states:by[c].add(v)
  for b in tuples:
   act=any(independent(vs,p) for vs in product(*(by[c] for c in b)))
   pred=groups[a]==groups[b]
   assert act==pred,(p,d,k,Q,n,a,b)
   pairs+=1
 print('fixture',p,d,k,Q,n,'ring',R.N,'tuples',len(tuples),'classes',len(set(groups.values())),'pairs',pairs,flush=True)
 return pairs
total=0
for f in [(2,1,2,2,3),(2,1,3,2,3),(2,1,4,2,2),(2,1,4,4,2),(3,1,2,3,2),(3,1,3,3,2),(2,2,2,2,2),(2,2,3,2,2)]:
 total+=test(*f)
print('total',total)
