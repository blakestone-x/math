"""Finite rational checks for the interlaced-start corollary."""
from fractions import Fraction as F
from math import gcd
def phi(d):
    return sum(gcd(i,d)==1 for i in range(d))
assert 2-4*F(2,5)>0
checks=0
for Q in (2,3,6,10):
    C=sum(F(phi(d),d) for d in range(1,Q+1) if Q%d==0)
    R=1+1/(5*Q*C)
    kappa=3/(2000*C)
    for N in (100,250):
        a=F(1,10**N)
        for m in (10,20,40,80):
            K=N*m*m
            b=F(4,m)
            q=1+4*b
            D=32*Q**3*K*N
            W=1/(2000*Q**2*K*N*a)
            J=1
            while 2*D**J<=W:
                J+=1
            assert 2*D**(J-1)<=W<2*D**J
            sm=200*K*a*D**(J-1)
            G=2*Q**2*N*sm
            assert G==D**(J-1)/(5*W)<=F(1,10)
            t=F(1)
            targets=[]
            while t<=2:
                L=F(0)
                for j in range(J):
                    s=100*K*a*t*D**j
                    assert 100*K*a<=s<=sm<=F(1,20*Q**2*N)
                    assert D*s/(16*Q*K)==2*Q**2*N*s
                    source=F(3,4)*K*a/(5*C*s)
                    assert source==kappa/(t*D**j)
                    L=R*L+source
                    # Additive comparison multiplied by sqrt(K).
                    assert F(3,4)*K**2*a/(2*Q*s**2)>=3/(320000*Q*a*D**(2*(J-1)))
                    targets.append(1/(t*D**j))
                assert L>=kappa*R**(J-1)/2
                t*=q
            targets.sort()
            assert all((1+b)*x<(1-b)*y for x,y in zip(targets,targets[1:]))
            checks+=len(targets)
for J in range(1,1001):
    k=F(1,3*J)
    assert 1-k*J==F(2,3)
    assert 1-k/2-2*k*(J-1)==F(1,3)+F(1,2*J)
    assert 1-k*(J-1)>0
print("PASS:",checks,"interlaced target checks; 1000 exponent identities.")
