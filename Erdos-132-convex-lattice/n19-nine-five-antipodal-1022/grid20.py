from itertools import product,combinations
import sys
from math import isqrt
p=int(sys.argv[1])if len(sys.argv)>1 else 1021
assert all(p%j for j in range(2,isqrt(p)+1))
w=next(g for g in range(2,p)if pow(g,20,p)==1 and len({pow(g,k,p)for k in range(20)})==20)
print('FIELD prime',p,'primitive20 root',w)
V=[(pow(w,k,p),pow(w,-k,p))for k in range(20)]
def ds(a,b):return(a[0]-b[0])*(a[1]-b[1])%p
rows=0;shapes=set()
for bits in product(range(2),repeat=5):
 A=tuple(i+5*bits[i]for i in range(5));diff={(a-b)%10 for a in A for b in A}
 assert len(diff)in(5,9)
 if len(diff)!=9:continue
 rows+=1
 assert diff==set(range(10))-{5}
 shapes.add(min(tuple(sorted((j+s*i)%10 for i in A))for j in range(10)for s in(-1,1)))
assert rows==30 and len(shapes)==3
for A in sorted(shapes):
 K=[V[a]for a in A]+[V[a+10]for a in A];old={ds(a,b)for a,b in combinations(K,2)};assert len(old)==9 and 0 not in old and 1 not in old
 a,b,c=K[:3];aa=b[1]-a[1];bb=b[0]-a[0];cc=c[1]-a[1];dd=c[0]-a[0];det=(aa*dd-bb*cc)%p;assert det;iv=pow(det,-1,p);R=set();trials=0
 for l,m,n in product(old,repeat=3):
  trials+=1;Q=((dd*(l-m)-bb*(l-n))*iv%p,(aa*(l-n)-cc*(l-m))*iv%p)
  if all(ds(Q,P)in old for P in K):R.add(Q)
 # old palette excludes zero, so existing points are not valid extensions.
 print(A,'trials',trials,'extras',sorted(R),flush=True);assert not R
print('PASS',len(shapes),'dihedral shapes,729assignments each; no extras to regular20transversalcores.')
