#!/usr/bin/env python3
from math import comb, factorial, gcd, lcm
def exact_definition(n,which):
 f=factorial(n)
 if which=="lists":
  return 1 if n==0 else sum((f//factorial(j))*comb(n-1,j-1) for j in range(1,n+1))
 if which=="derangements":
  return sum((-1)**j*(f//factorial(j)) for j in range(n+1))
 if which=="involutions":
  return sum(f//(2**j*factorial(j)*factorial(n-2*j)) for j in range(n//2+1))
 raise AssertionError(which)
def values(N,k,which):
 a=[1%k,(0 if which=="derangements" else 1)%k]
 for n in range(1,N):
  if which=="lists": x=(2*n+1)*a[-1]-n*(n-1)*a[-2]
  if which=="derangements": x=(n+1)*a[-1]+(-1)**(n+1)
  if which=="involutions": x=a[-1]+n*a[-2]
  if which=="Catalan": x=(n*n+7*n+1)*a[-1]-2*n*n*(2*n+1)*a[-2]
  a.append(x%k)
 return a
def shape(k,which):
 if which=="lists": return 0,k//2 if k%4==2 else k
 if which=="derangements": return 0,1 if k==1 else lcm(k,2)
 if which=="involutions":
  e=(k&-k).bit_length()-1
  return max(0,4*e-2),k>>e
 if which=="Catalan": return 0,1 if k<=2 else lcm(k,2)
def divides(d,t): return t%d==0
for which in ("lists","derangements","involutions"):
 E=[exact_definition(n,which) for n in range(41)]
 assert values(40,10**80,which)==E
 if which=="involutions":
  for n,x in enumerate(E): assert (x&-x).bit_length()-1 == n//4+[0,0,1,2][n%4]
 for k in range(1,257):
  N,T=shape(k,which);a=values(N+3*T,k,which)
  assert a[N:N+2*T]==a[N+T:N+3*T]
  if N: assert a[N-1]!=a[N-1+T]
  for d in range(1,T):
   if divides(d,T): assert any(a[N+i]!=a[N+(i+d)%T] for i in range(T))
for k in range(1,257):
 _,T=shape(k,"Catalan")
 a=values(2*T,k,"Catalan"); M=k//2 if k%4==2 else k
 for s in range(T):
  c=a[s]
  yes=all(a[n+s]==c*a[n]%k for n in range(T))
  assert yes == divides(M,s)
  if yes: assert c==(-1)**s%k
print("Three independent exact definitions through n=40; period and preperiod through modulus 256; all scalar shifts of A213507 through modulus 256.")
