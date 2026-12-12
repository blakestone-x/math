"""Exact finite checks of the predetermined-target cascade."""
from fractions import Fraction as F
from math import gcd
from itertools import product

def phi(d):
    return sum(gcd(i,d)==1 for i in range(d))

def ladder(Q,N,zero):
    K=N**2
    a=F(1,10**N)
    C=sum(F(phi(d),d) for d in range(1,Q+1) if Q%d==0)
    B0=sum(F(phi(d),d**3) for d in range(1,Q+1) if Q%d==0)
    D=(16*Q**2 if zero else 32*Q**3)*K*N
    W=1/(2000*Q**2*K*N*a)
    s0=100*K*a
    fac=8*K if zero else 16*Q*K
    R=F(6,5) if zero else 1+1/(5*Q*C)
    kappa=B0/(500*C) if zero else 3/(2000*C)
    j=0
    while D**j<=W:
        s=s0*D**j
        h,g=2*a+s/fac,2*Q**2*s*N
        assert s0<=s<=F(1,20*Q**2*N)
        assert 0<h<g<=F(1,10)
        assert 2*a+D*s/fac==2*a+g
        assert g==F(D**j,10)/W
        assert F(7,5)<D*F(3,5)
        for ell in (0,F(13,17)):
            source=(B0*K*a/s+C*ell)/(5*C) if zero else (
                F(3,4)*K*a/s+F(ell,Q))/(5*C)
            assert ell+source==R*ell+kappa/D**j
        j+=1
    assert s0*D**j > F(1,20*Q**2*N)
    return D,R,kappa,j

patterns=endpoints=0
for Q,N,zero in product([2,3,4,6],[100,200],[False,True]):
    D,R,kappa,limit=ladder(Q,N,zero)
    endpoints+=limit
    J=min(10,limit)
    seed=F(13,17)
    for fail in product((False,True),repeat=J):
        L=seed
        for j,v in enumerate(fail):
            if v:
                L=R*L+kappa/D**j
        js=[j for j,v in enumerate(fail) if v]
        f=len(js)
        S=J-f
        exact=R**f*seed+kappa*sum(R**(f-i-1)/D**j
                                  for i,j in enumerate(js))
        assert L==exact
        if f:
            assert js[0]<=S and L>=kappa*R**(J-S-1)/D**S
        if not S:
            assert L==R**J*seed+kappa*R**(J-1)*(1-(D*R)**(-J))/(1-1/(D*R))
        patterns+=1
print("PASS:",endpoints,"target endpoints and exact sources;",patterns,
      "failure patterns for common and zero-class ladders.")
