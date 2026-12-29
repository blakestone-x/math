from functools import lru_cache
from math import factorial
@lru_cache(None)
def parts(n,c=None):
 if n==0:return ((),)
 return tuple((k,)+t for k in range(min(n,c or n),0,-1) for t in parts(n-k,k))
def pred(l):
 for i,x in enumerate(l):
  if i+1==len(l) or l[i+1]<x:yield tuple(y for y in l[:i]+(x-1,)+l[i+1:] if y)
def hor(l,mu):
 return all((l[i] if i<len(l) else 0)>=(mu[i] if i<len(mu) else 0)>=(l[i+1] if i+1<len(l) else 0) for i in range(max(len(l),len(mu))))
def Q(l,a):
 n=sum(l);ans=0
 for i in range(a+1):
  r=n-i
  for j in range(r):
   mu=(r-j,)+(1,)*j
   if hor(l,mu):ans+=(-1)**j
 return ans
for a in range(1,5):
 L=a+1;old={l:(factorial(L) if l==(L,) else 0) for l in parts(L)}
 print('STEM',a,flush=True)
 for b in range(1,18-a):
  n=L+b;w=factorial(n-1)//factorial(b)
  new={l:sum(old[u] for u in pred(l))+w*Q(l,a) for l in parts(n)}
  neg=[(l,v) for l,v in new.items() if v<0]
  assert (not neg)==(b<=1 or (a==1 and b%2==0 and b>=8))
  print(b,'neg',len(neg),min(neg,key=lambda x:x[1]) if neg else None,flush=True)
  old=new
