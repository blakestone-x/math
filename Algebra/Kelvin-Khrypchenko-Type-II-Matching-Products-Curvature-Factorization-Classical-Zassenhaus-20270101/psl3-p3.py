# Exact type-II kernel on sl_3 / <I> over F_3. Field extension preserves rank.
from itertools import combinations
p=3
n=7
# basis: H=diag(1,-1,0), E_01,E_02,E_10,E_12,E_20,E_21
order=[(i,j) for i in range(3) for j in range(3) if i!=j]
def mat():
 return [[0]*3 for _ in range(3)]
H=mat();H[0][0]=1;H[1][1]=-1
basis=[H]
for i,j in order:
 X=mat();X[i][j]=1;basis.append(X)
def br(X,Y):
 return [[sum(X[i][k]*Y[k][j]-Y[i][k]*X[k][j] for k in range(3))%3 for j in range(3)] for i in range(3)]
def coord(X):
 assert sum(X[i][i] for i in range(3))%3==0
 return [(X[0][0]-X[2][2])%3]+[X[i][j] for i,j in order]
B=[[coord(br(X,Y)) for Y in basis] for X in basis]
def type_ii_rows():
 for a,b,c in combinations(range(n),3):
  rows=[[0]*(n*n) for _ in range(n)]
  for x,y,z in [(a,b,c),(b,c,a),(c,a,b)]:
   for v,k in enumerate(B[y][z]):
    for u in range(n):
     for w,r in enumerate(B[x][u]):
      rows[w][u*n+v]=(rows[w][u*n+v]+k*r)%3
  yield from rows
def rank(M):
 M=[list(r) for r in M];rows=len(M);cols=len(M[0]);pivots=[];i=0
 for j in range(cols):
  k=next((k for k in range(i,rows) if M[k][j]),None)
  if k is None:continue
  M[i],M[k]=M[k],M[i];t=pow(M[i][j],-1,3);M[i]=[(t*x)%3 for x in M[i]]
  for k in range(i+1,rows):
   t=M[k][j]
   if t:M[k]=[(x-t*y)%3 for x,y in zip(M[k],M[i])]
  pivots.append(j);i+=1
 return i,pivots
R=list(type_ii_rows());r,P=rank(R)
I=[int(i==j) for i in range(n) for j in range(n)]
assert all(sum(x*y for x,y in zip(row,I))%3==0 for row in R)
print('rows',len(R),'columns',n*n,'rank',r,'kernel dim',n*n-r,'pivots',P)
assert r==n*n-1
print('PASS')
