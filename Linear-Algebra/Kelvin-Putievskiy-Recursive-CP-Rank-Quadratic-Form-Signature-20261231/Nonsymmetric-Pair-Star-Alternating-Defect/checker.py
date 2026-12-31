"""Exact finite-field checks of alternating-defect correction matrices.
Only linear algebra/isotropy claims are tested here; rank upper theorem
requires infinite fields in the companion signed-star proof."""
from random import Random
from itertools import product
from collections import Counter
rng=Random(26124902)
def tr(A):return [list(x) for x in zip(*A)]
def mm(A,B,p):return [[sum(x*y for x,y in zip(a,b))%p for b in tr(B)] for a in A]
def sub(A,B,p):return [[(x-y)%p for x,y in zip(a,b)] for a,b in zip(A,B)]
def outer(u,v,p):return [[x*y%p for y in v] for x in u]
def rref(A,p):
 A=[list(z) for z in A];n=len(A[0]);m=len(A);J=[]
 for j in range(n):
  k=next((k for k in range(len(J),m) if A[k][j]%p),None)
  if k is None:continue
  i=len(J);A[i],A[k]=A[k],A[i];v=pow(A[i][j]%p,-1,p);A[i]=[z*v%p for z in A[i]]
  for k in range(m):
   if k!=i:
    v=A[k][j];A[k]=[(a-v*b)%p for a,b in zip(A[k],A[i])]
  J.append(j)
  if len(J)==m:break
 return A,J
def rank(A,p):return len(rref(A,p)[1])
def inv(A,p):
 n=len(A);R,J=rref([a+[int(i==j) for j in range(n)] for i,a in enumerate(A)],p)
 assert J==list(range(n))
 return [r[n:] for r in R]
def mv(A,x,p):return [sum(a*b for a,b in zip(r,x))%p for r in A]
def dot(a,b,p):return sum(x*y for x,y in zip(a,b))%p
def sym(A):return A==tr(A)
def isotropic(A,p):
 n=len(A)
 return next((x for x in product(range(p),repeat=n) if any(x) and dot(x,mv(A,x,p),p)==0),None)
cnt=Counter()
for p in (3,5,7):
 for n in (2,3,4,5):
  for trial in range(30):
   while True:
    S=[[rng.randrange(p) for _ in range(n)]for _ in range(n)]
    if rank(S,p)==n and not sym(S):break
   original=S;ks=rank(sub(S,tr(S),p),p)//2
   cnt['instances']+=1;cnt['starting skew rank '+str(2*ks)]+=1
   corrections=[]
   for k in range(ks,0,-1):
    K=sub(S,tr(S),p);assert rank(K,p)==2*k
    piv=rref(K,p)[1];U=[[row[j] for j in piv] for row in K]
    rows=rref(tr(U),p)[1];V=inv([U[i] for i in rows],p)
    L=[[0]*n for _ in range(2*k)]
    for i in range(2*k):
     for j,r in enumerate(rows):L[i][r]=V[i][j]
    J=mm(mm(L,K,p),tr(L),p);assert mm(mm(U,J,p),tr(U),p)==K
    O=inv(J,p)
    for tries in range(10000):
     x=[rng.randrange(p) for _ in range(2*k)];y=[rng.randrange(p) for _ in range(2*k)]
     a=dot(x,mv(O,y,p),p)
     if not a:continue
     y=[-v*pow(a,-1,p)%p for v in y];assert dot(x,mv(O,y,p),p)==p-1
     u=mv(U,x,p);v=mv(U,y,p);B=outer(u,v,p);T=sub(S,B,p)
     if rank(T,p)==n:
      assert rank(sub(T,tr(T),p),p)==2*k-2
      break
    else:raise AssertionError('bounded pair search failed')
    corrections.append(B);cnt['rank-one steps']+=1;S=T
   assert sym(S) and rank(S,p)==n
   # Last update is adjustable along v v^T without changing rank-one nature.
   for c in range(p):
    vv=outer(v,v,p);change=[[c*x%p for x in r]for r in vv];H=sub(S,change,p)
    if rank(H,p)==n:
     z=isotropic(H,p)
     if z is not None:
      corrections[-1]=[[(a+b)%p for a,b in zip(r,s)]for r,s in zip(corrections[-1],change)]
      assert rank(corrections[-1],p)==1
      assert sym(H) and dot(z,mv(H,z,p),p)==0
      out=original
      for B in corrections:
       assert rank(B,p)==1;out=sub(out,B,p)
      assert out==H
      cnt['isotropic corrected']+=1
      break
   else:raise AssertionError('isotropic tune failed')
print('PASS',dict(cnt))
