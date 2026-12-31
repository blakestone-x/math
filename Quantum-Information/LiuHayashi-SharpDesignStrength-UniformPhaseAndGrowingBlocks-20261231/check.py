from math import comb
from fractions import Fraction as F
import random
rng=random.Random(12345)
N=0
for n in range(1,41):
    for j in range(n//2+1):
        d=n-2*j+1
        m=comb(n,j)-(comb(n,j-1) if j else 0)
        assert m==F(comb(n,j)*d,n-j+1)
        N+=1
print(N,'exact Schur multiplicity identities PASS')
N=0
for _ in range(160):
    n=rng.randint(2,25)
    j=rng.randrange((n+1)//2)
    s=F(j,n)
    delta=(s+F(1,2))/2
    b=F(rng.randint(6,9),10)
    x=(delta-s)/(1-2*s)
    assert s+(1-2*s)*x==delta
    assert (delta-x)/(1-2*x)==s
    L=rng.randrange(1,20)
    assert L*n*(delta-x)/(1-2*x)==L*j
    r0=1-b; r1=2*b-1; m=n-2*j
    r=r0+r1*x
    assert r==(1-b+(2*b-1)*delta-s)/(1-2*s)
    exact=(r**(m+1)-r0**(m+1))/(r1*(m+1))
    integrated=sum(F(comb(m,i),i+1)*r0**(m-i)*r1**i*x**(i+1) for i in range(m+1))
    assert exact==integrated>0
    N+=1
print(N,'exact cutoff, phase synchronization and cap-integral identities PASS')
