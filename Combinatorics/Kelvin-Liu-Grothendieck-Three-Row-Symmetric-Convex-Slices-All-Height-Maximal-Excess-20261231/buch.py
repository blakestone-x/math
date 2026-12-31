from functools import lru_cache
from collections import Counter,defaultdict
from itertools import combinations
@lru_cache(None)
def parts(n,m=None):
 if n==0:return ((),)
 m=min(n,m if m is not None else n)
 return tuple((k,)+p for k in range(m,0,-1) for p in parts(n-k,k))
@lru_cache(None)
def prod(lam,mu):
 if (sum(lam),lam)>(sum(mu),mu):return prod(mu,lam)
 n=len(lam)+len(mu)
 wt=list(mu)+[0]*(n-len(mu)); pos=[(r,c) for r,a in enumerate(lam) for c in range(a-1,-1,-1)]
 box={}; ans=Counter()
 def fill(i):
  if i==len(pos):
   ans[tuple(x for x in wt if x)]+=1; return
  r,c=pos[i]; lo=max(box.get((r-1,c),(-1,-1)))+1; hi=min(box.get((r,c+1),(n,n)))
  # select a nonempty decreasing sequence, keeping reverse-lattice invariant at each letter
  def choose(h,ls):
   for k in range(h,lo-1,-1):
    if k>=n or (k and wt[k]>=wt[k-1]):continue
    wt[k]+=1; ls.append(k)
    box[(r,c)]=(ls[-1],ls[0]); fill(i+1)
    choose(k-1,ls)
    ls.pop();wt[k]-=1
  choose(min(n-1,hi),[])
 fill(0)
 return ans
def search(N):
 tests=0
 for total in range(N+1):
  grouped=defaultdict(list)
  for a in range(total//2+1):
   b=total-a
   for l in parts(a):
    for m in parts(b):
     if a==b and l>m:continue
     k=max(len(l),len(m))
     ll=l+(0,)*(k-len(l));mm=m+(0,)*(k-len(m))
     pi=tuple(x+y for x,y in zip(ll,mm))
     grouped[pi].append((l,m,ll,mm))
  for pi,ls in grouped.items():
   if len(ls)==1:continue
   k=len(pi)
   for l,m,ll,mm in ls:
    for p,q,pp,qq in ls:
     if (l,m)==(p,q):continue
     if not all(min(ll[i]-ll[j],mm[i]-mm[j])<=pp[i]-pp[j]<=max(ll[i]-ll[j],mm[i]-mm[j]) for i in range(k) for j in range(i+1,k)) or not all(min(ll[i],mm[i])<=pp[i]<=max(ll[i],mm[i]) for i in range(k)):continue
     A=prod(l,m);B=prod(p,q);tests+=1
     for nu,v in A.items():
      if B[nu]<v:
       print('FAIL',l,m,p,q,nu,v,B[nu],flush=True);return
  print(total,tests,prod.cache_info(),flush=True)
if __name__=='__main__':
 print(prod((1,),(1,)),prod((2,),(1,)),prod((1,1),(1,)),flush=True)
 import sys
 search(int(sys.argv[1]))
