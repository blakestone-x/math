from itertools import combinations_with_replacement
from functools import lru_cache
from math import factorial,comb
cases=even=odd=ident=0
for n in range(1,10):
 for x in combinations_with_replacement(range(1,5),n):
  if x[0]>1 and all(a%x[0]==0 for a in x):continue
  N=(1<<n)-1
  @lru_cache(None)
  def A(mask,s):
   if not mask:return 1
   out=0
   for i,a in enumerate(x):
    if mask>>i&1:
     out+=A(mask^(1<<i),s+a)
     if s>=a:out+=A(mask^(1<<i),s-a)
   return out
  @lru_cache(None)
  def Z(mask):
   a=[0]
   for i,v in enumerate(x):
    if mask>>i&1:a=[s+w for s in a for w in (v,-v)]
   return sum(s>=0 for s in a)
  @lru_cache(None)
  def B(mask):
   if not mask:return 1
   i=mask&-mask;o=0;c=mask
   while c:
    if c&i:o+=factorial(c.bit_count()-1)*Z(c)*B(mask^c)
    c=(c-1)&mask
   return o
  a=A(N,0);b=B(N)
  assert a==b,(x,a,b)
  ident+=1
  if n%2==0:
   m=factorial(n)*comb(n,n//2)
   assert a<=m and (a==m)==(len(set(x))==1)
   even+=1
  elif n>1:
   assert a<=factorial(n)*2*comb(n-1,(n-1)//2)
   odd+=1
  cases+=1
 print(n,cases,flush=True)
print(cases,even,odd,ident)


