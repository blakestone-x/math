"""Exact finite corroboration of quotient-Hilbert profile criterion."""
from itertools import product
from functools import lru_cache
def greedy(a,c,h):
 r=0
 for b,k,d in zip(a,c,h):
  r=min(d,r+b)
  if d-r>k:return False
 return True
def brute(a,c,h):
 @lru_cache(None)
 def walk(i,prev):
  if i==len(a):return True
  return any(walk(i+1,r) for r in range(min(h[i],prev+a[i])+1) if 0<=h[i]-r<=c[i])
 return walk(0,0)
checks=0; good=0
for a in product(range(3),repeat=3):
 for c in product(range(3),repeat=3):
  for h in product(*(range(sum(a[:i+1])+c[i]+1) for i in range(3))):
   x=greedy(a,c,h);y=brute(a,c,h)
   assert x==y,(a,c,h,x,y)
   checks+=1;good+=x
print(f"exact quotient-profile checks={checks}; feasible={good}; no mismatches")
