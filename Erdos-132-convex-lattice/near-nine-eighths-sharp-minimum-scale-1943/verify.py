#!/usr/bin/env python3
"""Exact finite probes for separation and rigidity; Python 3.9+."""
from fractions import Fraction as F
from math import factorial, isqrt


def coefficients():
    # Taylor series in x=omega^2 modulo x^6. Rational arithmetic only.
    d=6
    def add(*a):return tuple(map(sum,zip(*a)))
    def scale(k,a):return tuple(k*t for t in a)
    def sub(a,b):return add(a,scale(-1,b))
    def mul(a,b):
        return tuple(sum(a[j]*b[i-j] for j in range(i+1))
                     for i in range(d))
    def inv(a):
        b=[1/a[0]]
        for i in range(1,d):
            b.append(-sum(a[j]*b[i-j] for j in range(1,i+1))/a[0])
        return tuple(b)
    def root(a):
        assert a[0]==1
        b=[F(1)]
        for i in range(1,d):
            b.append((a[i]-sum(b[j]*b[i-j] for j in range(1,i)))/2)
        return tuple(b)
    def cos(t):
        return tuple((-1)**i*F(t)**(2*i)/factorial(2*i) for i in range(d))
    one,c=cos(0),cos(1)
    R=scale(F(1,2),inv(cos(F(3,2))))
    D=scale(2,mul(R,cos(F(1,2))))
    assert mul(D,sub(scale(2,c),one))==one
    r=sub(root(sub(one,mul(mul(R,R),sub(one,mul(c,c))))),mul(R,c))
    m=sub(R,r)
    tau=add(R,r,scale(2,mul(R,c)))
    assert mul(m,tau)==sub(mul(D,D),one)
    assert R[:2]==(F(1,2),F(9,16)) and r[:2]==(F(1,2),F(-7,16))
    assert m[:3]==(0,1,F(25,24)) and tau[:2]==(2,F(3,4))
    assert add(m,one,scale(-1,D))[:3]==(0,0,F(1,8))
    return d-1


def arcs():
    # Direction indices modulo 2b give exact angles in units pi/b;
    # omega=p*pi/b. Count unordered chord types by minor angles.
    tests=pairs=endpairs=0
    for a in range(8,201,2):
        f=a//2
        for p,s in ((1,1),(3,4),(127,128),(1,2),(1,17),(1,10**40)):
            b=(a+1)*s
            angles=[2*j*p for j in range(f)]+[b+(2*j+1)*p for j in range(f)]
            assert len(angles)==len(set(angles))==a
            assert min(y-x for x,y in zip(angles,angles[1:]+[2*b]))==2*p
            mates=[0]*a
            units=0
            for i,x in enumerate(angles):
                for j in range(i):
                    y=angles[j]
                    alpha=min(x-y,2*b-(x-y))
                    assert 2*p<=alpha<=b-p
                    if alpha==b-p:
                        mates[i]+=1
                        mates[j]+=1
                    else:
                        assert alpha<=b-3*p
                        if alpha==b-3*p:
                            units+=1
                            if i//f==j//f:
                                assert p==s and i-j==f-1
                                endpairs+=1
                    pairs+=1
            assert sorted(mates)==[1,1]+[2]*(a-2)
            assert units+sum(mates)==3*a-5+2*(p==s)
            tests+=1
    return tests,pairs,endpairs


def radii():
    # Independent exact enclosures with omega=2*atan(1/k), including
    # angular scales far below 1/n. No floating point or trig calls.
    tests=0
    for n in (128,153,256,511,1024,10**6,10**12):
        a=2*(3*n//16)
        u=n-2*a
        for k in (n,3*n,n**2,n**5,10**60*n):
            assert 2*(a+1)<3*k # omega<2/k<pi/(a+1)
            S=10**24*k**12
            def sqrtbounds(t):
                h=isqrt(S*S*t.numerator//t.denominator)
                return F(h,S),F(h+1,S)
            c,s=F(k*k-1,k*k+1),F(2*k,k*k+1)
            D=1/(2*c-1)
            p=D*D-1
            lo,hi=sqrtbounds(D*D/(2+2*c))
            rl=sqrtbounds(1-hi*hi*s*s)[0]-hi*c
            rh=sqrtbounds(1-lo*lo*s*s)[1]-lo*c
            ml,mh=lo-rh,hi-rl
            assert F(49,100)<rl<rh<F(1,2)<lo<hi<F(51,100)
            assert 0<D-1<ml<mh<2*rl*s
            t=F(1,k)
            x0=(2*(t-t**3/3))**2
            x1=4*t*t
            assert x0<ml and mh<2*x0
            assert p/mh-2>F(3,4)*x0-10*x1*x1
            assert p/ml-2<F(3,4)*x1+10*x1*x1
            assert ml-D+1>x0*x0/8-10*x1**3
            assert mh-D+1<x1*x1/8+10*x1**3
            rad=2*isqrt(u)*mh
            assert rad+hi<1 and rl-rad>mh
            h=isqrt(u)
            patch=2*h*(h-1)+(h-1)**2
            assert 3*u-patch<=10*h
            assert 8*(a+patch)>=9*n-80*h
            assert 8*(3*a-5)>=9*n-88
            tests+=1
    return tests


if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    print("Taylor identities checked through degree in omega^2:",coefficients())
    print("arc fixtures / direction pairs / boundary-only extras:",arcs())
    print("separation, asymptotic and patch enclosures:",radii())
    print("Finite exact diagnostics: PASS")
