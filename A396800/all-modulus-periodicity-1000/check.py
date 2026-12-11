from math import comb
from random import Random
from bell import coefficients

def bounds(p,r):
 L=p*r-1; K=L*L*(L+1)//2; s=0
 while p**(s+1)<=K:s+=1
 return K,K+r,(p-1)*p**(r+s)

def mul(a,b,m):
 N=len(a)-1
 return [sum(comb(n,k)*a[k]*b[n-k] for k in range(n+1))%m for n in range(N+1)]
def power(a,k,m):
 b=[1]+[0]*(len(a)-1)
 while k:
  if k&1:b=mul(b,a,m)
  a=mul(a,a,m);k//=2
 return b
def exp(a,m):
 N=len(a)-1;out=[1]+[0]*N
 assert a[0]==0
 for n in range(1,N+1):
  out[n]=sum(comb(n-1,k-1)*a[k]*out[n-k]for k in range(1,n+1))%m
 return out
rng=Random(9982026)
for p,r in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(5,2),(7,1)]:
 m=p**r;L=p*r-1;N=64
 for trial in range(3):
  h=[1]+[rng.randrange(m)for _ in range(N)]
  y=h[:];y[0]=0
  assert not any(power(y,p*r,m))
  f=[0]+[(n*h[n-1])%m for n in range(1,N+1)]
  rhs=[0]*(N+1);yk=[1]+[0]*N
  for k in range(L+1):
   for n in range(k,N+1):rhs[n]=(rhs[n]+comb(n,k)*yk[n-k])%m
   yk=mul(yk,y,m)
  rhs=mul([1]*(N+1),rhs,m)
  assert rhs==exp(f,m)
 K,start,T=bounds(p,r)
 for k in range(K+1):
  for n in [start,start+1,start+7,start+37]:
   assert (comb(n+T,k)-comb(n,k))%m==0
   for j in [0,1,p,p+1,m-1]:
    assert (comb(n+T,k)*pow(j,n+T-k,m)-comb(n,k)*pow(j,n-k,m))%m==0
 print('PASS algebra identities and modes',p,r,'K,N,T=',K,start,T,flush=True)
for p,r,ds in [(2,1,[1,2,3,4,5,6]),(2,2,[1,2,3,4,5,6]),(3,1,[1,2,3,4,5,6]),(5,1,[1,2,4])]:
 K,start,T=bounds(p,r);N=start+T+8;m=p**r
 for d in ds:
  a=coefficients(d,N,m)
  assert all(a[n+T]==a[n] for n in range(start,N-T+1))
  print('PASS independent Bell sequence',p,r,'d',d,'through',N,flush=True)
print('ALL CHECKS PASS')
