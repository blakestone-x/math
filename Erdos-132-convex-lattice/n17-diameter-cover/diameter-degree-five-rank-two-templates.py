from fractions import Fraction as Q
from functools import reduce
from itertools import combinations
from math import lcm
from collections import Counter
D=[tuple(int(j<=k<i) for k in range(4)) for i in range(1,5) for j in range(i)]
N=[tuple(x-y for x,y in zip(a,b)) for a,b in combinations(D,2)]
def rref(a,b):
 R=list(map(lambda x:list(map(Q,x)),[a,b]));k=0;piv=[]
 for j in range(4):
  i=next((i for i in range(k,2) if R[i][j]),None)
  if i is None:continue
  R[i],R[k]=R[k],R[i]
  p=R[k][j];R[k]=[x/p for x in R[k]]
  for i in range(2):
   if i!=k:
    c=R[i][j];R[i]=[x-c*y for x,y in zip(R[i],R[k])]
  k+=1;piv.append(j)
 return tuple(map(tuple,R)) if k==2 else None,piv
def plus(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def dot(a,b):return a[0]+a[1]*b
def templates():
 uniq={}
 for a,b in combinations(N,2):
  rr,p=rref(a,b)
  if rr is not None:uniq[rr]=p
 tr=Counter();out=[]
 for R,piv in uniq.items():
  I=[i for i in range(4) if i not in piv];B=[]
  for i in range(4):
   if i in I:B.append((Q(I[0]==i),Q(I[1]==i)))
   else:B.append(tuple(-R[piv.index(i)][j] for j in I))
  U=[(Q(0),Q(0))]
  for y in B:U.append(plus(U[-1],y))
  F=sorted({sub(a,b) for b,a in combinations(U,2)})
  if len(F)>7 or (0,0) in F:continue
  breaks=sorted({Q(0)}|{(-i/j) for i,j in B+list(map(lambda p:sub(*p),combinations(F,2))) if j and -i/j>0})
  M=lcm(*(x.denominator for a in U for x in a))
  buckets=[]
  for k,a in enumerate(breaks):
   b=breaks[k+1] if k+1<len(breaks) else None
   t=(a+b)/2 if b is not None else a+1
   if any(dot(u,t)<=0 for u in B):continue
   W=sorted(F,key=lambda p:dot(p,t))
   out.append((len(F),tuple(tuple(int(M*x) for x in y) for y in U),tuple(tuple(int(M*x) for x in y) for y in W),M,a,b))
   buckets.append((a,b))
  if buckets:tr[len(F)]+=1
 assert len(uniq)==193 and dict(tr)=={6:6,7:17}
 assert Counter(u[0] for u in out)=={6:15,7:42}
 print('row spaces',len(uniq),'viable d6/d7',tr[6],tr[7],'regions d6/d7',15,42)
 for d,U,F,M,a,b in out:print(d,U,F,M,str(a),str(b) if b is not None else 'inf')
templates()
