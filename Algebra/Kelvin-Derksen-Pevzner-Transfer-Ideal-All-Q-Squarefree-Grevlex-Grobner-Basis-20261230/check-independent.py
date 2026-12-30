from math import prod, factorial
from fractions import Fraction
count=0
for p in range(3,7):
 for q in range(2,5):
  n=p*q; m0=(q-1)*p+1
  if n>22: continue
  intervals=[((1<<(p-1))-1)<<j for j in range(m0)]
  for mask in range(1<<(n-1)):
   if not all(mask&i for i in intervals): continue
   inds=[j+1 for j in range(n-1) if mask&(1<<j)]
   if any(all((mask^(1<<(j-1)))&i for i in intervals) for j in inds): continue
   assert len(inds)<=2*q-1
   a=[0]*(2*q-1-len(inds))+inds
   c=[n-p*(i+1)+v for i,v in enumerate(a)]
   assert all(1<=j<=n-1 for j in c) and all(c[i]>c[i+1] for i in range(len(c)-1))
   assert [p*(i+1)+j-n for i,j in enumerate(c)]==a
   count+=1
  lhs=sum(Fraction(prod(range(j,j+p-1)),factorial(n)) for j in range(1,m0+1))
  rhs=Fraction(1,p*factorial((q-1)*p))
  assert lhs==rhs
print("PASS minimal-support exact column checks",count)
