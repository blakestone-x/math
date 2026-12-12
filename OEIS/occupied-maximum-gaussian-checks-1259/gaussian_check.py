#!/usr/bin/env python3
"""Finite algebra checks and numerical diagnostics; not a substitute for the proof."""
from math import log,exp,expm1,sqrt,pi,factorial,fsum
from fractions import Fraction as F
kap=log(2)
def q(z): return z/(-expm1(-z))-1
def c2(z):
    b=-expm1(-z)
    return z/b-z*z*exp(-z)/(b*b)
def mu(m,a):return m*(m+1)/2+fsum(j*q((a*m)**(j/m)/j) for j in range(1,m+1))
print('Variance constant:',(2*kap-1)/(2*kap))
# Exact independent coefficient recurrence and next-factor convolution.
N=50; G={0:[F(1)]+[F(0)]*N}
for m in range(1,9):
    old=G[m-1]; out=[F(0)]*(N+1)
    for s,c in enumerate(old):
        if not c:continue
        for e in range((N-s)//m+1):out[s+m*e]+=c/F(m**e*factorial(e+1))
    G[m]=out
checks=0
for m in range(1,8):
    for R in range(m+1,N+1):
        left=G[m+1][R-m-1]/((m+1)*G[m][R])
        right=sum((G[m][R-(m+1)*(e+1)]/F((m+1)**e*factorial(e+1)) for e in range((R-m-1)//(m+1)+1)),F(0))/((m+1)*G[m][R])
        assert left==right
        checks+=1
print('Exact neighboring coefficient identities:',checks)
print('Mean increments: m, (mu[m+1]-mu[m])/m, scaled variance')
for m in [100,1000,10000]:
    lam=[(kap*m)**(j/m)/j for j in range(1,m+1)]
    variance=fsum(j*j*c2(z) for j,z in enumerate(lam,1))
    print(m,(mu(m+1,kap)-mu(m,kap))/m,variance*log(m)/m**3)
# Exact saddle mean solved numerically, then direct product probability coefficients.
print('Lattice diagnostics: m,R,a,p(R)*sqrt(2piVar), ratios at shifts -m,+m')
for m in [10,20,40,80]:
    R=round(mu(m,kap)-m*(m+1)/2)
    lo,hi=.1,2.
    for _ in range(60):
        mid=(lo+hi)/2
        if mu(m,mid)-m*(m+1)/2<R:lo=mid
        else:hi=mid
    a=(lo+hi)/2; maxr=R+m
    dp=[1.]+[0.]*maxr
    variance=0.
    for j in range(1,m+1):
        z=(a*m)**(j/m)/j; variance+=j*j*c2(z)
        probs=[z/expm1(z)]
        for e in range(1,maxr//j+1):probs.append(probs[-1]*z/(e+1))
        nd=[0.]*(maxr+1)
        for s,c in enumerate(dp):
            if not c:continue
            for e,p in enumerate(probs[:(maxr-s)//j+1]):nd[s+e*j]+=c*p
        dp=nd
    assert dp[R]>0
    print(m,R,a,dp[R]*sqrt(2*pi*variance),dp[R-m]/dp[R] if R>=m else None,dp[R+m]/dp[R])
print('PASS exact identities; floating-point values are convergence diagnostics only.')
