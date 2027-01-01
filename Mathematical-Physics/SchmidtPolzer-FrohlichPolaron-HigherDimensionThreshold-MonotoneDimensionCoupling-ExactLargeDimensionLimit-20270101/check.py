from fractions import Fraction as F
from random import Random
from itertools import product
rng=Random(20270101)

def dot(x,y):return sum((a*b for a,b in zip(x,y)),F(0))
def invert_det(A):
 n=len(A); B=[list(map(F,A[i]))+[F(i==j) for j in range(n)] for i in range(n)]; D=F(1)
 for k in range(n):
  pivot=next(i for i in range(k,n) if B[i][k])
  if pivot!=k:B[k],B[pivot]=B[pivot],B[k];D=-D
  t=B[k][k];D*=t;B[k]=[z/t for z in B[k]]
  for i in range(n):
   if i==k:continue
   t=B[i][k];B[i]=[a-t*b for a,b in zip(B[i],B[k])]
 return [row[n:] for row in B],D

def q(A,v):return dot(v,[dot(row,v) for row in A])
def setup(n,marks,scale):
 A=[[F(i==j) for j in range(n)] for i in range(n)]
 for u,v in marks:
  for i,j in product(range(n),repeat=2):A[i][j]+=u*u*scale*v[i]*v[j]
 return A

def random_mark(n):
 a=rng.randrange(n);b=rng.randrange(a+1,n+1);u=F(rng.randrange(1,9),rng.randrange(1,6));return u,tuple(F(a<=i<b) for i in range(n))

cases=0
for _ in range(400):
 n=rng.randrange(2,9);d1=rng.randrange(2,9);d2=rng.randrange(d1,d1+10);r=F(d2,d1)
 lo=[random_mark(n) for _ in range(rng.randrange(10))];hi=[m for m in lo if rng.randrange(2)]
 Ah=setup(n,hi,1/r);Al=setup(n,lo,F(1));IH,DH=invert_det(Ah);IL,DL=invert_det(Al)
 one=tuple(F(1) for i in range(n));assert q(IH,one)>=q(IL,one)
 for _ in range(10):
  u,v=random_mark(n);qh=q(IH,v);ql=q(IL,v);assert qh>=ql
  h=1+u*u*qh/r;l=1+u*u*ql
  assert h**d2>=l**d1  # exact squared acceptance comparison (20)-(21)
  _,DHn=invert_det(setup(n,hi+[(u,v)],1/r));_,DLn=invert_det(setup(n,lo+[(u,v)],F(1)))
  assert DHn/DH==h and DLn/DL==l
  cases+=1
print('PASS',cases,'exact rational determinant updates and scaled acceptance orders; 400 endpoint variance orders')
