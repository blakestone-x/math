from math import comb

def coefficients(d,N,mod=None):
 red=(lambda v:v%mod) if mod else (lambda v:v)
 G=[[0]*(N+1)for _ in range(d)]
 B=[[[0]*(N+1)for _ in range(N+1)]for _ in range(d-1)]
 E=[0]*(N+1);E[0]=1
 for b in B:b[0][0]=1
 for n in range(1,N+1):
  G[0][n]=red(n*E[n-1])
  for level in range(d-1):
   b=B[level];g=G[level];b[n][1]=g[n];b[n][n]=1
   for k in range(2,n):
    b[n][k]=red(sum(comb(n-1,j-1)*g[j]*b[n-j][k-1]for j in range(1,n-k+2)))
   G[level+1][n]=red(sum(G[0][k]*b[n][k]for k in range(1,n+1)))
  E[n]=red(sum(comb(n-1,k-1)*G[-1][k]*E[n-k]for k in range(1,n+1)))
 return G[0]

def P(d):return 21*d*(16760*d**4-17100*d**3+6890*d*d-995*d+47)
def v2(n):return (n&-n).bit_length()-1
for d in range(1,25):
 a=coefficients(d,7)
 assert a[3]-3==6*d
 assert a[7]-7==P(d)
 if d<=6:print('interpolation certificate',d,a[7]-7)
 assert v2(a[3]-3)==1 if d%2 else v2(a[7]-7)==v2(d)
print('PASS degree5 polynomial certified at six points; 18 extra exact parameter checks')
for d in [1,2,3,4,6,8,12,16,24,32,48,64]:
 r=max(1,v2(d));a=coefficients(d,48,2**(r+1))
 assert all((a[n]-n)%2**r==0 for n in range(1,49))
 witness=3 if d%2 else 7
 assert (a[witness]-witness)%2**(r+1)!=0
 print('PASS prefix48 and sharp witness',d,'r',r,'n',witness)
