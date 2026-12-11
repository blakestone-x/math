from fractions import Fraction as Q
from math import factorial
N=24
zero=lambda:[Q(0)]*(N+1)
def mul(a,b):
 c=zero()
 for i in range(N+1):
  for j in range(N+1-i):c[i+j]+=a[i]*b[j]
 return c
def comp(a,b):
 c=zero()
 for v in reversed(a):
  c=mul(c,b);c[0]+=v
 return c
def exp(a):
 b=zero();b[0]=1
 for n in range(1,N+1):b[n]=sum(k*a[k]*b[n-k] for k in range(1,n+1))/n
 return b
x=zero();x[1]=1;f=x[:]
for _ in range(N):
 g=x[:]
 for _ in range(4):g=comp(f,g)
 f=[Q(0)]+exp(g)[:-1]
a=[f[n]*factorial(n) for n in range(1,N+1)]
assert all(v.denominator==1 for v in a)
assert [int(v) for v in a[:10]]==[1,2,27,820,41005,2933046,277407235,33008920904,4775699432745,819537205428010]
assert all(int(v)%3==pow(n,n-1,3) for n,v in enumerate(a,1))
print('PASS exact rational fixed-point iteration: 24 integral coefficients, first10 source terms, corrected six-cycle')
print('residues:',[int(v)%3 for v in a])

for n,v in enumerate(a,1):
 m,r=divmod(n,5)
 expected=([0,1,2,2,0][r] if m==0 else [0,1,0,1+pow(2,m,5)-pow(4,m,5),2+2*pow(2,m,5)+pow(4,m,5)][r])%5
 assert int(v)%5==expected
print("PASS all 24 exact coefficients also match the all-index modulo5 formula")
