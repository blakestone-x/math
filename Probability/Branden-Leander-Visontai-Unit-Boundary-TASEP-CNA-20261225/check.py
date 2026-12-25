from functools import lru_cache
from collections import Counter
from itertools import product
@lru_cache(None)
def w(a):
    if not a:return 1
    if a[0]==0:return w(a[1:])
    if a[-1]==1:return w(a[:-1])
    i=next(i for i in range(len(a)-1) if a[i:i+2]==(1,0))
    return w(a[:i]+a[i+1:])+w(a[:i+1]+a[i+2:])
def dyck(n,s=(),h=0,u=0,d=0):
    if len(s)==2*n:yield s;return
    if u<n: yield from dyck(n,s+(1,),h+1,u+1,d)
    if h>0: yield from dyck(n,s+(0,),h-1,u,d+1)
N=0
for n in range(1,10):
    c=Counter(p[1:-1:2] for p in dyck(n+1))
    for a in product((0,1),repeat=n):assert c[a]==w(a);N+=1
print(N,'exact multiplicities pass')
