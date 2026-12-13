"""Exact fixed-sample threshold enclosures by affine Bellman iteration.
Python 3.10+, standard library. No floating-point calculations.
"""
from fractions import Fraction as F
from bisect import bisect_left
from itertools import accumulate
from math import isqrt

if not __debug__: raise SystemExit('enable assertions')
S=1<<48

def direct(a,i):
    """Literal positive trapezoids and triangles, for testing the fast step."""
    t=a[i]-S
    I=F(0)
    for j in range(i):
        x,y=a[j]-t,a[j+1]-t
        if x>=0:I+=x+y
        elif y>0:I+=F(y*y,y-x)
    return a[i]+I//(2*(len(a)-1))

def step(a,compare):
    M=len(a)-1
    pre=list(accumulate(a,initial=0))
    b=[0]*(M+1)
    l=0
    for i in range(1,M+1):
        t=a[i]-S
        while l<i and a[l]<=t:l+=1
        # positive nodes l,...,i; fully positive trapezoids and a
        # possible partial triangle to the left of l
        gain=2*(pre[i+1]-pre[l])-(a[l]+a[i])-2*t*(i-l)
        if l:gain+=(a[l]-t)**2//(a[l]-a[l-1])
        b[i]=a[i]+gain//(2*M)
        assert b[i]>b[i-1]
        if compare:assert b[i]==direct(a,i)
    return b

def width(a,c):
    """Largest t with the affine profile drop f(1)-f(1-t) <= c."""
    M=len(a)-1
    cut=a[-1]-S*c
    if cut<=0:return F(1)
    l=bisect_left(a,cut)
    assert a[l-1]<cut<=a[l]
    return (M-l+(a[l]-cut)/(a[l]-a[l-1]))/M

def band(q):
    # outward enclosures of the square roots to nine decimal places
    x,y=q
    t=10**18
    return isqrt((x*t)//1),1+isqrt((y*t)//1)

def run(N,M):
    a=[0]*(M+1)
    prev=None
    for n in range(1,N+1):
        a=step(a,False)
        E=F(n,S)+F(n*(n+1)*(n-1),48*M*M)
        lo,hi=width(a,1-E),width(a,1+E)
        assert 0<lo<=hi<=1
        if n==1:assert hi==1
        if n==2:assert (1+lo)**2<=3<=(1+hi)**2
        q=lo*lo*n/2,hi*hi*n/2
        p=lo*lo*(n+1)/2,hi*hi*(n+1)/2
        assert q[1]<1
        if n>1:
            assert p[1]<1
            assert q[0]>prev[0][1]
            if n==2:assert p[1]<prev[1][0]
            else:assert p[0]>prev[1][1]
        if n<=4 or n&(n-1)==0:print(n,band(q),band(p),flush=True)
        prev=q,p
    print("continuation-normalized increases:",N-1)
    print("horizon-normalized increases after initial drop:",N-2)
    print("mesh cells:",M,"binary scale bits:",48)

def coefficients():
    # a=1/sqrt(2n); F'=1/a-c/r+O(a log(z)/r²).
    c=F(1,6)
    # O(a²/r) terms of h² D and -2r int (s-r+h)Q, respectively.
    delta=2*c-c-c
    assert delta==0
    # O(a⁴/r) in h-h_next; O(a⁴) in p-p_next.
    dh=2*c+delta
    dp=2*dh-2
    # Normalized gap and first difference in a/r and a³/r units.
    gap=(1-2*c)/2
    inc=(2*c-1-dp)/2
    assert dh==F(1,3) and dp==F(-4,3) and inc==gap==F(1,3)
    print("radial drop, cost drop, normalized gap, increment:",dh,dp,gap,inc)

if __name__=='__main__':
    coefficients()
    a=[0]*65
    for _ in range(45):a=step(a,True)
    print("literal affine-integral checks:",64*45)
    print("n, continuation-normalized, horizon-normalized; scale 10^9")
    run(128,65536)
    print("PASS")

