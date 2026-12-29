from functools import lru_cache
from math import factorial,prod
@lru_cache(None)
def parts(n,maxn=None):
 if n==0:return ((),)
 return tuple((k,)+p for k in range(min(n,maxn or n),0,-1) for p in parts(n-k,k))
@lru_cache(None)
def dim(lam):
 return factorial(sum(lam))//prod(a-j+sum(b>j for b in lam[i+1:]) for i,a in enumerate(lam) for j in range(a))
def chi_cycle(lam,r):
 n=sum(lam);L=len(lam);beta=[a+L-i-1 for i,a in enumerate(lam)];B=set(beta);ans=0
 for i,b in enumerate(beta):
  x=b-r
  if x<0 or x in B:continue
  sign=(-1)**sum(x<z<b for z in beta)
  new=sorted((B-{b})|{x},reverse=True);mu=tuple(a-L+j+1 for j,a in enumerate(new) if a-L+j+1>0)
  ans+=sign*dim(mu)
 return ans
for n in range(3,25):
 worst=(0,None); neg=0
 for lam in parts(n):
  x=sum((2*r-1 if r<n else n-1)*chi_cycle(lam,r) for r in range(1,n+1))
  if x<0:neg+=1
  if x<worst[0]:worst=x,lam
 print(n,neg,worst,flush=True)
 if n>=10: assert neg==(n%2)
