from itertools import combinations,product
from fractions import Fraction as F
from random import Random
rng=Random(55671)
# exact balanced ordering error bound on random multiset counts
orderchecks=0
for q in range(2,9):
 for _ in range(150):
  d=[rng.randrange(0,25) for i in range(q)];N=sum(d)
  if N==0:continue
  tokens=sorted((F(j,t),i,j) for i,t in enumerate(d) for j in range(1,t+1))
  u=[0]*q
  for k,(_,i,j) in enumerate(tokens,1):
   u[i]+=1
   assert all(abs(u[a]*N-k*d[a])<=(q+1)*N for a in range(q))
   orderchecks+=1
# exact Hall feasibility equivalence and covariance for r leaf-resource pairs
def comps(n,q):
 if q==1:yield (n,);return
 for a in range(n+1):
  for rest in comps(n-a,q-1):yield (a,)+rest
countchecks=0
for r in range(1,5):
 q=2*r
 arcs={(i,j) for i in range(r) for j in range(r)}|{(i,r+i) for i in range(r)}|{(r+i,i) for i in range(r)}
 Is=[]
 for mask in range(1,(1<<q)-1):
  I={i for i in range(q) if mask>>i&1};J={j for i,j in arcs if i in I}
  Is.append((I,J))
 for n in range(1,13-r):
  for m in comps(n,q):
   feasible=all(sum(m[j] for j in J)>=sum(m[i] for i in I) for I,J in Is)
   assert feasible==all(m[i]>=m[r+i] for i in range(r));countchecks+=1
 p=[F(1,q)]*q
 for i,j in product(range(r),repeat=2):
  a=[int(k==i)-int(k==r+i) for k in range(q)]
  b=[int(k==j)-int(k==r+j) for k in range(q)]
  cov=sum(p[k]*a[k]*b[k] for k in range(q))-sum(p[k]*a[k] for k in range(q))*sum(p[k]*b[k] for k in range(q))
  assert cov==F(int(i==j),r)
print('Exact balanced prefixes:',orderchecks,'Hall examples:',countchecks)
