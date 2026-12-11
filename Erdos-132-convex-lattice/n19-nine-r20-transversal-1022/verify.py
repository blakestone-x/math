from itertools import product,combinations
from math import isqrt
import sys
p=int(sys.argv[1])if len(sys.argv)>1 else 1021
assert all(p%j for j in range(2,isqrt(p)+1))
w=next(g for g in range(2,p)if pow(g,20,p)==1 and len({pow(g,k,p)for k in range(20)})==20)
V=[(pow(w,k,p),pow(w,-k,p))for k in range(20)]
def ds(a,b):return(a[0]-b[0])*(a[1]-b[1])%p
old={ds(V[0],V[k])for k in range(1,10)};assert len(old)==9 and 0 not in old and 1 not in old and 4 not in old
shapes=set();hist={};raw=0
for bits in product(range(2),repeat=10):
 A=tuple(i+10*bits[i]for i in range(10));D={(a-b)%20 for a in A for b in A};hist[len(D)]=hist.get(len(D),0)+1
 if len(D)!=19:continue
 assert D==set(range(20))-{10};raw+=1
 shapes.add(min(tuple(sorted((j+s*i)%20 for i in A))for j in range(20)for s in(-1,1)))
assert raw==1020 and hist=={19:1020,15:4} and len(shapes)==33
print('FIELD',p,'primitive20',w,'raw',raw,'difference histogram',hist,'dihedral cores',len(shapes),flush=True)
allres=[];total=0
for A in sorted(shapes):
 K=[V[a]for a in A];assert {ds(a,b)for a,b in combinations(K,2)}==old
 a,b,c=K[:3];aa=b[1]-a[1];bb=b[0]-a[0];cc=c[1]-a[1];dd=c[0]-a[0];det=(aa*dd-bb*cc)%p;assert det;iv=pow(det,-1,p);res={}
 for l,m,n in product(sorted(old),repeat=3):
  total+=1;Q=((dd*(l-m)-bb*(l-n))*iv%p,(aa*(l-n)-cc*(l-m))*iv%p)
  if (ds(Q,a),ds(Q,b),ds(Q,c))!=(l,m,n):continue
  if all(ds(Q,P)in old for P in K):res[Q]=(l,m,n)
 if res:allres.append((A,res))
 print('CORE',A,'residuals',res,flush=True)
print('DONE',len(shapes),'cores',total,'assignments','residual cores',len(allres),flush=True)

assert total==24057 and not allres
print('PASS every nine-distance extension of an aperiodic ten-site regular20 transversal is the core itself; sharp cap10.')
