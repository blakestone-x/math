#!/usr/bin/env python3
from math import comb, factorial
from fractions import Fraction as F
from itertools import permutations

N=300
B=[0]*(N+1);B[0]=1
for k in range(1,N+1):
 f=factorial(k-1)
 for n in range(N,k-1,-1):B[n]+=comb(n,k)*f*B[n-k]
A=[0]*(N+1);D=[0]*(N+1);A[0]=1
for n in range(1,N+1):
 for j in range(1,n+1):
  w=comb(n-1,j-1)*B[j]
  A[n]+=w*A[n-j];D[n]+=w*(A[n-j]+D[n-j])
printed=[1,1,2,9,44,270,2064,17682,171296,1867968,22470840,294493320,4195969392,64416698112,1059685905264,18609306423120,347179119075840,6855335163907200,142889687354283264,3133647091691585280,72124075333003155840,1738384773846440146560]
assert A[:len(printed)]==printed
print('PASS: all 22 printed A308338 terms')
rows=[[1],[0,1],[0,1,1],[0,5,3,1],[0,14,23,6,1],[0,74,120,65,10,1],[0,474,904,525,145,15,1],[0,3114,7322,5299,1645,280,21,1],[0,24240,65764,55244,21329,4200,490,28,1],[0,219456,659880,630944,279720,67809,9324,798,36,1],[0,2231280,7237296,7782720,3925340,1091265,182973,18690,1230,45,1]]
T=[[1]]
for n in range(1,11):
 row=[0]*(n+1)
 for j in range(1,n+1):
  w=comb(n-1,j-1)*B[j]
  for k,t in enumerate(T[n-j]):row[k+1]+=w*t
 T.append(row)
 assert row==rows[n] and sum(row)==A[n] and sum(k*t for k,t in enumerate(row))==D[n]
print('PASS: all A392471 rows 0..10 and exact marked first moments')
for n in range(1,9):
 c=0
 for p in permutations(range(n)):
  seen=set();lens=[]
  for i in range(n):
   if i in seen:continue
   j=i;l=0
   while j not in seen:seen.add(j);l+=1;j=p[j]
   lens.append(l)
  c+=len(lens)==len(set(lens))
 assert c==B[n]
print('PASS: literal permutation enumeration of component counts through n=8')
# Independent divisor recurrence for product coefficients.
p=[F(1)]
for n in range(1,65):
 nu=lambda m:sum((F(-1,d)**(m//d-1) for d in range(1,m+1) if m%d==0),F(0))
 p.append(sum((p[n-j]*nu(j) for j in range(1,n+1)),F(0))/n)
 assert p[n]==F(B[n],factorial(n))
print('PASS: 64 independent exact divisor/product coefficient identities')
# Exact model-coefficient formula used in the asymptotic proof.
for L in range(1,6):
 for alpha in [F(1,3),F(1),F(7,4)]:
  e=[F(1)]
  for n in range(1,41):
   e.append(sum((j*alpha*e[n-j] for j in range(L,n+1)),F(0))/n)
   formula=sum((alpha**k/F(factorial(k))*comb(n-(L-1)*k-1,k-1) for k in range(1,n//L+1)),F(0))
   assert e[n]==formula
print('PASS: 600 exact truncated-model coefficient formulas')
# Decimal displays are diagnostics only, not asymptotic certificates.
from decimal import Decimal,localcontext
with localcontext() as ctx:
 ctx.prec=32
 for n in [10,30,100,300]:
  ratio=Decimal(D[n])/Decimal(A[n])/Decimal(n).sqrt()
  print('diagnostic n=%d mean/sqrt(n)=%s'%(n,format(ratio,'.12f')))
print('ALL EXACT CHECKS PASS; asymptotic theorem is proved analytically')
