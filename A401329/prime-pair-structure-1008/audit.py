#!/usr/bin/env python3
# Independent sieve and Fraction audit; no import from check.py.
from math import isqrt
from fractions import Fraction
from bisect import bisect_right
N=700000
sieve=bytearray(b'\1')*(N+1);sieve[:2]=b'\0\0'
for p in range(2,isqrt(N)+1):
 if sieve[p]:
  for k in range(p*p,N+1,p):sieve[k]=0
ps=[p for p in range(3,N+1,2) if sieve[p]]
assert 27*13*703==246753 and 32*11*701==246752
assert 18*13*703==164502 and sieve[164503]
assert Fraction(27,8)*Fraction(25,46)**2==Fraction(16875,16928)<1
pairs=[]
for r in [11,13,17,19]:
 for s in ps:
  if s<r:continue
  if s>701:break
  if Fraction(27,8)*Fraction(r+2,2*r)*Fraction(s+2,2*s)>1:pairs.append((r,s))
assert len(pairs)==145
m=166864897080
assert m==408491**2-1
for x,expected in [(m-2,[408479,500287,612727]),(m,[408491,500287,612727])]:
 qs=[]
 for j in range(3):
  cap=isqrt((3**j*x)//(2**j)+1)
  qs.append(ps[bisect_right(ps,cap)-1])
 assert qs==expected
 A=Fraction(13,22)*Fraction(703,1402)
 for q in qs:A*=Fraction(3*q-2,2*q)
 assert (A>1)==(x==m)
 print('MINIMUM',x,'PRIME_CAPS',qs,'EXACT_UPPER_PRODUCT',A,'ABOVE_ONE',A>1)
print('PASS: critical pair arithmetic and global finite-pair count independently audited')
