from math import gcd
from functools import reduce
from collections import deque

def parts(n,k,lo=1):
 if k==1:
  if n>=lo:yield (n,)
  return
 for x in range(lo,n//k+1):
  for p in parts(n-x,k-1,x):yield (x,)+p
def pred(x):
 g=reduce(gcd,x); a=[v//g for v in x]; k=len(x); q,r=divmod(sum(a),k); o=sum(v%2 for v in a)
 if r==0 and q&(q-1)==0:return 0
 return g if r>0 and o>=(r if q%2==0 else k-r) else 2*g
checks=0;edges=0
for k in range(3,6):
 for n in range(k,36):
  ps=list(parts(n,k)); rev={a:set() for a in ps}
  for a in ps:
   for i in range(k):
    for j in range(i):
     if a[i]>a[j]:
      b=list(a);b[i]-=a[j];b[j]*=2;rev[tuple(sorted(b))].add(a)
  m={}
  for a in sorted(ps,key=lambda z:z[-1]-z[0]):
   if a in m:continue
   v=a[-1]-a[0];m[a]=v;todo=[a]
   while todo:
    b=todo.pop()
    for a0 in rev[b]:
     if a0 not in m:m[a0]=v;todo.append(a0)
  for a in ps:
   p=pred(a);v=m[a]
   assert p==v,(a,p,v)
  checks+=len(ps);edges+=sum(map(len,rev.values()))
print(checks,'exact states,',edges,'directed edges: PASS')
