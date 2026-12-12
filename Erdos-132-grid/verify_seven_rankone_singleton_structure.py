
from math import gcd
from itertools import combinations,product
from collections import Counter,defaultdict
from sympy import ZZ,Matrix
from sympy.matrices.normalforms import smith_normal_form
def parts(idx,b):
 if b==1:
  yield (idx,)
 elif b==2:
  for m in range(1,1<<(len(idx)-1)):
   g=[idx[i] for i in range(len(idx)-1) if (m>>i)&1]
   v=[p for p in idx if p not in g]
   yield g,v
 else:
  for v in product(range(3),repeat=len(idx)-1):
   if 1 not in v or 2 not in v or v.index(1)>v.index(2):continue
   g=[[] for i in range(3)]
   for j,i in zip((0,)+v,idx):g[j].append(i)
   yield tuple(g)
def rel(P):
 m=defaultdict(list)
 for i,j in combinations(range(7),2):
  q=[0]*6
  if i:q[i-1]-=1
  q[j-1]+=1
  m[P[j]-P[i]].append(tuple(q))
 return m
def budgets(m,N):
 if not m:
  yield ()
  return
 a=m[0]
 for n in range(1,1+min(a,N+1)):
  for L in budgets(m[1:],N-n+1):yield (n,)+L
out=Counter();res={}
for h in range(6,11):
 for J in combinations(range(1,h),5):
  P=(0,)+J+(h,)
  if gcd(*P)!=1:continue
  R=rel(P);G=list(R.values());b=len(R)
  if b>8:continue
  caps=Counter();ac=0
  for allocation in budgets([len(L) for L in G],8-b):
   for pat in product(*(list(parts(L,n)) for L,n in zip(G,allocation))):
    rows=[tuple(y-x for x,y in zip(g[0],v)) for grp in pat for g in grp for v in g[1:]]
    D=smith_normal_form(Matrix(rows),domain=ZZ)
    qq=tuple(abs(D[i,i]) for i in range(min(D.shape)) if D[i,i])
    caps[qq]+=1
  assert set(caps)=={(1,1,1,1,1)},(P,caps)
  out.update(caps);res[P]=caps
assert out=={(1,1,1,1,1):1467}
print(len(res),out)
for P,caps in res.items():
 if any(Q!=(1,1,1,1,1) for Q in caps):print(P,caps)
