from math import comb,isqrt
from collections import Counter

def rank_mod(A,p):
 A=[r[:] for r in A];n=len(A);r=0
 for j in range(n):
  t=next((i for i in range(r,n) if A[i][j]),None)
  if t is None: continue
  A[r],A[t]=A[t],A[r]
  u=pow(A[r][j],-1,p);A[r]=[x*u%p for x in A[r]]
  for i in range(r+1,n):
   u=A[i][j]
   if u: A[i]=[(x-u*y)%p for x,y in zip(A[i],A[r])]
  r+=1
 return r
F=[sum(comb(n,k)**3 for k in range(n+1)) for n in range(401)]
for n in range(2,401): assert n*n*F[n]==(7*n*n-7*n+2)*F[n-1]+8*(n-1)**2*F[n-2]
counts=Counter();cells=0
for p in range(3,402,2):
 if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
 m=(p-1)//2;f=[x%p for x in F[:p]]
 for n in range(p):assert f[n]==pow(-8,n,p)*f[p-1-n]%p
 H=[[f[i+j] for j in range(m+1)]for i in range(m+1)]
 D=[pow(-8,-i,p)for i in range(m+1)]
 for i in range(m+1):
  for j in range(m+1):assert H[m-i][m-j]==D[i]*H[i][j]*D[j]%p;cells+=1
 r=rank_mod(H,p)
 if p%8==5:assert r<m+1;counts['proved_class_primes']+=1
 if p%24==17:assert r<m+1;counts['remaining_class_tests_only']+=1
 counts['odd_primes']+=1
print('PASS exact Franel recurrence: 399 indices')
print('PASS exact binomial-cube reciprocity and reversed Hankel identity:',cells,'matrix cells')
print('PASS modular elimination:',dict(sorted(counts.items())))
print('Scope: theorem for p=5 mod8; p=17 mod24 checks are NOT a proof.')
