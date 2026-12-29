from itertools import product
from random import Random
from collections import Counter
from math import gcd
R=Random(20261229);cases=Counter()
for p,M,N in [(2,4,3),(2,8,3),(3,9,2),(3,3,4),(5,5,2),(5,25,2)]:
 U=list(product(range(M),range(N)));zero=(0,0)
 def add(a,b):return ((a[0]+b[0])%M,(a[1]+b[1])%N)
 def q(a):return (a[0]%p,a[1]%N)
 def qadd(a,b):return ((a[0]+b[0])%p,(a[1]+b[1])%N)
 def sums(S,add,zero):
  A={zero};ok=True
  for z in S:
   B={add(x,z) for x in A}
   if zero in B:ok=False
   A|=B
  return ok,A
 for trial in range(600):
  w=R.choice([k for k in range(1,M) if gcd(k,M)==1])
  B=[(w,0)]*(M-2)
  if M==2:continue
  S=B.copy()
  if S and N>1:
   idx=R.randrange(len(S));l=R.randrange(1,N);a=R.randrange(M)
   S2=S[:idx]+[(a,l),((w-a)%M,(-l)%N)]+S[idx+1:]
   if sums(S2,add,zero)[0]:S=S2
  T=[]
  for i in range(5):
   x=R.choice(U)
   if sums(S+T+[x],add,zero)[0]:T.append(x)
  ok,SB=sums(B,add,zero);assert ok
  missingH={(a,0) for a in range(M)}-SB
  a=next(iter(missingH));assert a[0]%p!=0
  aa=q(a)
  if not all(q(x)==aa for x in missingH):continue
  Q=[((-aa[0])%p,0)]*(p-2)+list(map(q,T))
  ok,SQ=sums(Q,qadd,zero);assert ok
  ok,SS=sums(S+T,add,zero);assert ok
  assert all(q(g) not in SQ for g in set(U)-SS)
  cases[p]+=1
print(dict(cases),'near-kernel cases',sum(cases.values()))
# {2: 1200, 3: 1200, 5: 1200} near-kernel cases 3600

