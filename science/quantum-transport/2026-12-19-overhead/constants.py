"""Certified upper bounds on the two edge constants for the reflected grid.

Standard-library Python 3.11+, using directed Decimal arithmetic.
"""
from decimal import Decimal as D, getcontext, ROUND_CEILING, ROUND_FLOOR
from fractions import Fraction
from bisect import bisect_left

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

getcontext().prec = 45
up=getcontext().copy()
dn=getcontext().copy()
up.rounding=ROUND_CEILING
dn.rounding=ROUND_FLOOR
N=400
LIMIT=100
SPAN=15
S=10**8


def positive_exponential(x):
    return x.exp().next_plus()


def pi_bounds():
    def part(x,m):
        return sum(Fraction((-1)**j, (2*j+1)*x**(2*j+1)) for j in range(m))
    lo=16*part(5,36)-4*part(239,37)
    hi=16*part(5,37)-4*part(239,36)
    return (dn.divide(D(lo.numerator),D(lo.denominator)),
            up.divide(D(hi.numerator),D(hi.denominator)))


pi_lo,pi_hi=pi_bounds()


def mass(v):
    # These arguments are grid endpoints or 32-step dyadic bisection
    # points. The affine operations 1+v and 2*v are exact here.
    assert 0<v<=115 and v.as_tuple().exponent>=-32
    a=1+v
    blo=dn.subtract(dn.multiply(v,v),2*v)
    bhi=up.subtract(up.multiply(v,v),2*v)
    l=a.ln()
    lo=dn.add(blo,dn.multiply(2*a,l.next_minus()))
    hi=up.add(bhi,up.multiply(2*a,l.next_plus()))
    assert lo>0
    return dn.divide(lo,up.multiply(pi_hi,pi_hi)),up.divide(hi,dn.multiply(pi_lo,pi_lo))


def bins():
    # Bin index k means k/N < v_i < (k+1)/N.
    roots=[]
    for k in range(1,(LIMIT+SPAN)*N+1):
        l,h=mass(D(k)/N)
        assert int(l)==int(h) and int(l)<l
        assert len(roots)<=int(l)<=len(roots)+1
        if int(l)>len(roots):
            roots.append(k-1)
    print('Quantiles below 115',len(roots))
    return roots


def phase_bound():
    # Each witness is a certified lower bound for v_i, yielding an upper
    # bound for arctan(y exp(-v_i)). Above 60 use the analytic count.
    witnesses=[]
    for j in range(1,600):
        if mass(D(60))[1] < j:
            break
        l,h=D(0),D(60)
        for _ in range(32):
            m=(l+h)/2
            if mass(m)[1]<j:
                l=m
            else:
                h=m
        witnesses.append(positive_exponential(-l))
    assert len(witnesses)==int(mass(D(60))[0])==int(mass(D(60))[1])

    def arctan(x):
        # Upper bound by alternating Taylor polynomials at x or 1/x.
        if x<=1:
            lo=dn.divide(dn.multiply(x,dn.multiply(x,x)),D(3))
            hi=up.divide(up.multiply(x,up.multiply(x,up.multiply(x,up.multiply(x,x)))),D(5))
            return up.add(up.subtract(x,lo),hi)
        y=up.divide(D(1),x)
        lo=dn.divide(D(1),x)
        return up.add(up.subtract(up.divide(pi_hi,D(2)),lo),up.divide(up.multiply(y,up.multiply(y,y)),D(3)))

    total=D(0)
    for i,s in enumerate(('6.11','64','275','900','2500','6500','15000','32000',
                          '65000','140000','260000','500000','800000')):
        y=D(s)
        t=D(0)
        for e in witnesses:
            t=up.add(t,arctan(up.multiply(y,e)))
        # e^-60 * (1+rho(60)+1) < 30 e^-60 using rho(t)<=0.41t.
        t=up.add(t,up.multiply(30*y,positive_exponential(D(-60))))
        assert up.multiply(D(2),t)<dn.multiply(2*i+D('.5'),pi_lo)
        if i<12:
            total=up.add(total,up.divide(D(1),y))
    # For Y >= 800000 use N(Y) <= 0.21 log(Y)^2 + 0.3 log(Y) + 2.
    assert D(800000).ln().next_plus()<14
    tail=up.divide(D('.21')*(14*14+2*14+2)+D('.3')*15+2,D(800000))
    bound=up.add(total,tail)
    assert bound<D('.185')
    print('Upper bound for A',bound)


def integral_bound(roots):
    # Table of rigorous lower approximations to 2 f(k/N).
    table=[0]
    for k in range(1,SPAN*N+1):
        t=(-D(k)/N).exp().next_minus()
        ratio=dn.divide(dn.add(D(1),t),up.subtract(D(1),t))
        lo=dn.multiply(D(2*S),ratio.ln().next_minus())
        assert lo>0
        table.append(int(lo))
    total=D(0)
    for i in range(-4*N,LIMIT*N):
        start=bisect_left(roots,i+1-SPAN*N)
        end=bisect_left(roots,i+SPAN*N)
        # Cell [i/N,(i+1)/N] and root in bin k give distance <= (1+|i-k|)/N.
        s=D(sum(table[1+abs(i-k)] for k in roots[start:end]))/S
        top=positive_exponential(2*D(i+1)/N-s)
        bottom=dn.add(D(1),(-s).exp().next_minus())
        total=up.add(total,up.divide(top,bottom))
    mid=up.divide(total,D(N))
    left=up.divide(positive_exponential(D(-8)),D(2))
    right=up.divide(up.multiply(D(4),positive_exponential(D('1.2'))),D(101))
    bound=up.add(up.add(mid,left),right)
    print('Upper bound for I on [-4,100]',mid)
    print('Upper bound for complete I',bound)
    assert bound<D('3.34')


if __name__=='__main__':
    phase_bound()
    integral_bound(bins())
    assert 24*D('.185')**2*D('3.34')<D('2.75')
    print('24 A^2 I < 11/4')
