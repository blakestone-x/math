#!/usr/bin/env python3
"""Exact diagnostics for sharp strip stability; no floating point or external packages."""
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O.")

def guards():
    eps, lam = Q(1, 10000), Q(1, 20)
    assert 24*eps < lam**2
    assert 1-lam**2/4 > Q(3,4)**2
    assert lam/(4*(1+Q(3,4))) < Q(1,100)
    assert 3*eps < (Q(1,50)-2*eps)**2
    assert 3/(4*lam)-4 >= 10*eps
    assert 10-12*lam-9 >= Q(2,5)
    # 4(T-r) covers p/2 on interior groups, since 1/(1-1/sqrt(2)) < 4.
    assert 2*Q(3,4)**2 > 1
    # Elementary rational enclosures: 3.14 < pi < 22/7 by Machin.
    def atan_bounds(x):
        return tuple(sum((-1)**k*Q(1,(2*k+1)*x**(2*k+1))
                         for k in range(j)) for j in (12,13))
    lo5,hi5=atan_bounds(5)
    lo239,hi239=atan_bounds(239)
    pi=(16*lo5-4*hi239,16*hi5-4*lo239)
    assert Q(314,100) < pi[0] < pi[1] < Q(22,7)
    rt=(Q(17320508,10**7),Q(17320509,10**7))
    assert rt[0]**2<3<rt[1]**2
    k2=(4*pi[0]/3-rt[1],4*pi[1]/3-rt[0])
    assert 1 < k2[0] < k2[1] < pi[0]
    assert 1/k2[0] < Q(408,1000)
    assert 50**2*eps**3 == Q(5,100000)**2
    assert 6*Q(40805,100000)**2 < 1
    assert Q(1005927,10**6)<k2[0]**2/6<k2[1]**2/6<Q(1005929,10**6)
    print("Guards and crossover: 1.005927 < kappa^4/6 < 1.005929")

def bernstein(poly,n):
    c=[sum(Q(v)*Q(comb(j,k),comb(n,k)) for k,v in enumerate(poly) if k<=j)
       for j in range(n+1)]
    assert min(c)>=0
    return c

def interpolate():
    # In (17) divide by D. The middle comparison is worst at U/D=1/2,
    # affine in g/D in [0,1]. Check it on [0,1] by Bernstein coefficients.
    for ratio in (0,1):
        poly=[Q(3,10)-Q(ratio,5), -Q(4,5)+ratio, 1, 0, -Q(1,2)]
        bernstein(poly,4)
    bernstein([Q(1,15), -Q(2,5), 1], 6)
    print("Three scalar inequalities on the whole interval: Bernstein PASS")

def tents():
    words=levels=tight=0
    for n in range(1,14):
        for mask in range(1<<n):
            words+=1
            p=mask.bit_count()
            r=n-p
            if p*r==0: continue
            # S at grid nodes equals 2*z/n^2; the tent height in z units is p*r.
            z=[n*(mask & ((1<<j)-1)).bit_count()-j*p for j in range(n+1)]
            assert z[0]==z[-1]==0 and max(map(abs,z))<=p*r
            pieces=[(min(x,y),max(x,y)) for x,y in zip(z,z[1:])]
            # Both survival functions are affine between the node heights.
            for t in set(map(abs,z))|{p*r}:
                mass=0
                for x,y in pieces:
                    assert (p*r)%(y-x)==0
                    length=max(0,y-t)-max(0,x-t)+max(0,-x-t)-max(0,-y-t)
                    mass+=length*((p*r)//(y-x))
                assert mass<=n*(p*r-t)
                levels+=1
            moment=sum(x*x+x*y+y*y for x,y in pieces)
            assert moment<=n*(p*r)**2
            if moment==n*(p*r)**2:
                assert mask in ((1<<p)-1, ((1<<p)-1)<<r)
                tight+=1
    print("Tent diagnostics:",words,"sign words;",levels,"level checks;",tight,"nonconstant second-moment equalities")

def circular():
    # With t=lambda^2/4, coefficients of (1-t)^(-1/2) are c_k.
    # Compare the arclength-minus-field integral, arc area, and derivative integral.
    c=lambda k: Q(comb(2*k,k),4**k)
    for k in range(1,51):
        e=c(k)/(2*k+1)
        one_minus_G=c(k)/((2*k-1)*(2*k+1))
        twice_area=c(k)/(2*k-1)-one_minus_G
        derivative=c(k-1)/(2*k+1)
        assert e+one_minus_G==twice_area==derivative
    print("Circular profile identities: coefficients through order 50 PASS")

def assignments():
    count=0
    for n in range(2,7):
        for A in (tuple(63 for _ in range(n)), (63,67,65,101,64,99)[:n]):
            waveform=(3,2,1,-1,-2,-3)
            m=len(waveform)
            for signs in product((-1,1),repeat=n-1):
                H=[0]+[sum(A[:i+1]) for i in range(n)]
                cuts=[[h+s*u for h,s in zip(H,(0,*signs,0))] for u in waveform]
                expected=(n-1)*sum(map(abs,waveform))
                best=m*sum(A)
                for order in permutations(range(n)):
                    pos=0
                    overlap=0
                    for j in order:
                        end=pos+A[j]
                        overlap+=sum(max(0,min(end,f[j+1])-max(pos,f[j])) for f in cuts)
                        pos=end
                    best=min(best,m*sum(A)-overlap)
                    count+=1
                assert best==expected
    print("Equal and unequal slot matchings:",count,"signed-profile/permutation tests PASS")

if __name__=="__main__":
    guards()
    interpolate()
    tents()
    circular()
    assignments()
