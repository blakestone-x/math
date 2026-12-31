from math import comb
from itertools import combinations
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def partitions(n,cap):
 if n==0:
  yield ()
 else:
  for v in range(min(n,cap),1-1,-1):
   for t in partitions(n-v,v):yield (v,)+t
def poly(heightrows,N):
 # process from bottom towards top; picked columns strictly increasing
 d=[[0]*(N+1) for _ in range(N+1)];d[0][0]=1
 for width in reversed(heightrows):
  for j in range(N,0,-1):
   pref=d[j-1][0]
   for c in range(1,width+1):
    d[j][c]+=pref;pref+=d[j-1][c]
 return [sum(x) for x in d]
def reconstruct(f,N,p):
 h=[]; rem=0
 for m in range(1,N+1):
  r=N-m+1; l=r-1
  residual=f[r]-C(p,r)*C(N,r)
  cells=[(row,col) for col,H in enumerate(h,1) for row in range(1,H+1)]
  for j in range(1,r+1):
   for subset in combinations(cells,j):
    z=sorted(subset)
    if any(z[u][0]>=z[u+1][0] or z[u][1]<=z[u+1][1] for u in range(j-1)):continue
    c=max(col for row,col in z)
    residual-=C(p,r-j)*C(N-c,r-j)
  x,res=divmod(residual,C(p,l));assert res>=0
  h.append(x)
 return h
ncase=ncol=0
for N in range(1,7):
 p=N+3*N**4
 for size in range(N+1):
  for lam in partitions(size,N):
   f=poly((N,)*p+lam,N)
   got=reconstruct(f,N,p)
   want=[sum(v>=c for v in lam) for c in range(1,N+1)]
   assert got==want,(N,lam,got,want)
   ncase+=1;ncol+=N
 print(N,ncase,ncol,flush=True)
print('PASS',ncase,ncol)
