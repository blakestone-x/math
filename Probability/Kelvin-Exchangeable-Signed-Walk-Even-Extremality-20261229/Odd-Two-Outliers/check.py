from collections import Counter
from functools import lru_cache
from math import comb, factorial
from itertools import combinations_with_replacement
cases=equal=strict=0
for n in range(3,14,2):
 for a in range(3,6):
  for b,c in combinations_with_replacement(range(1,15),2):
   ct=Counter([a]*(n-2)+[b,c]); vals=tuple(ct); counts=tuple(ct.values())
   @lru_cache(None)
   def rec(m,s):
    if not any(m): return 1
    total=0
    for i,v in enumerate(vals):
     if m[i]:
      mm=list(m);mm[i]-=1;mm=tuple(mm)
      total+=m[i]*rec(mm,s+v)
      if s>=v:total+=m[i]*rec(mm,s-v)
    return total
   z=rec(counts,0); upper=factorial(n)*comb(n,(n-1)//2)
   want=len(ct)==1 or (len(ct)==2 and ct[min(ct)]==n-1 and max(ct)==2*min(ct))
   assert z<=upper and (z==upper)==want,(n,a,b,c,z,upper)
   cases+=1; equal+=z==upper;strict+=z<upper
print(cases,equal,strict)
