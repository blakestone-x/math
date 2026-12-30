from fractions import Fraction as F
from itertools import combinations,product
import random,json
def components(n,m,edges):
 p=list(range(n+m))
 def find(i):
  while p[i]!=i:p[i]=p[p[i]];i=p[i]
  return i
 for i,j in edges:
  a,b=find(i),find(n+j);p[a]=b
 return len({find(i)for i in range(n+m)})
def det(A):
 A=[row[:]for row in A];d=F(1)
 for j in range(len(A)):
  p=next((i for i in range(j,len(A))if A[i][j]),None)
  if p is None:return F(0)
  if p!=j:A[p],A[j]=A[j],A[p];d=-d
  a=A[j][j];d*=a
  for i in range(j+1,len(A)):
   c=A[i][j]/a
   A[i]=[x-c*y for x,y in zip(A[i],A[j])]
 return d
def cofactor(n,m,edges,weights):
 A=[[F(0)for _ in range(n+m)]for _ in range(n+m)]
 for (i,j),w in zip(edges,weights):
  j+=n;A[i][i]+=w;A[j][j]+=w;A[i][j]-=w;A[j][i]-=w
 return det([r[:-1]for r in A[:-1]])
rng=random.Random(20261230)
shapes=trees=weighted=record_masks=record_targets=0
for n in range(1,5):
 for m in range(1,5):
  E=list(product(range(n),range(m)));N=n*m;h=n+m-1
  T=[t for t in combinations(range(N),h) if components(n,m,[E[i]for i in t])==1]
  tau=n**(m-1)*m**(n-1)
  assert len(T)==tau;trees+=len(T);shapes+=1
  for _ in range(12):
   p=[F(rng.randrange(0,10),10)for _ in E];b=sum(p)
   val=sum((prod:=__import__('math').prod(p[i]for i in t))for t in T)
   assert val==cofactor(n,m,E,p)
   assert val<=tau*(b/N)**h
   weighted+=1
  if n<=3 and m<=3:
   L=3
   X=[( (0,)+z[:n-1],z[n-1:] )for z in product(range(1,L+1),repeat=h)]
   for mask in range(1<<N):
    obs=[E[i]for i in range(N)if mask>>i&1]
    c=components(n,m,obs);k=n+m-c
    records={tuple(x[i]+y[j]for i,j in obs)for x,y in X}
    if c==1:assert len(records)==len(X)
    else:assert len(records)<len(X) and len(records)<=(2*L+1)**k
    record_masks+=1;record_targets+=len(X)
print(json.dumps(dict(shapes=shapes,spanning_trees=trees,weighted_cofactor_Jensen_checks=weighted,record_masks=record_masks,record_target_evaluations=record_targets,status='PASS')))
