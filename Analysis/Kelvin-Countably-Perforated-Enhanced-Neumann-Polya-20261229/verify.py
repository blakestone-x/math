"""Exact algebra checks of the counting exponents. Not an eigenvalue simulation."""
from fractions import Fraction as F
checks=0
for n in range(2,501):
    alpha=F(n-1,2); beta=F(n,2);p=F(2,n-1)
    q=F(n+1,n*(n-1))
    assert alpha*p==1 and (n-1)*q==1+F(1,n)
    assert n*q==1+p and beta-alpha==F(1,2)
    assert beta-1+F(1,2)==alpha
    assert alpha*F(n+1,n-1)==beta+F(1,2)
    checks+=1
print('Exact exponent consistency checks:',checks)
