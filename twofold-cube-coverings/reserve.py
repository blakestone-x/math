from math import comb
from fractions import Fraction as F
cases=[
 (10,194,F(39,11),[7,8],F(2,77),[10],F(206,77)),
 (12,648,F(1785,437),[5,6],F(3,437),[10,11],F(28,57)),
 (14,2251,F(143,45),[1,2],F(2,135),[14],F(56,27)),
 (16,7879,F(195,83),[],0,[14,15],F(14,83)),
 (18,28222,F(85,27),[1,2],F(2,243),[18],F(56,27)),
 (20,101607,F(323,143),[],0,[18,19],F(18,143))]
for n,m,a,I,b,J,c in cases:
 N=2**n
 E=(n+1)*m-2*N
 def K(T,j):
  return sum((-1)**k*comb(j,k)*comb(n-j,i-k) for i in T for k in range(i+1))
 for j in range(1,n+1):
  l=n+1-2*j
  assert l*l>=a+b*K(I,j)*l*l+c*K(J,j)*l
 lower=(a*m*(N-m)+E**2-b*K(I,0)*E**2-c*K(J,0)*E*m)/N
 q,r=divmod((3*E-m)//2,n-2)
 upper=E+q*(n-1)*(n-2)+r*(r+1)
 assert lower>upper
 print(n,m+1,lower,upper)
