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
 if p%24==17:assert r<m+1;counts['class17_first_stage_tests']+=1
 counts['odd_primes']+=1
print('PASS exact Franel recurrence: 399 indices')
print('PASS exact binomial-cube reciprocity and reversed Hankel identity:',cells,'matrix cells')
print('PASS modular elimination:',dict(sorted(counts.items())))
print('First stage: p=5 mod8. Class17 is proved by the second-stage argument, not these finite tests.')
G=[sum(comb(n,k)**2*comb(2*k,k) for k in range(n+1)) for n in range(401)]
for n in range(401):assert G[n]==sum(comb(n,k)*F[k] for k in range(n+1))
for n in range(2,401):assert n*n*G[n]==(10*n*n-10*n+3)*G[n-1]-9*(n-1)**2*G[n-2]
count=0;target=0;cells=0
for p in range(5,402,2):
 if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
 m=(p-1)//2;g=[x%p for x in G[:p]];chi=pow(-3,m,p)
 assert g[-1]==chi and g[-2]*3%p==chi
 assert all(g[n]==chi*pow(9,n,p)*g[p-1-n]%p for n in range(p))
 B=[[g[i+j] for j in range(m+1)]for i in range(m+1)]
 E=[pow(9,-i,p) for i in range(m+1)]
 for i in range(m+1):
  for j in range(m+1):assert B[m-i][m-j]==chi*E[i]*B[i][j]*E[j]%p;cells+=1
 r=rank_mod(B,p)
 if p%4==1 and p%24!=1:assert r<m+1;target+=1
 if p in (5,17):print('sanity prime',p,'shifted Hankel size',m+1,'rank',r)
 count+=1
print('PASS Barrucand exact sum/transform:401 indices; recurrence:399 indices')
print('PASS shifted endpoints and reversal:',count,'primes;',cells,'matrix cells')
print('PASS full conjecture finite replay:',target,'target primes <=401')
print('THEOREM: all primes p=1mod4, p!=1mod24; no converse or valuation asserted.')
