#!/usr/bin/env python3
"""Exact extensions of Riis Appendix N numerical estimates to n=34,35."""
from fractions import Fraction as F
for n in [34,35]:
 R=max(F(2,n)**2*F(n-2,n)**(n-2),F(5,8)**n)
 assert R<F(6,1000) and n*R<F(22,1000)
 assert 1+72*n*R<5
 for x,limit in [(F(4,3)**3,32),(F(4,3)**2*F(8,3),64)]:
  assert 6*(2+R)*x/(1-2*R)**4<limit
 U=F(4,7)**n;V=72*n*U*U
 for g in range(1,n-1):
  assert 2*(7*((n+2)*U+2*n*V)+(U+V)*(7+7*g))<F(g,10)
  S=1<<57;L=max((3*S+6)//7,(3*g*S)//(6*g+1)-128)
  r=((S-L)*S+L-1)//L;t=S
  for k in range(g):
   t=t*r//S+1
   assert 5*t<7*S
 a=F(64,65)**n-F(1,8192)*F(64,63)**n
 b=(1+F(1,8192))*F(64,63)**n
 assert a-F(1,2**(n+1))>F(1,2)
 assert b+n*b*F(1,2**n)/(a-F(1,2**(n+1)))<F(5,2)
 assert F(4096,4095)**n<2 and F(4097,4096)**n<2
 assert 9*(1<<26)*6**n<1<<126 # includes pair sums/differences
 assert F(69,2)*6**n<1<<126
 assert n/F(49,100)<72
 assert (n/F(49,100))**2+n/F(49,100)**2<5400
 assert 4*F(102,100)**n<8
 assert n*8*72<100000
 assert 9*n*(2*5400+4*72**2)<10**7
 assert 8*5400*(1<<n)+10**7<10**8*(1<<n)
 assert 2*n*n<10000 and 9*n<500
 print('n',n,'all exact numerical extensions PASS')

