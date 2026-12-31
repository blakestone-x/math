from fractions import Fraction as F
from itertools import combinations
def solve(A,b):
 A=[r+[y] for r,y in zip(A,b)]
 for j in range(len(A)):
  k=next(k for k in range(j,len(A)) if A[k][j])
  A[j],A[k]=A[k],A[j];z=A[j][j];A[j]=[v/z for v in A[j]]
  for i in range(len(A)):
   if i!=j:
    z=A[i][j];A[i]=[x-z*y for x,y in zip(A[i],A[j])]
 return [r[-1] for r in A]
def finish(a):
 c=1-2*a
 K=[[F(0) if i==j else c if (i-j)%4==2 else a for j in range(4)]for i in range(4)]
 # recurse by visited set, solving intra-set system; no hit inclusion-exclusion
 d={}
 for q in range(3,0,-1):
  for S in combinations(range(4),q):
   for y in set(range(4))-set(S):
    A=[[F(i==j)-K[i][j] for j in S]for i in S]
    b=[]
    for i in S:
     b.append(sum(K[i][z]*(F(z==y) if q==3 else d[tuple(sorted(S+(z,))),z,y] if z!=y else F(0)) for z in set(range(4))-set(S)))
    for i,v in zip(S,solve(A,b)):d[S,i,y]=v
 return [[F(0) if i==j else d[(i,),i,j] for j in range(4)]for i in range(4)]
seen=0
for d in range(3,51):
 for k in range(1,d):
  a=F(k,d)
  if a>=F(1,2):continue
  P=finish(a);Q=2*a*(1-a)/(1+a)
  assert all(P[i][j]==(F(0) if i==j else Q if (i-j)%4==2 else (1-Q)/2)for i in range(4)for j in range(4))
  if a>F(1,3):assert finish((1-a)/(1+a))==P
  seen+=1
print('PASS',seen,finish(F(2,5))[0],finish(F(3,7))[0])
