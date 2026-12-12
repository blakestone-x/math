"""Exact finite checks only. See README for unbounded arguments."""
from collections import Counter
from fractions import Fraction as F
from math import gcd

N = 100
assert 72*N**4 < 10**N and F(N+1,N)**4 < 10
assert (2000*N**3)**20 < 10**(19*N) and F(N+1,N)**60 < 10**19
assert F(1,2*F(202,100)**2) > F(1,10)
assert (1-F(1,2**12))**2 > F(7,8)
assert F(8,10**N) < 1
print("PASS: endpoint envelopes and thermal lower-bound constants.")

def sign(x,y):
    # sign of x+y*sqrt(2)
    if x == 0: return (y>0)-(y<0)
    if y == 0 or x*y > 0: return (x>0)-(x<0)
    return (1 if x>0 else -1) * (1 if x*x > 2*y*y else -1)

def check_moving(m,n,p,q,N):
    assert m*n==p*q
    # R^2=(u+v*sqrt(2))/N^2.
    u,v=4*N*N+2,4*N
    # x+y*sqrt(2) = N^4 (2 R^2) (Delta - D)
    x=m*m*N**4+n*n*(u*u+2*v*v)-(p*p+q*q)*N*N*u
    y=n*n*(2*u*v)-(p*p+q*q)*N*N*v
    sigma=sign(x,y)
    assert sigma
    # |Delta-D| >= 1 / (18 min(N^4,qN^2))
    den=18*min(N**4,q*N*N)
    assert sign(sigma*x*den-2*N*N*u, sigma*y*den-2*N*N*v)>=0
    if p:
        k=gcd(abs(n),q)
        r,s=abs(n)//k,q//k
        ell=abs(m)//s
        assert ell*r==abs(p) and s*ell==abs(m)
        f,g=r*r*u-s*s*N*N, r*r*v
        h,i=k*k*u-ell*ell*N*N, k*k*v
        assert (f*h+2*g*i,f*i+g*h)==(x,y)

def folded(T,Q):
    C=Counter()
    for m in range(-2*Q*T,2*Q*T+1):
        for n in range(-2*Q,2*Q+1):
            C[(m*n,F(m*m,T*T)+n*n*T*T)]+=1
    assert C[0,0]==1 and all(v%2==0 for k,v in C.items() if k!=(0,0))
    return C
Q=64
c1,c2=folded(1,Q),folded(2,Q)
assert c1[0,4]==4
peaks=tests=0
for N in (100,200,1000):
    for q in range(1,Q+1):
        for p in range(1-q,q):
            j=abs(p)
            b=gcd(j,q)
            L=(q*q-j*j)//b
            eta=F(b*(q-j),1000*q*L*L*N**3)
            assert q<=L<=q*q
            assert F(1,1000*q**5*N**3)<=eta<=F(1,1000*q*N**3)
            assert 2*F(1,10**N)<eta
            assert c1[p*q,p*p+q*q]==4
            if p==0 and q%2==0: assert c2[0,q*q]==4
            if p:
                vectors=((p*q//n,n) for n in range(1,2*q+1) if p*q%n==0)
            else:
                vectors=[(m,0) for m in range(5*q+1)]+[(0,n) for n in range(1,2*q+1)]
            for m,n in vectors:
                check_moving(m,n,p,q,N)
                tests+=1
            peaks+=1
print(f"PASS: {peaks} peak windows and {tests} quadratic-field separations; folded boundary counts.")
