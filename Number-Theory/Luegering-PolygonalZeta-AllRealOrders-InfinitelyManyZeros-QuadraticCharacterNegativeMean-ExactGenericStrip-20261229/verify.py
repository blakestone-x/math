"""Exact certificate, Python standard library only."""
from math import isqrt
N=2000
S=10**9
# Negative primes specify the completely multiplicative real twist.
NEG=set(map(int,open('negative-primes.txt').read().split(',')))
assert all(p>1 and all(p%d for d in range(2,isqrt(p)+1)) for p in NEG)
def chi(n):
 out=1
 for p in NEG:
  while n%p==0:n//=p;out=-out
 return out
def floorcube(n):
 a,b=0,1
 while b**3<=n:b*=2
 while b-a>1:
  m=(a+b)//2
  if m**3<=n:a=m
  else:b=m
 return a
lo=hi=0
for n in range(1,N+1):
 t=n*(n+1)//2
 # exact floor(S/t^(2/3)), by integer cube root and division.
 f=floorcube(S**3//(t*t))
 assert f**3*t*t<=S**3<(f+1)**3*t*t
 if chi(t)==1:lo+=f;hi+=f+1
 else:lo-=f+1;hi-=f
assert hi*1000 < -388*S
# tail < .379 by cubing: (3*2^(2/3)/N^(1/3))^3=108/N
assert 108*1000**3 < 379**3*N
assert hi*1000+379*S<0
assert chi(36)==1
print('N',N,'negative primes',len(NEG),'sum interval',lo,hi,'denominator',S,'tail<379/1000','PASS')
