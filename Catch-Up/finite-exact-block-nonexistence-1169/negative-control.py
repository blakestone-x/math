"""Independent exact atomic minimax and pure proof search for N=11, b=5."""
from functools import lru_cache
from itertools import combinations
S=tuple(i for i in range(2,12) if i!=5)
@lru_cache(None)
def value(A,d):
 if not A:return -1 if d else 0
 ans=-1
 for i,x in enumerate(A):
  R=A[:i]+A[i+1:]
  q=value(R,d-x) if x<d else -value(R,x-d)
  ans=max(ans,q)
 return ans
@lru_cache(None)
def prove(A,d):
 for k in range(1,len(A)+1):
  for X in combinations(A,k):
   if sum(X)!=d:continue
   B=tuple(i for i in A if i not in X)
   if all(prove(tuple(i for i in B if i!=w),w) for w in B if w>X[-1]):
    return True
 return False
assert value(S,4)==0
assert not prove(S,4)
print('PASS N=11 b=5: atomic draw, no exact-block proof')
