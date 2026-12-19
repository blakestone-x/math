"""Rational bounds from step densities and dual tangents.
Only trial selection uses the floating routines in endpoints.py.
Integer fixed-point units are B for values and T for trial densities.
"""
from fractions import Fraction as Q
from math import exp, log
from endpoints import logs,solve

if not __debug__: raise RuntimeError("Enable assertions")
B=10**33
T=10**13

def up(x,y):
    assert y>0
    return -(-x//y)

def exponential(p,q):
    # exp(-p/q) via reciprocal of a positive Taylor series.
    n=0
    while p>q:
        q*=2
        n+=1
    a=b=l=h=B
    for j in range(1,34):
        l=l*p//(q*j)
        h=up(h*p,q*j)
        a+=l
        b+=h
    b+=2*up(h*p,q*34)
    a,b=B*B//b,up(B*B,a)
    for _ in range(n):
        a,b=a*a//B,up(b*b,B)
    return a,b

def bounds(k):
    # rho=k/T, u=T/(2k). Enclose S=4 sum w^j/(j(1-w^(2j))),
    # D=-dS/du=4 sum w^j(1+w^(2j))/(1-w^(2j))^2 over odd j.
    assert k>0
    x,y=exponential(T,2*k)
    x2,y2=x*x//B,up(y*y,B)
    assert y2*4<=3*B
    a,b=x,y
    s0=s1=d0=d1=0
    j=1
    while b>10:
        lo,hi=a*a//B,up(b*b,B)
        s0+=4*a*B//(j*(B-lo))
        s1+=up(4*b*B,j*(B-hi))
        d0+=4*a*B*(B+lo)//(B-lo)**2
        d1+=up(4*b*B*(B+hi),(B-hi)**2)
        j+=2
        a,b=a*x2//B,up(b*y2,B)
    # First omitted odd power <=10/B, multiplier <=8.
    s1+=32*b
    d1+=32*b
    assert s0>0
    g0=k*B**2//(T*s1)
    g1=up(k*B**2,T*s0)
    a,b=T*d0-2*k*s1,T*d1-2*k*s0
    assert a>0
    return g0,g1,a*B**2//(2*k*s1*s1),up(b*B**2,2*k*s0*s0)

def trial(t,price):
    lo,hi=.001,2.
    z=log(price/B/t)
    for _ in range(46):
        mid=(hi+lo)/2
        if logs(mid)[1]<z: hi=mid
        else: lo=mid
    return int(T*hi)+4

def certify(lam,n):
    price=int(exp(solve(lam)[1][3])*B)
    assert price>0
    N=n*n
    prev=0
    lower=0
    steps=[]
    for j in range(1,n+1):
        i=j*j
        k=trial(i/N,price)
        g,_,jl,jh=bounds(k)
        # Tangent at k/T has nonnegative slope after adding price.
        assert price*N>=i*jh
        val=i*(g*T+k*jl)
        delta=2*j-1
        lower+=delta*(prev+val)
        prev=val
        steps.append((delta,2*i-delta,trial((i-delta/2)/N,price)))
    # Trapezoids are below the concave pointwise dual minimum.
    lo=Q(3*lower,N*N*B*T)-Q(price*lam,B)
    original=sum(w*k for w,_,k in steps)
    used=cost=0
    for w,s,k in steps:
        a=k*lam*N*T//(6*original)
        used+=w*a
        cost+=w*s*bounds(a)[1]
    assert 6*used<=lam*N*T
    hi=Q(3*cost,N*N*B)
    assert 0<lo<hi
    return lo,hi

if __name__=='__main__':
    for lam in (1,2,6):
        n=2048
        lo,hi=certify(lam,n)
        a,b=int(lo*10**9),int(hi*10**9)+1
        assert Q(a,10**9)<=lo<hi<Q(b,10**9)
        print(f"{n} cells: {a} <= 10^9 C({lam}) < {b}",flush=True)
        assert b-a<1000
