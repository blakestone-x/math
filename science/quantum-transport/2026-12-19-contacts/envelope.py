"""A uniform entropy-price bound. Python 3.9+, standard library only."""

from fractions import Fraction as Q
from functools import lru_cache
from math import exp
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")

R = 10**10               # energies, logits
S = 10**6                # prices
U = 10**25               # exponential enclosures
CAP = Q('1.5209252')
TARGET = Q('0.431628')
TAIL = Q('0.00000002')


def ceil(n,d):
    return -(-n//d)


def table(k):
    # Enclose U*exp(j*k/R) for 0<=j<=999 and k/R<=1/10.
    assert 0 < 10*k <= R
    val = term = Q(1)
    for i in range(1,26):
        term *= Q(k,R*i)
        val += term
    lo = (U*val)//1
    hi = -((-U*(val+term))//1)
    a,b = U,U
    out = []
    for _ in range(1000):
        out.append((a,b))
        a,b = a*lo//U,ceil(b*hi,U)
    return out


T0,T1,T2,T3 = (table(1000**i) for i in range(4))


def expon(d):
    """Directed integer bounds on U times exp(d/R) and exp(-d/R)."""
    a = abs(d)
    w,x = T0[a%1000]
    y,z = T1[(a//1000)%1000]
    l,h = T2[(a//10**6)%1000]
    v,b = T3[a//10**9]
    lo = w*y*l*v//(U**3)
    hi = ceil(x*z*h*b,U**3)
    il = U*U//hi
    ih = ceil(U*U,lo)
    return (lo,hi,il,ih) if d>=0 else (il,ih,lo,hi)


@lru_cache(maxsize=160000)
def node(h):
    f=1/(1+exp(h/R))
    return (*expon(h), f)


def contact(h,u,m,data):
    # h/R logit, u/(RS) affine contact term, m/S common price slope.
    ep,_,em,_,f = data
    raw=(u-m*h)/(m*R)
    d=raw/2
    # A floating proposal only. The tangent bound holds at any finite d.
    for _ in range(13):
        a=(1-f)*exp(d)
        b=f*exp(-d)
        step=(d+a-b+2*f-1-raw)/(1+a+b)
        d-=step
        if abs(step)<1e-12:
            break
    j=round(d*R)
    _,plus,_,minus=expon(j)
    A=u-m*(h+j)
    b=m*R
    # Include zero so that denominators may always be rounded downward.
    return max(0,ceil((A-b)*U+b*minus,U+ep),ceil((-A-b)*U+b*plus,U+em))


def pay(x,v,params):
    l,m,s,r=params
    assert (x+v)%2==0
    h=(x+v)//2
    px=v*S-l*(x+v)
    offset=s*x+r*R
    hot=node(h)
    cold=node(x)
    H=contact(h,px-offset,m,hot)
    C=contact(x,-offset,m,cold)
    direct=0
    if px>0 and x>v:
        direct=ceil(px*U*(cold[1]-hot[0]),(U+hot[0])*(U+cold[1]))
    return max(H+C,direct)


def trapezoid(v,params,n):
    assert R%(2*n)==0
    dx=R//n
    total=pay(-64*R,v,params)+pay(64*R,v,params)
    for i in range(-64*n+1,64*n):
        total += 2*pay(i*dx,v,params)
    return Q(total,2*S*R*n)


def energy_bound(lo,hi,params,n):
    # Integrated interpolation error on [lo,hi] x [-64,64].
    l,m,s,r=(Q(z,S) for z in params)
    assert 0<=lo<=hi<=6 and 0<=l<=Q(1,5)
    assert 0<m<=2 and -1<=s<=0 and abs(r)<=1
    # f(logit) and all relevant competitors decay in the two tails.
    for w in (-(l+s)/m,-s/m):
        assert Q(1,2)<=w<=1
    assert abs(r)<=6*m
    assert max(abs((1-l)*v-r) for v in (lo,hi))<=6*m
    dv=hi-lo
    dx=Q(1,n)
    nu=max(l,abs(l+s))
    sigma=max(l,abs(s))
    mH=max(hi,abs((1+s)*lo-r),abs((1+s)*hi-r))
    mC=max((1-l)*hi,abs(r))
    cH=max(2*l,abs(2*l+2*s+m))
    cC=max(l,abs(m+s))
    h=mH+Q(7,5)*cH+(1-l)*dv+nu*dx
    c=mC+Q(7,5)*cC+(1-l)*dv+sigma*dx
    hot=2/(1-(dv+dx)/2)
    cold=1/(1-dx)
    return ((dv**2*(1-l+h/4)+dx**2*(nu+h/4))*hot
            +dx**2*(2*sigma+c)*cold)/8


def upper(lo,hi,params,n):
    v0=Q(lo,1000)
    v1=Q(hi,1000)
    err=energy_bound(v0,v1,params,n)
    points=set([lo*R//1000,hi*R//1000])
    value=max(trapezoid(v,params,n) for v in points)
    b=Q(params[0],S)*CAP+value+err+TAIL
    return b,err


def direct():
    # u* between 1.14455444 and 1.14455445. Enclose the two series at both ends.
    a,b=Q('1.14455444'),Q('1.14455445')
    def bounds(v):
        assert (v*R).denominator==1
        _,_,l,h=expon(int(v*R))
        def alt(r,n,k):
            return sum((-1)**(i-1)*r**i/i**k for i in range(1,n+1))
        L=Q(l,U)
        H=Q(h,U)
        return (alt(L,34,1)-v*H/(1+H), alt(H,35,1)-v*L/(1+L),
                alt(H,35,1), alt(H,35,2))
    l,_,m1,m2=bounds(a)
    _,u,_,_=bounds(b)
    assert l>0>u and 2*b*m1+3*m2<CAP
    assert expon(7*R//10)[0]>2*U
    assert 4*(40+8*66)*Q(expon(-26*R)[1],U)<TAIL
    assert 6*Q(expon(-6*R)[1],U)<Q('0.015')


def main():
    direct()
    rows=Path(__file__).with_name('prices.txt').read_text().splitlines()
    worst=Q(0)
    left=0
    for row in rows:
        lo,hi,n,*params=map(int,row.split())
        assert lo==left<hi
        b,err=upper(lo,hi,params,n)
        print(lo,hi,n,f'{float(b):.9f}',f'{float(err):.9f}',b<TARGET,flush=True)
        assert b<TARGET
        if hi<=2125 or lo>=2155:
            assert b<Q("0.4316226")
        left=hi
        worst=max(b,worst)
    assert left==6000
    b,_=upper(0,0,(0,1550000,-S,0),25)
    print('large bias',float(b+Q('0.015')))
    assert b+Q('0.015')<TARGET
    print('worst',float(worst))


if __name__=='__main__':
    main()
