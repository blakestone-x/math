"""Exact rational normalized tangent identities at variable cap heights."""
from fractions import Fraction as F
checks=0
for n in (10,100,10000,10**10,10**30):
    for c in (F(1,100),F(1,3),F(99,100),1-F(1,10**20)):
        h=1-c*c
        for e2 in (F(1,10**3*n),F(1,10**6*n*n),F(1,10**12*n*n)):
            a2=e2*n*n*c*c/h
            kap=n*c/h
            x0=c+a2/(4*kap)
            assert x0/c==1+e2*n/4
            assert (1-x0*x0)/h==1-a2/(2*n)-a2*e2/16
            q0=F(n-1,2);b2=c*c*(1+e2*q0)
            assert b2==c*c+h*a2*q0/n**2
            for Q in (F(0),F(n,2),F(n),F(2*n),F(100*n)):
                z2=b2/(1+e2*Q)
                assert (c*c-z2)/h==a2*(Q-q0)/(n*n*(1+e2*Q))
                checks+=1
print('Exact variable-scale identity sets:',checks)
