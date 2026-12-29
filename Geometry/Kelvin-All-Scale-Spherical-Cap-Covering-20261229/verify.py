"""Exact rational supplementary checks for the spherical tail bound and tilt identity."""
from fractions import Fraction as F
from math import comb

mills=0
for n in range(3,42,2):
    m=(n-3)//2
    for z in [F(i,20) for i in range(1,20)]+[F(1,10**j) for j in (2,4,8)]+[1-F(1,10**j) for j in (2,4,8)]:
        # Integral of (1-x²)^m from z to one, before density normalization.
        I=sum((-1)**j*comb(m,j)*(1-z**(2*j+1))/F(2*j+1) for j in range(m+1))
        upper=(1-z*z)**(m+1)/((n-1)*z)
        lower=upper/(1+(1-z*z)/((n-1)*z*z))
        assert lower<=I<=upper,(n,z)
        mills+=1
print('Exact spherical Mills inequalities:',mills)

identities=0
for n in (10,100,1000,1000000):
    for c in (F(1,100),F(1,3),F(99,100),F(999999,1000000)):
        for a in (F(1,2),F(1),F(3)):
            e2=a*a*(1-c*c)/(n*n*c*c)
            q0=F(n-1,2)
            b2=c*c*(1+e2*q0)
            for Q in (F(0),F(n,2),F(n),F(2*n),F(100*n)):
                z2=b2/(1+e2*Q)
                assert (c*c-z2)/(1-c*c)==a*a*(Q-q0)/(n*n*(1+e2*Q))
                identities+=1
print('Exact perturbation intensity identities:',identities)
