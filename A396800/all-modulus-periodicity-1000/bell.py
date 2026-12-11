from math import comb

def coefficients(d,N,mod=None):
 red=(lambda v:v%mod) if mod else (lambda v:v)
 G=[[0]*(N+1)for _ in range(d)]
 B=[[[0]*(N+1)for _ in range(N+1)]for _ in range(d-1)]
 E=[0]*(N+1);E[0]=1
 C=[[1]]
 for n in range(1,N+1):C.append([1]+[red(C[-1][k-1]+C[-1][k]) for k in range(1,n)]+[1])
 for b in B:b[0][0]=1
 for n in range(1,N+1):
  G[0][n]=red(n*E[n-1])
  for level in range(d-1):
   b=B[level];g=G[level];b[n][1]=g[n];b[n][n]=1
   for k in range(2,n):
    b[n][k]=red(sum(C[n-1][j-1]*g[j]*b[n-j][k-1]for j in range(1,n-k+2)))
   G[level+1][n]=red(sum(G[0][k]*b[n][k]for k in range(1,n+1)))
  E[n]=red(sum(C[n-1][k-1]*G[-1][k]*E[n-k]for k in range(1,n+1)))
 return G[0]

