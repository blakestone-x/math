from itertools import combinations,product
from collections import Counter,defaultdict
import sys
from math import isqrt
p=int(sys.argv[1])if len(sys.argv)>1 else 1021
assert all(p%j for j in range(2,isqrt(p)+1))
ns=next(x for x in range(2,p)if pow(x,(p-1)//2,p)==p-1)
def add(a,b):return((a[0]+b[0])%p,(a[1]+b[1])%p)
def sub(a,b):return((a[0]-b[0])%p,(a[1]-b[1])%p)
def mul(a,b):return((a[0]*b[0]+ns*a[1]*b[1])%p,(a[0]*b[1]+a[1]*b[0])%p)
def scl(a,k):return(a[0]*k%p,a[1]*k%p)
def ds(a,b):return mul(sub(a[0],b[0]),sub(a[1],b[1]))
w=next(x for x in range(2,p)if pow(x,20,p)==1 and len({pow(x,j,p)for j in range(20)})==20)
V=[((pow(w,2*j,p),0),(pow(w,-2*j,p),0))for j in range(10)];old={ds(V[0],q)for q in V[1:]};assert len(old)==5 and (0,0)not in old and (1,0)not in old
C=set();trials=0
squares={x*x%p:x for x in range(p)}
for k in range(10):
 a,b=pow(w,k,p),pow(w,-k,p)
 for P in V:
  cc=(a*P[1][0]+b*P[0][0])%p
  for ll,_ in old:
   trials+=1
   delta=(cc*cc-4*(1-ll))%p
   if delta in squares: roots=[((cc+sg*squares[delta])*pow(2,-1,p)%p,0)for sg in(-1,1)]
   else:
    yy=squares[delta*pow(ns,-1,p)%p];roots=[(cc*pow(2,-1,p)%p,sg*yy*pow(2,-1,p)%p)for sg in(-1,1)]
   for r in roots:C.add((scl(r,a),scl(r,b)))
R={Q for Q in C if Q not in V and len({ds(Q,P)for P in V}-old)<=4};R.add(((0,0),(0,0)))
groups=defaultdict(list)
for Q in sorted(R):groups[tuple(sorted({ds(Q,P)for P in V}-old))].append(Q)
print('p',p,'ns',ns,'w',w,'trials',trials,'candidates',len(R),'groups',[(g,len(q))for g,q in groups.items()],flush=True)

known=groups.pop(((1,0),));assert known==[(((0,0)),((0,0)))]
maxima=[]
for new,qs in sorted(groups.items()):
 assert len(new)==4 and (0,0)not in new,(new,len(qs))
 allowed=old|set(new); nodes=qs+(known if (1,0)in new else [])
 bad=[0]*len(nodes)
 for i,j in combinations(range(len(nodes)),2):
  if ds(nodes[i],nodes[j])not in allowed:bad[i]|=1<<j;bad[j]|=1<<i
 best=max(mask.bit_count()for mask in range(1<<len(nodes))if all(not(mask&bad[i])for i in range(len(nodes))if mask>>i&1))
 maxima.append(best)
 print('CLIQUE',new,len(qs),best,flush=True)
assert len(R)==291 and len(groups)==29 and max(maxima)==5
assert Counter(maxima)=={1:23,2:2,3:2,5:2}
print('PASS regular10 extension cap15; all500 radial old equations including nonsplit roots; clique maxima',dict(Counter(maxima)),flush=True)
