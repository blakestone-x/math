#!/usr/bin/env python3
"""Exact finite diagnostic for the face-truncation phase, not a proof."""
from math import comb, factorial
from fractions import Fraction

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def beta_poly(u,v):
    # phi_{u,v}(eps)=1-C int_0^eps (1-z)^(u-1) z^v dz.
    if u==0:
        return [1]
    c=[0]*(u+v+1)
    c[0]=1
    C=factorial(u+v)//(factorial(u-1)*factorial(v))
    for j in range(u):
        term=Fraction((-1)**(j+1)*C*comb(u-1,j),v+j+1)
        assert term.denominator==1
        c[v+j+1]=term.numerator
    return c

def partitions(n,cap=None,partial=()):
    if n==0:
        yield partial
        return
    if cap is None:
        cap=n
    for i in range(min(n,cap),0,-1):
        yield from partitions(n-i,i,partial+(i,))

def assignments(d,m,R,j=0,q=()):
    if j==len(d):
        if m==0:
            yield q
        return
    for x in range(max(0,d[j]-R),min(d[j],m)+1):
        yield from assignments(d,m-x,R,j+1,q+(x,))

def prod(values):
    p=1
    for v in values:
        p*=v
    return p

def check(nmax=10):
    profiles=phases=assign_count=marginal_checks=max_degree=0
    for n in range(2,nmax+1):
        for d in partitions(n):
            if len(d)<2:
                continue
            profiles+=1
            r=n-d[0]
            C=factorial(n)//prod(factorial(x) for x in d)
            p=len(d)-1
            for m in range(1,n):
                R=n-m
                h=max(1,r-m+1)
                denominator=[C]
                for _ in range(p):
                    denominator=mul(denominator,beta_poly(m,R))
                max_degree=max(max_degree,len(denominator)-1)
                numerator=[0]*len(denominator)
                total_weight=0
                for q in assignments(d,m,R):
                    weight=factorial(m)*factorial(R)//prod(
                        factorial(x)*factorial(y-x) for x,y in zip(q,d))
                    total_weight+=weight
                    poly=[1]
                    for x,y in zip(q,d):
                        poly=mul(poly,beta_poly(m-x,R-y+x))
                    for i,x in enumerate(poly):
                        numerator[i]+=weight*x
                    assign_count+=1
                assert total_weight==C
                diff=[a-b for a,b in zip(denominator,numerator)]
                lead=next(i for i,v in enumerate(diff) if v)
                assert lead==h,(n,d,m,h,lead)
                coefficient=Fraction(diff[lead],C)
                assert coefficient>0
                marginal=sum((
                    Fraction(choose(n-x,h)*choose(m,n-x-h+1)*choose(R,h-1),
                             choose(n,n-x))
                    for x in d if n-x>=h),Fraction(0))
                assert coefficient==marginal,(n,d,m,coefficient,marginal)
                if m<=r:
                    s=d.count(d[0])
                    simplified=Fraction(s*choose(r,m-1)*choose(n-m,r-m),
                                        choose(n,r))
                else:
                    simplified=sum((Fraction(a*choose(m,a),choose(n,a))
                        for a in (n-x for x in d) if a<=m),Fraction(0))
                assert simplified==marginal,(n,d,m,simplified,marginal)
                phases+=1
                marginal_checks+=1
    return dict(profiles=profiles,phases=phases,assignments=assign_count,
                marginal_checks=marginal_checks,max_degree=max_degree)

if __name__=='__main__':
    print(check())

