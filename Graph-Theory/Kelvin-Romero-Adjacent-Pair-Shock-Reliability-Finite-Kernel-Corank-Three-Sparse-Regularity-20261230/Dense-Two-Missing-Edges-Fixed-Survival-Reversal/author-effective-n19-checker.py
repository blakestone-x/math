from fractions import Fraction as F
from math import comb
# Normalize R by p**C_n. Exact rational finite bounds for 19..31.
for n in range(19,32):
 L=n-2;W=(n-3)*(n-4);p=F(1,2)
 U=F(5*(n-4))+8/p+(n-4)*L*(n-1)*p**(L-2)
 for j in range(2,L):
  P=max(j*(L-j), (L*j+1)//2)
  U+=min(n**L,4*comb(L,j)*(n-1)**j)*p**(P-L)
  U+=min(n**L,(n-4)*comb(L,j)*(n-1)**j)*p**(P-j)
 A=W*p-comb(W,2)*p**(2*n-7)
 assert A>U
 print(n,"strict normalized margin >", (100*(A-U)).numerator//(100*(A-U)).denominator, "/100")
print("PASS",13,"exact finite inequalities")
