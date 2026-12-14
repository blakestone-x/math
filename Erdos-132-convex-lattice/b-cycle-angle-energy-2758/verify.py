"""Exact interval comparison for the B-cycle frame estimate; no packages."""
from fractions import Fraction as F
from math import isqrt

N, T = 2_000_000, 450
alpha = F(12,5)
b2, b4 = (alpha/(alpha**2-p) for p in (2,4))
rows = [(53,280,6), (56,240,6), (58,210,6), (59,190,6), (60,175,7), (61,160,7), (62,145,7), (63,125,7), (64,105,7), (65,85,8)]
Q = 10**12

def up(r):
    """Return a rational strictly larger than the nonnegative square root."""
    assert r >= 0
    return F(isqrt((r.numerator*Q*Q)//r.denominator)+1, Q)

def check(C, h, k):
    b = 1-C-F(2,N)
    v = b*N
    x0 = 1-C/2
    assert 2*b>b2**2 and 3*v>1000000 and x0>F(2,3)
    assert alpha*alpha*x0*N>64
    S = sum(j*j for j in range(1,k))
    q = h/b
    vroot = up(1/v)
    intervals = depth = 0
    margin = F(1,1000)
    smallest = F(1)
    nx = 64
    for i in range(nx):
        x, y = x0+(1-x0)*i/nx, x0+(1-x0)*(i+1)/nx
        u = x*N
        # Lower bound on nu/x: substitute b,N and upper x-endpoint.
        phi = 1-76/v-2*h*(3-2/y)/b
        assert k*phi>1/b
        low = (k*phi-1/b)**2/S
        # Upper bound on nu/x: substitute b,N,h and lower x-endpoint.
        c = x/b*(F(1,T)+1/v)
        beta = (1+T/v)/b*(alpha*up(x/N)+F(4*T,3*N))
        remainder = (4*alpha**2*b4**2*x/(N*b*b)
                     +alpha*b2**2*up(x/N)*(2/b+b2**2*x/b**2))
        tr = up(2/u)
        # W=w^4 is the normalized square mass of B-edge lengths.
        stack = [(F(0),F(1),0)]
        while stack:
            l,r,d = stack.pop()
            f = up(r**6*vroot+r**8*tr)
            a2 = (1/v+q*(q+min(q,f))+3*r**5*vroot
                  +up(r**10/v+8*r**12/u))
            unsame = 1-l**4
            upper = (up(a2)+c+up(c*c+beta*unsame)+h*unsame/x+remainder)/x
            if low-upper>margin:
                intervals += 1
                depth = max(depth,d)
                smallest = min(smallest,low-upper)
            else:
                assert d<15, (C,h,x,l,r,float(low-upper))
                m = (l+r)/2
                stack.extend([(l,m,d+1),(m,r,d+1)])
    print(C,h,k,intervals,depth,int(10**9*smallest))
    return intervals

print("C h k leaves depth floor(1e9 * certified_margin)")
print("all checks passed; leaves",sum(check(F(C,100),F(h,10000),k)
                                      for C,h,k in rows))
