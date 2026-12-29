from fractions import Fraction as F
from itertools import product
def matmul(A,B):
 n=len(A);k=len(B);m=len(B[0]);return [[sum(A[i][j]*B[j][l] for j in range(k)) for l in range(m)] for i in range(n)]
def psd(A):
 A=[list(map(F,r)) for r in A];n=len(A)
 for i in range(n):
  p=A[i][i]
  if p<0:return False
  if p==0:
   if any(A[j][i] for j in range(i+1,n)):return False
   continue
  for j in range(i+1,n):
   for k in range(j,n):
    x=A[j][k]-A[j][i]*A[k][i]/p
    A[j][k]=x;A[k][j]=x
 return True
count=0
for l in [3,5,7,9]:
 n=l*l;A=[[0]*n for _ in range(n)]
 for x,y in product(range(l),repeat=2):
  for sig in [-1,1]:
   for off in [0,1]:
    A[x*l+y][((x+sig*(2*y+off))%l)*l+y]+=1
    A[x*l+y][x*l+(y+sig*(2*x+off))%l]+=1
 assert all(sum(a)==8 for a in A)
 assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
 A2=matmul(A,A)
 assert psd([[50*n*(i==j)-n*A2[i][j]+14 for j in range(n)] for i in range(n)])
 B=[[A[i][j]+8*(i==j) for j in range(n)] for i in range(n)]
 P=[[int(i==j) for j in range(n)] for i in range(n)]
 for t in range(1,5):
  P=matmul(P,B);D=16**t
  assert all(sum(p)==D for p in P)
  assert all(P[i][j]==P[j][i] and P[i][j]>=0 for i in range(n) for j in range(n))
  assert all(sum(P[i][j]-P[0][j] for j in range(n))==0 for i in range(n))
  count+=n*n
print('4 exact MGG finite spectral PSD and',count,'powered integer entries')
import sympy as S
edges=[(0,1),(0,1),(1,2),(2,0),(2,3),(2,3),(3,0)]
B=S.zeros(4,len(edges)); A=S.zeros(4)
for j,(i,k) in enumerate(edges):
 B[i,j]=B[k,j]=1;A[i,k]+=1;A[k,i]+=1
D=S.diag(*[sum(B[i,j] for j in range(B.cols)) for i in range(4)])
assert B*B.T==D+A
R=D.inv()*A
U=S.zeros(4+len(edges));U[:4,4:]=D.inv()*B;U[4:,:4]=B.T/2
v=S.Symbol('v')
assert S.expand(U.charpoly(v).as_expr()-v**(len(edges)-4)*((R+S.eye(4))/2).charpoly(v).as_expr().subs(v,v**2))==0
assert (B*B.T).det()!=0
print('exact subdivision incidence, characteristic polynomial, nonbipartite full rank PASS')

