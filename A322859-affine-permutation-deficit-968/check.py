from fractions import Fraction
from itertools import permutations
from math import factorial,comb

def labels(p):
 return [2*v-i for i,v in enumerate(p,1)]

for n in range(1,10):
 labs={}
 for i in range(1,n+1):
  for j in range(1,n+1): labs[2*j-i]=labs.get(2*j-i,0)+1
 f=factorial(n)
 predicted=sum(f-sum((-1)**k*comb(m,k)*factorial(n-k) for k in range(m+1)) for m in labs.values())
 total=valid=mod=ext=0
 for p in permutations(range(1,n+1)):
  l=labels(p); d=len(set(l)); valid+=d==n; total+=d
  if n%2 and len({v%n for v in l})==n:
   mod+=1
   if p[0]==1:
    ext+=1; assert len(set(labels(p+(n+1,))))==n+1
 assert valid==[1,2,4,14,52,256,1396,9064,62420][n-1]
 assert total==predicted and (not n%2 or n*ext==mod)
 print(n,valid,'E[D]',Fraction(total,f),'modular',mod,'pinned',ext)
