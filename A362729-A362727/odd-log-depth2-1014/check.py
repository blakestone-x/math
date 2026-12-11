from math import isqrt

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def data(N):
 A=[1,3]
 for n in range(1,N):
  u=(11*n*n+11*n+3)*A[n]+n*n*A[n-1]
  assert u%(n+1)**2==0
  A.append(u//(n+1)**2)
 return A, [0]+[(2*A[n]-A[n-1])//5 for n in range(1,N+1)], [0]+[(A[n]+2*A[n-1])//5 for n in range(1,N+1)]
def diagonal(b,N):
 c=[1]
 for k in range(1,N+1):
  u=2*N*sum(b[j]*c[k-j] for j in range(1,k+1,2))
  assert u%k==0
  c.append(u//k)
 return c[-1]
A,b,c=data(31**2)
for p in range(7,200):
 if not prime(p):continue
 H=sum(b[a]*b[p-a]*pow(a*a,-1,p) for a in range(1,p))%p
 Hc=sum(c[a]*c[p-a]*pow(a*a,-1,p) for a in range(1,p))%p
 assert H==Hc==0 # finite evidence only, NOT a theorem for all primes
 assert all((b[p-a]-(-1)**(a-1)*c[a])%p==0 for a in range(1,p))
 assert all((c[p-a]-(-1)**a*b[a])%p==0 for a in range(1,p))
 if p<=31:
  for v in (b,c):
   for k in range(p):
    for a in range(1,p):assert (v[p*k+a]-A[k]*v[a])%p==0
   for s in range(2,p,2):
    W=sum(A[k]*A[s-1-k] for k in range(0,s,2))%p
    C=sum(v[i]*v[p*s-i]*pow(i*(p*s-i),-1,p) for i in range(1,p*s,2) if i%p)%p
    HV=sum(v[a]*v[p-a]*pow(a*a,-1,p) for a in range(1,p))%p
    assert (C+HV*W)%p==0
   D=diagonal(v,p*p)-diagonal(v,p)
   assert D%p**5==0
   K=sum(v[p-s]*pow(p-s,-1,p)*sum(A[k]*A[s-1-k] for k in range(0,s,2)) for s in range(2,p,2))%p
   assert (D//p**5+4*HV*K)%p==0
   assert D%p**6==0
  print('p=',p,'both depth2 residues, Lucas, reflection, quadratic factorization PASS')
print('43 primes 7..199: H=Hc=0 and reflection PASS (evidence only)')
print('8 primes 7..31: exact p^2 diagonal computation and defect factorization PASS')
# The above actual H values are zero; test the factorization independently
# on synthetic source data with exact p-dilation and block-Lucas properties.
from fractions import Fraction as Q

def qdiagonal(v,N):
 z=[Q(1)]
 for k in range(1,N+1):z.append(Q(2*N,k)*sum(v[j]*z[k-j] for j in range(1,k+1,2)))
 return z[-1]
def res(q,p):return q.numerator*pow(q.denominator,-1,p)%p
for p in (7,11):
 for seed in (1,2,3):
  A0=[1]+[k*k+seed*k+2 for k in range(1,p)]
  low=[0]+[a*a+seed for a in range(1,p)]
  v=[0]*(p*p+1)
  for n in range(1,p*p+1):
   k,a=divmod(n,p)
   v[n]=v[k] if a==0 else A0[k]*low[a]
  H=sum(v[a]*v[p-a]*pow(a*a,-1,p) for a in range(1,p))%p
  K=sum(v[p-s]*pow(p-s,-1,p)*sum(A0[k]*A0[s-1-k] for k in range(0,s,2)) for s in range(2,p,2))%p
  D=qdiagonal(v,p*p)-qdiagonal(v,p)
  assert res(D/Q(p**5),p)==(-4*H*K)%p
  print('synthetic p,seed,H,K,D/p^5=',p,seed,H,K,res(D/Q(p**5),p),'PASS')
for p in (7,11,13,17,19,23,29,31,37,41,43,47):
 Ks=[sum(v[p-s]*pow(p-s,-1,p)*sum(A[k]*A[s-1-k] for k in range(0,s,2)) for s in range(2,p,2))%p for v in (b,c)]
 print('actual p,K_b,K_c=',p,*Ks)
for p in (3,5):
 for name,v in [('b',b),('c',c)]:
  D=diagonal(v,p*p)-diagonal(v,p)
  val=0
  while D and D%p==0:D//=p;val+=1
  print('boundary p,target,v_p(D)=',p,name,val)
for name,v in [('b',b),('c',c)]:
 zeros=[]
 for p in range(7,200):
  if not prime(p):continue
  K=sum(v[p-s]*pow(p-s,-1,p)*sum(A[k]*A[s-1-k] for k in range(0,s,2)) for s in range(2,p,2))%p
  if not K:zeros.append(p)
 print('K zero primes 7..199:',name,zeros)
