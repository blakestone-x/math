#!/usr/bin/env python3
from fractions import Fraction
from math import comb, factorial, prod

def v2(x):
    assert x > 0
    return (x & -x).bit_length()-1

N=16384
a=[0]*(N+1)
sigma=[0]*(N+1)
kernels=0
for d in range(1,N+1,2):
    p,q=0,1
    for j in range(1,N//d+1):
        c,r=divmod(2*d*q+(j-2)*p,j)
        assert not r
        p,q=q,c
        if j%2:
            a[d*j]+=2*c
            sigma[d*j]+=d
            if max(d,j)<=49:
                kernel=sum(Fraction(2**(4*h)*comb((d+2*h-1)//2,2*h)
                                    *comb((j+2*h-1)//2,2*h),2*h+1)
                           for h in range((min(d,j)+1)//2))
                assert kernel==Fraction(c,2*d)
                kernels+=1
for n in range(1,N+1,2):
    assert v2(a[n])==2+v2(sigma[n]),n

jets=0
p=[1]
for h in range(1,33):
    q=[0]*(h+1)
    for i,x in enumerate(p):
        q[i]-=(2*h-1)**2*x
        q[i+1]+=x
    p=q
    mod=1<<v2(factorial(2*h))
    for d in (1,3,5,11,17):
        for n in range(v2(factorial(2*h))+3):
            z=sum(b*d**(2*i)*(2*i)**n for i,b in enumerate(p))
            assert z%mod==0
            assert z//mod%2==(n==h)
            jets+=1

def high(terms):
    ds=[1]
    for p,e in terms:
        ds=[d*p**i for i in range(e+1) for d in ds]
    n=max(ds)
    s=v2(sum(ds))
    B=1<<(s+1)
    a4=0
    for d in ds:
        j=n//d
        C=D=1
        for r in range(1,s+2):
            C=C*(d-r+1)//r
            if r>1:
                D=D*(j-r+1)//(r-1)
            a4=(a4+(1<<(r-1))*C*D)%B
    assert a4==B//2
    return s
groups=[[3,7,11,19,23,31,43,47,59,71,79,127],
        [31,127,191,223,383,8191,131071,524287,2147483647],
        [3,5,7,17,31,127,8191,131071,524287,2147483647],
        [11,19,71,131,151,191,211,251,271,311]]
highs=[]
for ps in groups:
    highs.append(high([(p,1) for p in ps]))
    highs.append(high([(p,3 if i<3 else 1) for i,p in enumerate(ps[:8])]))
print(f"Odd kernel identity: {kernels} exact recurrence coefficients.")
print(f"Central-factorial jet lemma: {jets} exact jets.")
print("Exact valuation: all 8192 odd indices through 16384.")
print("Large odd indices: divisor-sum valuations", highs)
