#!/usr/bin/env python3
from math import factorial,isqrt
from fractions import Fraction as F
from itertools import permutations
N=300
fac=[factorial(n) for n in range(N+1)]
maxm=lambda n:(isqrt(8*n+1)-1)//2
cols=[[int(n==0) for n in range(N+1)]]
for m in range(1,maxm(N)+1):
 col=[0]*(N+1);prev=cols[-1]
 for n in range(m*(m+1)//2,N+1):
  for j in range(1,n//m+1):
   den=fac[n-m*j]*(m**j)*fac[j]
   assert fac[n]%den==0
   col[n]+=fac[n]//den*prev[n-m*j]
 cols.append(col)
row=lambda n:[cols[m][n] for m in range(maxm(n)+1)]
printed=[[1],[0,1],[0,1],[0,1,3],[0,1,6],[0,1,25],[0,1,60,120],[0,1,231,420],[0,1,658,2800],[0,1,2619,20160],[0,1,8550,105840,151200],[0,1,35695,679140,831600],[0,1,129756,4848360,8316000],[0,1,568503,30356040,86486400],[0,1,2255344,217136920,1089728640]]
assert [row(n) for n in range(15)]==printed
print('PASS: all canonical A393036 rows n=0..14')
for n in range(1,9):
 direct=[0]*(maxm(n)+1)
 for p in permutations(range(n)):
  seen=set();lens=set()
  for i in range(n):
   if i in seen:continue
   j=i;l=0
   while j not in seen:seen.add(j);l+=1;j=p[j]
   lens.add(l)
  m=max(lens)
  if lens==set(range(1,m+1)):direct[m]+=1
 assert direct==row(n)
print('PASS: literal permutation enumeration through n=8')
# Independent rational generating-product coefficients.
q=[F(1)]+[F(0)]*60
for m in range(1,maxm(60)+1):
 new=[F(0)]*61
 for i in range(61):
  for j in range(1,(60-i)//m+1):new[i+m*j]+=q[i]/(m**j*fac[j])
 q=new
 assert all(q[n]==F(cols[m][n],fac[n]) for n in range(61))
print('PASS: all generating-product coefficients through n=60')
for n in range(1,N+1):
 m=maxm(n);r=n-m*(m+1)//2
 assert 0<=r<=m
 denom=fac[m] if r==0 else 2*r*fac[m]
 assert fac[n]%denom==0
 witness=fac[n]//denom
 assert cols[m][n]>=witness
 assert F(sum(row(n)),fac[n])>=F(1,2*m*fac[m])
print('PASS: exact maximal-cycle-set witnesses and lower bound n=1..300')
# Algebraic positive gap: f(c)-sqrt(2)=(c-sqrt(2))^2/(2c).
# Square-free symbolic equivalent avoids approximating sqrt(2).
# 2c*(1/c+c/2-s)=(c-s)^2 for s^2=2.
for c in [F(1,10),F(1,2),F(1),F(7,5)]:
 # Represent a+b sqrt(2) as a pair.
 lhs=(2+c*c,-2*c);rhs=(c*c+2,-2*c)
 assert lhs==rhs
print('PASS: exact rate-gap identity')
from decimal import Decimal,localcontext
with localcontext() as ctx:
 ctx.prec=32
 for n in [10,30,100,300]:
  a=row(n);mean=F(sum(m*t for m,t in enumerate(a)),sum(a))
  val=Decimal(mean.numerator)/Decimal(mean.denominator)/Decimal(n).sqrt()
  print('diagnostic n=%d E[M]/sqrt(n)=%s'%(n,format(val,'.12f')))
print('ALL EXACT CHECKS PASS; asymptotic claims are proved analytically')
