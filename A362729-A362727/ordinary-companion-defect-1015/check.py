from fractions import Fraction as Q
from math import isqrt,comb

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def ordinary(v,N):
 z=[Q(1)]
 for k in range(1,N+1):z.append(Q(N,k)*sum(v[j]*z[k-j] for j in range(1,k+1)))
 return z[-1]
def res(q,p):return q.numerator*pow(q.denominator,-1,p)%p
A=[sum(comb(n,k)**2*comb(n+k,k) for k in range(n+1)) for n in range(200)]
b=[0];c=[0]
for n in range(1,200):
 u=2*A[n]-A[n-1];w=A[n]+2*A[n-1]
 assert u%5==w%5==0
 b.append(u//5);c.append(w//5)
for label,v in [('A362728',b),('A362726',c)]:
 count=0
 for p in range(7,200):
  if not prime(p):continue
  H=sum(v[a]*v[p-a]*pow(a*a,-1,p) for a in range(1,p))%p
  D=ordinary(v,p)-v[1]
  assert res(D/Q(p*p),p)==(-H*pow(2,-1,p))%p
  assert res(D,p**3)==0
  count+=1
 print(label,count,'prime defects and observed cubic congruences PASS (finite evidence only)')
for p in (7,11):
 for seed in (1,2,3):
  v=[0]+[j*j+seed for j in range(1,p)]+[1+seed]
  H=sum(v[a]*v[p-a]*pow(a*a,-1,p) for a in range(1,p))%p
  D=ordinary(v,p)-v[1]
  assert res(D/Q(p*p),p)==(-H*pow(2,-1,p))%p
  assert H!=0
  print('synthetic p,seed,H,D/p^2=',p,seed,H,res(D/Q(p*p),p),'PASS')
print('No all-prime H vanishing asserted; all-prime equivalence proved in provenance.md')
