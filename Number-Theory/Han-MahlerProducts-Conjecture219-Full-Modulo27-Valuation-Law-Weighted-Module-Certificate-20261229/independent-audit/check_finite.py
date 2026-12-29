from itertools import product
P=27
rho=[1,-1,0,0,1,3,2]

def coeffs(K):
 a=[1]+[0]*(K-1); M=1
 while M<K:
  b=[0]*K
  for j,c in enumerate(rho):
   for i in range(K-j*M): b[i+j*M]=(b[i+j*M]+c*a[i])%P
  a=b;M*=3
 return [0]+a

def val(x):
 if not x:return 3
 return 0 if x%3 else 1 if x%9 else 2

def det(M):
 A=[r[:] for r in M];n=len(A);det=1
 for i in range(n):
  k,l=min(product(range(i,n),repeat=2),key=lambda kl:val(A[kl[0]][kl[1]]));a=A[k][l];v=val(a)
  if v==3:return 0
  if k!=i:A[k],A[i]=A[i],A[k];det=-det
  if l!=i:
   for r in A:r[l],r[i]=r[i],r[l]
   det=-det
  det=det*a%P
  if not det:return 0
  q=3**v; mi=P//q; inv=pow(a//q,-1,mi)
  for j in range(i+1,n):
   u=(A[j][i]//q*inv)%mi
   if u:
    for k in range(i+1,n):A[j][k]=(A[j][k]-u*A[i][k])%P
   A[j][i]=0
 return det
if __name__=='__main__':
 f=coeffs(360)
 for n in range(2,151):
  d=det([[f[i+j] for j in range(n)] for i in range(n)])
  assert val(d)==(2 if n%27==1 else 1 if n%27 in [10,19] else 0),(n,d)
 print('149 exact determinants modulo 27 passed n=2..150')
