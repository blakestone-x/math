#!/usr/bin/env python3
"""2989: directed rational gates for cut-free matched-boundary weights."""
from fractions import Fraction as Q
from math import isqrt

S=10**11
lo,hi=Q(16,15),Q(1117,1000)
v=Q(137,1000)
r0=Q(49,50)
r3=Q(433,250)

def root_lo(x):
    assert x>=0
    return Q(isqrt(x.numerator*S*S//x.denominator),S)

def root_hi(x):
    return root_lo(x)+Q(1,S)

def sin_lo(x): return x-x**3/6
def cos_lo(x): return 1-x*x/2+x**4/24-x**6/720
def at8(x): return sum((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(8))

a,b=Q(1,5),Q(1,239)
assert 16*(at8(a)+a**17/17)-4*at8(b)<Q(22,7)
psi, tau=Q(4617,10000),Q(3250,10000)
assert cos_lo(psi)>1/hi and cos_lo(tau)>(hi+1)/(2*hi)
assert 4*(psi+tau)>Q(22,7)
print("original two-jump angular cap D<1.117: exact")
assert r3**2<3
assert v*v+r3*v>hi*hi-1
assert -2*r0*hi+r0*r0+r3*(hi-r0)+1>0 and r3<2*r0
assert (hi+3*v)**2<3 and 4*hi*v<1 and 2*v<lo
assert hi/(2*r0)<sin_lo(Q(5,8))
assert v/(2*lo)<sin_lo(Q(77,1000))
assert cos_lo(Q(355,1000))>1/lo
assert 4*Q(355,1000)>Q(5,4)+2*Q(77,1000)
assert (r3-2)/(2*r0)>-Q(1,6)
print("one pin, original active-cone and no two active minima: exact")

N=1024
gaps=[None,None,None]
for j in range(N):
    d=lo+(hi-lo)*j/N
    e=lo+(hi-lo)*(j+1)/N
    X=2-d
    M=root_hi(e*e-X*X/4)-root_lo(1-X*X/4)
    assert M>0 and d>2*M
    C=1/M-1/d
    J=2*(d-2*M)*root_lo(1-1/d**2)/M-2*X/d
    L=(1+X/d)/C; U=(2+X/d)/C
    tests=[2*d-17*M, J-4, d*(d-1)-L*U]
    assert all(t>0 for t in tests)
    for j,t in enumerate(tests):
        gaps[j] = t if gaps[j] is None else min(gaps[j],t)
print("1024 exact closed bins: 17m<2D; jump >4; shared threshold product < D(D-1)")
print("certified slack floors at 10^-6:", [g.numerator*10**6//g.denominator for g in gaps])
for t in (6,7,8):
    free=17-2*t
    assert 2*3>free and 3+2*( (t-2)//2 )>free
    print(t,"free side capacity",free,"home-break unpaid cost",6,
          "jump-break unpaid cost",3+2*((t-2)//2))
