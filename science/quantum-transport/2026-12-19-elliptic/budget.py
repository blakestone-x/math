"""Integer enclosures for the proposed all-order formula. Python 3.11+."""
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache
import argparse

if not __debug__:
    raise RuntimeError("Enable assertions")


def up(a,b):
    return -((-a)//b)


@lru_cache(None)
def pi_bounds(scale):
    def arctan(q):
        lo=hi=j=0
        power=q
        while True:
            den=(2*j+1)*power
            if den>scale:
                return lo-1,hi+1
            num=scale*(-1)**j
            lo+=num//den
            hi+=up(num,den)
            j+=1
            power*=q*q
    a,b=arctan(5)
    c,d=arctan(239)
    return 16*a-4*d,16*b-4*c


def exponential(t,S):
    """Bound S exp(-t/S). Reduce the argument, then square."""
    assert t>=0
    k=max(0,(2*t//S).bit_length())
    den=S<<k
    assert t*2<=den
    a=b=lo=hi=S
    j=0
    while b>1:
        j+=1
        a=(a*t)//(den*j)
        b=up(b*t,den*j)
        lo+=a
        hi+=b
    hi+=1
    lo,hi=S*S//hi,up(S*S,lo)
    for _ in range(k):
        lo=lo*lo//S
        hi=up(hi*hi,S)
    return lo,hi


def loss(n,places=36):
    """Return strict rational lower and upper bounds on 1-R_n."""
    assert type(n) is int and n>=2 and places>=1
    S=10**(places+16)
    pl,pu=pi_bounds(S)
    a=isqrt(2*n*S*S)
    l,u=pl*a//S,up(pu*(a+1),S)
    q=exponential(u,S)[0]
    Q=exponential(l,S)[1]
    assert 0<=q<=Q and 500*Q<=S
    # h=H-1 and g=qH'. Powers and series bounds have scale S.
    h=H=g=G=0
    power,upper=q,Q
    j=1
    while upper>1:
        weight=24*sum(d for d in range(1,j+1,2) if j%d==0)
        h+=weight*power
        H+=weight*upper
        g+=weight*j*power
        G+=weight*j*upper
        power=power*q//S
        upper=up(upper*Q,S)
        j+=1
    # Each tail is at most 48*j^3*q^j, by ratio <= 8/500.
    H+=48*j**3*upper
    G+=48*j**3*upper
    low=F(h,S+h)+F(l*g,(S+H)**2)
    high=F(H,S+H)+F(u*G,(S+h)**2)
    return low,high


def budget(epsilon):
    """For any rational 0<epsilon<1 return minimal order and determinant count."""
    eps=F(epsilon)
    if not 0<eps<1:
        raise ValueError("Use a relative loss strictly between zero and one.")
    def enough(n):
        places=24
        while True:
            a,b=loss(n,places)
            if b<=eps:
                return True
            if a>=eps:
                return False
            places*=2
    l,r=1,2
    while not enough(r):
        l,r=r,2*r
    while r-l>1:
        m=(l+r)//2
        if enough(m):
            r=m
        else:
            l=m
    return r,2*r


def certify_examples():
    import json
    from pathlib import Path
    path=Path(__file__).resolve().parent.parent/'2026-12-19-cubic'
    rows=sum((json.loads((path/name).read_text()) for name in ('boxes.json','boxes9-20.json')),[])
    assert [r['n'] for r in rows]==list(range(2,21))
    # Last coefficient before the amplitude variable is [x^(n-1)] Im H_0.
    scale=10**90
    pl,pu=pi_bounds(scale)
    for row in rows:
        n=row['n']
        lo,hi=loss(n,90)
        center=F(row['x'][-2],10**82)
        assert 1-hi>(center-F(1,10**36))*pu/scale
        assert 1-lo<(center+F(1,10**36))*pl/scale
        assert hi-lo<F(1,10**90)
        # Higher precision comparison to the nominal, uncertified center.
        assert (center-F(501,10**85))*pu/scale<1-hi<1-lo<(center+F(501,10**85))*pl/scale
    print("PASS all 19 independent coefficient boxes and nominal center comparisons")
    for power in (1,2,3,4,5,6,9,12,20,50,100):
        eps=F(1,10**power)
        n,d=budget(eps)
        assert loss(n,power+12)[1]<eps
        assert n==2 or loss(n-1,power+12)[0]>eps
        print("loss 1e-%d: order %d, determinant poles %d"%(power,n,d))


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tolerance",nargs="*",help="Exact relative loss, e.g. 1/100 or 1e-6")
    args=parser.parse_args()
    for eps in args.tolerance:
        n,d=budget(eps)
        print(eps,"minimum scalar order",n,"minimum determinant poles",d)
    if not args.tolerance:
        certify_examples()
