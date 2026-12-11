#!/usr/bin/env python3
from math import factorial,isqrt
from fractions import Fraction as F
from itertools import permutations
N=300;fac=[factorial(n) for n in range(N+1)]
h=lambda n:(isqrt(8*n+1)-1)//2
A=[int(n==0) for n in range(N+1)];D=[0]*(N+1)
Z=A[:];W=D[:]
for m in range(1,h(N)+1):
 a=[0]*(N+1);d=a[:]
 for n in range(m*(m+1)//2,N+1):
  for j in range(1,n//m+1):
   den=fac[n-m*j]*m**j*fac[j];assert fac[n]%den==0
   c=fac[n]//den;a[n]+=c*A[n-m*j];d[n]+=c*(D[n-m*j]+j*A[n-m*j])
 A,D=a,d
 for n in range(N+1):Z[n]+=a[n];W[n]+=d[n]
# Independent bivariate rational EGF multiplication, complete rows through 13.
q={(0,0):F(1)};counts=[{} for n in range(14)];counts[0][0]=1
for m in range(1,h(13)+1):
 nq={}
 for (n,k),v in q.items():
  for j in range(1,(13-n)//m+1):
   idx=(n+m*j,k+j);nq[idx]=nq.get(idx,F(0))+v/(m**j*fac[j])
 q=nq
 for (n,k),v in q.items():
  value=v*fac[n];assert value.denominator==1
  counts[n][k]=counts[n].get(k,0)+int(value)
printed=[[1],[1],[1],[3,1],[6,1],[15,10,1],[120,45,15,1],[525,105,21,1],[1680,1540,210,28,1],[10080,8505,3780,378,36,1],[151200,75600,29925,8190,630,45,1],[1108800,333795,86625,16170,990,55,1],[6468000,5405400,1171170,218295,29700,1485,66,1],[43243200,49249200,20855835,3513510,495495,51480,2145,78,1]]
for n in range(14):
 assert [counts[n][k] for k in sorted(counts[n])]==printed[n]
 assert sum(counts[n].values())==Z[n]
 assert sum(k*v for k,v in counts[n].items())==W[n]
print('PASS: all 14 canonical A392215 rows and independent exact first moments')
for n in range(1,9):
 c={}
 for p in permutations(range(n)):
  seen=set();lens=[]
  for i in range(n):
   if i in seen:continue
   j=i;l=0
   while j not in seen:seen.add(j);l+=1;j=p[j]
   lens.append(l)
  if set(lens)==set(range(1,max(lens)+1)):c[len(lens)]=c.get(len(lens),0)+1
 assert c==counts[n]
print('PASS: literal permutation enumeration through n=8')
for k in range(1,101):
 for m in range(1,k+1):assert m*k-m*(m-1)//2<=k*(k+1)//2
for n in range(1,N+1):
 m=h(n);assert F(Z[n],fac[n])>=F(1,2*m*fac[m])
print('PASS: deterministic minimum-cycle bound and normalizing lower witnesses')
from decimal import Decimal,localcontext
with localcontext() as ctx:
 ctx.prec=32
 for n in [10,30,100,300]:
  v=Decimal(W[n])/Decimal(Z[n])/Decimal(n).sqrt()
  print('diagnostic n=%d E[L]/sqrt(n)=%s'%(n,format(v,'.12f')))
print('ALL EXACT CHECKS PASS; asymptotic claims are proved analytically')
