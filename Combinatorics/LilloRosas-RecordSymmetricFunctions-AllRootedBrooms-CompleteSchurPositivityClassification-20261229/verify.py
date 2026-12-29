from functools import lru_cache
from collections import defaultdict
@lru_cache(None)
def parts(n,cap=None):
 if n==0:return [()]
 return [(i,)+t for i in range(min(n,cap or n),0,-1) for t in parts(n-i,i)]
def pred(l):
 for i,x in enumerate(l):
  if i+1==len(l) or l[i+1]<x:
   y=l[:i]+(x-1,)+l[i+1:];yield tuple(z for z in y if z)
def Q(l):
 n=sum(l)
 if l==(n,):return 2
 if l[0]==1:return 0
 if all(x==1 for x in l[1:]):return (-1)**(len(l)-1)
 if len(l)>=2 and l[1]==2 and all(x==1 for x in l[2:]):return (-1)**(len(l)-1)
 return 0
old={(2,):2,(1,1):0}
for n in range(3,25):
 new={l:sum(old[u] for u in pred(l))+(n-1)*Q(l) for l in parts(n)}
 neg={l:v for l,v in new.items() if v<0}
 print(n,'partitions',len(new),'negative',neg)
 if n>=10:
  assert neg==({(2,)+(1,)*(n-2):-(n-3)//2} if n%2 else {})
 if n in (6,7):
  assert all(new[(k+1,)+(1,)*(n-k-1)]>=2*(n-1) for k in range(3,n))
 if n==6: assert new[(4,1,1)]==26
 if n==7: assert new[(4,1,1,1)]==24
 if n==10: assert new[(3,2,1,1,1,1,1)]==75
 old=new
