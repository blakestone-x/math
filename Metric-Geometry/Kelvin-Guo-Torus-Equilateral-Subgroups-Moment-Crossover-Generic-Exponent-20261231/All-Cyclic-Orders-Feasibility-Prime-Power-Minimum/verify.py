from fractions import Fraction as F
from math import gcd,lcm
from itertools import product,combinations
from collections import defaultdict
def divisors(n):return [d for d in range(1,n+1) if n%d==0]
def units(n):return [i for i in range(n) if gcd(i,n)==1]
def fac(n):
 a=[];p=2
 while p*p<=n:
  e=0
  while n%p==0:e+=1;n//=p
  if e:a.append((p,e))
  p+=1
 if n>1:a.append((n,1))
 return a
def subsets(S):
 for k in range(len(S)+1):yield from combinations(S,k)
def RREF(A):
 A=[list(map(F,row)) for row in A];r=0;C=len(A[0])-1;piv=[]
 for j in range(C):
  t=next((i for i in range(r,len(A)) if A[i][j]),None)
  if t is None:continue
  A[r],A[t]=A[t],A[r];z=A[r][j];A[r]=[a/z for a in A[r]]
  for i in range(len(A)):
   if i==r or not A[i][j]:continue
   z=A[i][j];A[i]=[a-z*b for a,b in zip(A[i],A[r])]
  piv.append(j);r+=1
 if any(row[-1] for row in A[r:]):return False,None
 if r<C:return True,None
 return True,[A[i][-1] for i in range(C)]
def prod(xs):
 r=1
 for x in xs:r*=x
 return r
def formula(n,p):
 q,E=zip(*fac(n));r=len(q);idx=tuple(range(r));box=list(product(*[range(e+1) for e in E]))
 W={}
 for z in box:
  d=prod(q[i]**z[i] for i in idx)
  W[z]=sum((F(min(u,d-u),d)**p for u in units(d)),F())/len(units(d))
 def K(S,z):
  return sum((-1)**len(T)*W[tuple(z[i]-(i in T) for i in idx)] for T in subsets(S))
 def Z(S,a):return tuple(a[S.index(i)] if i in S else 0 for i in idx)
 m={}
 for S in subsets(idx):
  if not S:continue
  k=K(S,Z(S,[1]*len(S)))
  sign=(-1)**(len(S)+1)
  if k*sign<=0:return None
  for a in sorted(product(*[range(E[i]) for i in S]),key=sum):
   l=tuple(x+1 for x in a)
   rhs=F(sign if not any(a) else 0)
   rhs-=sum(m[S,b]*K(S,Z(S,[l[i]-b[i] for i in range(len(S))])) for b in product(*[range(x+1) for x in a]) if b!=a)
   m[S,a]=rhs/k
 c={}
 for j in box:
  S=tuple(i for i in idx if j[i]<E[i]);T=tuple(i for i in idx if i not in S)
  if not S:continue
  total=F()
  for U in subsets(T):
   V=tuple(sorted(S+U))
   for b in product(*[range(E[i]) for i in U]):
    total+=(-1)**len(U)*m[V,tuple(j[i] if i in S else b[U.index(i)] for i in V)]
  d=prod(q[i]**(E[i]-j[i]) for i in idx);c[d]=total
 return c
cases=feasible=signfail=neg=pointunique=0
for n in range(2,61):
 ds=divisors(n)[1:]
 for p in range(1,6):
  c=formula(n,p)
  M=[]
  for d in ds:
   xs=[(n//d)*u for u in units(d)]
   M.append([sum((F(min(x*(n//k)%n,n-x*(n//k)%n),n)**p for x in xs),F())/len(xs) for k in ds]+[F(1)])
  ok,v=RREF(M)
  if c is None:
   signfail+=1
   assert not ok or v is None or any(x<0 for x in v) or v[-1]<=0,(n,p,v)
  else:
   assert ok and v is not None and [c[d] for d in ds]==v,(n,p,v,c)
   if min(v)<0:neg+=1
   else:
    feasible+=1
    mult={k:c[k]/(len(units(k))//2 or 1) for k in ds}
    # evaluate pointwise normalized uniform sign-pair weights
    for x in range(1,n):
     z=sum(mult[n//gcd(a,n)]*F(min((x*a)%n,n-(x*a)%n),n)**p for a in range(1,n//2+1))
     assert z==1,(n,p,x,z)
    # direct all point eqs for prime-power <=25, verify solution when unique
    if len(fac(n))==1 and n<=25:
     P=[[F(min((x*a)%n,n-(x*a)%n),n)**p for a in range(1,n//2+1)]+[F(1)] for x in range(1,n//2+1)]
     good,f=RREF(P)
     assert good
     if f is not None:
      assert f==[mult[n//gcd(a,n)] for a in range(1,n//2+1)]
      pointunique+=1
  cases+=1
print('PASS',cases,feasible,signfail,neg,pointunique)
