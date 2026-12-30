from itertools import combinations
from functools import lru_cache
from collections import defaultdict
@lru_cache(None)
def pairs(n):return list(combinations(range(n),2))
@lru_cache(None)
def adj(n,mask):
 a=[0]*n
 for i,(u,v) in enumerate(pairs(n)):
  if mask>>i&1:a[u]|=1<<v;a[v]|=1<<u
 return a
def diam(n,mask):
 if n==1:return 0
 a=adj(n,mask)
 for u in range(n):
  for v in range(u):
   if not((a[u]>>v)&1 or a[u]&a[v]):return 3
 return 1 if mask==(1<<len(pairs(n)))-1 else 2
@lru_cache(None)
def md(n,mask):
 if n==1:return 0
 a=adj(n,mask)
 for k in range(1,n):
  for S in combinations(range(n),k):
   s=sum(1<<x for x in S)
   sig=[a[v]&s for v in range(n) if not s>>v&1]
   if len(set(sig))==len(sig):return k
 return n-1
@lru_cache(None)
def children(n,mask):
 out=set()
 for i,(u,v) in enumerate(pairs(n)):
  if not mask>>i&1:continue
  idx=[x for x in range(n) if x!=v]
  a=adj(n,mask);a=list(a);a[u]|=a[v]
  z=0
  for j,(x,y) in enumerate(pairs(n-1)):
   xx,yy=idx[x],idx[y]
   if (a[xx]>>yy)&1 or (a[yy]>>xx)&1:z|=1<<j
  out.add(z)
 return out
@lru_cache(None)
def profile(n,mask):
 # max dimension at each contraction count, with unrestricted and diam exactly2
 k=md(n,mask); exact=k if diam(n,mask)==2 else -1
 res=[(k,exact)]
 if n>1:
  p=[profile(n-1,z) for z in children(n,mask)]
  for t in range(n-1):res.append((max(x[t][0] for x in p),max(x[t][1] for x in p)))
 return res
def bound(k,t,exact=False):
 return k-t+2**k-2**(k-t) if t<=k-1 else k+2**k-t-1-exact
M=defaultdict(lambda:-1); E=defaultdict(lambda:-1);graphs=checks=0
for n in range(2,7):
 for mask in range(1<<len(pairs(n))):
  d=diam(n,mask)
  if d>2:continue
  graphs+=1;k=md(n,mask)
  for t,(v,w) in enumerate(profile(n,mask)):
   checks+=1;assert v<=bound(k,t),(n,mask,k,t,v)
   M[k,t]=max(M[k,t],v)
   if d==2 and w>=0:
    assert w<=bound(k,t,True),(n,mask,k,t,w)
    E[k,t]=max(E[k,t],w)
print('graphs',graphs,'profile checks',checks,'cached states',profile.cache_info(),'k1,k2 unrestricted',[(k,t,v) for (k,t),v in sorted(M.items()) if k<=2],'exact',[(k,t,v) for (k,t),v in sorted(E.items()) if k<=2])
