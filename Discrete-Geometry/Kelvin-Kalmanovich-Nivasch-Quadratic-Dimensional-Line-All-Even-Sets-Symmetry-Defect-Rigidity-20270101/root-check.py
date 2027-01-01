from itertools import combinations,product
from math import gcd
from functools import reduce
def pts(d):
 p=[]
 def vec(a):
  x=[0]*d
  for i,v in a:x[i]=v
  return tuple(x)
 for i in range(d):
  p += [vec([(i,30)]),vec([(i,150)]),vec([(i,-150)])]
 for i,j in combinations(range(d),2):
  for a,b in [(10,20),(20,10),(15,45),(45,15)]:
   for s,t in product((-1,1),repeat=2):p.append(vec([(i,s*a),(j,t*b)]))
 assert len(set(p))==len(p)==8*d*d-5*d
 return p
def canonical(v):
 g=reduce(gcd,v,0)
 if next(x for x in v if x)!=abs(next(x for x in v if x)):g=-g
 return tuple(x//g for x in v)
for d in [2,4,6,8]:
 p=pts(d); groups={}
 for i,j in combinations(range(len(p)),2):
  v=canonical(tuple(a-b for a,b in zip(p[i],p[j])))
  groups.setdefault(v,[]).append((i,j))
 odd=[]
 for v,edges in groups.items():
  # One graph per direction; each line gives clique, DSU deficits equal independent merges.
  par={};rank=0
  def find(i):
   par.setdefault(i,i)
   while i!=par[i]:
    par[i]=par[par[i]];i=par[i]
   return i
  for i,j in edges:
   a,b=find(i),find(j)
   if a!=b:par[a]=b;rank+=1
  if (len(p)-rank)%2:odd.append(v)
 print(d,len(p),len(groups),sum(map(len,groups.values())), len(odd))
 assert not odd
