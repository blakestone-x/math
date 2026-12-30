from fractions import Fraction as F
from itertools import combinations
import random,json
def sub(A,R,C):return [[A[i][j] for j in C] for i in R]
def rank(A):
 A=[r[:] for r in A]
 n=len(A);m=len(A[0]) if n else 0
 r=0
 for j in range(m):
  p=next((i for i in range(r,n) if A[i][j]),None)
  if p is None:continue
  A[r],A[p]=A[p],A[r]
  a=A[r][j];A[r]=[v/a for v in A[r]]
  for i in range(r+1,n):
   a=A[i][j]
   if a:A[i]=[x-a*y for x,y in zip(A[i],A[r])]
  r+=1
  if r==n:break
 return r
def inverse(A):
 n=len(A);X=[row[:]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
 for j in range(n):
  p=next(i for i in range(j,n) if X[i][j])
  X[j],X[p]=X[p],X[j]; a=X[j][j];X[j]=[v/a for v in X[j]]
  for i in range(n):
   if i!=j:
    a=X[i][j]
    X[i]=[x-a*y for x,y in zip(X[i],X[j])]
 return [x[n:] for x in X]
def product(A,B):
 return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]
def step(A,b,sym):
 n=len(A);R=tuple(range(b));T=tuple(range(b,n))
 r=rank(sub(A,R,R))
 if not r:return r,sub(A,T,T)
 selected=None
 for I in combinations(R,r):
  for J in ([I] if sym else combinations(R,r)):
   if rank(sub(A,I,J))==r:selected=I,J;break
  if selected:break
 assert selected is not None
 I,J=selected
 if not T:return r,[]
 C=product(product(sub(A,T,J),inverse(sub(A,I,J))),sub(A,I,T))
 D=sub(A,T,T)
 S=[[x-y for x,y in zip(a,b)] for a,b in zip(D,C)]
 # rank equality on deliberately restricted pivot+future submatrix
 assert rank(sub(A,I+T,J+T))==r+rank(S)
 if sym:assert S==list(map(list,zip(*S)))
 return r,S
rng=random.Random(20261230)
fixtures=steps=nonfull=shift_checks=0
for sym in (False,True):
 for _ in range(400):
  n=rng.randrange(2,11); A=[[F(rng.randrange(-1,2)) for j in range(n)] for i in range(n)]
  if sym:
   for i in range(n):
    for j in range(i):A[i][j]=A[j][i]
  orig=rank(A); total=0; fixtures+=1
  while A:
   n=len(A);b=rng.randrange(1,min(4,n)+1)
   # perturb an untouched future diagonal block, all prior and cross entries fixed
   change=[[F(rng.randrange(-2,3)) for _ in range(n-b)]for _ in range(n-b)]
   if sym:
    for i in range(n-b):
     for j in range(i):change[i][j]=change[j][i]
   B=[x[:] for x in A]
   for i in range(n-b):
    for j in range(n-b):B[b+i][b+j]+=change[i][j]
   r,S=step(A,b,sym);r2,T=step(B,b,sym)
   assert r==r2
   assert [[y-x for x,y in zip(a,c)]for a,c in zip(S,T)]==change
   shift_checks+=len(change)**2
   total+=r;steps+=1;nonfull+=r<b;A=S
  assert orig>=total
print(json.dumps(dict(fixtures=fixtures,schur_steps=steps,deficient_pivots=nonfull,future_offset_entry_checks=shift_checks,status='PASS')))
