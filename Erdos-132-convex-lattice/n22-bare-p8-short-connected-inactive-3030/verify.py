# Standard-library Python 3; rational guards, not a geometric search.
from fractions import Fraction as F
from itertools import combinations
def lowcos(x):
    # Alternating cosine series, here 0<x<1.
    return 1-x*x/2+x**4/24-x**6/720
def angle_lows(D,t,p):
    assert lowcos(t)>(D+1)/(2*D)
    assert lowcos(p)>1/D
sqrt2hi=F(99,70)
sqrt3lo=F(1732,1000)
assert sqrt2hi**2>2 and sqrt3lo**2<3
a=F(113,100); w0=F(1475,10000)
assert w0*w0+sqrt3lo*w0>a*a-1
assert a>(2+4*sqrt2hi)*w0
Dmax=F(1143,1000); w=F(162,1000); m=F(115,1000)
tau=F(711,2000); psi=F(1011,2000)
angle_lows(Dmax,tau,psi)
assert 6*tau+2*psi>F(22,7)
assert w*w+sqrt3lo*w>Dmax*Dmax-1 and 2*m*m>w*w
assert Dmax+3*m<sqrt3lo
bands=[
    ("1.130","1.136",".3408",".4843",".629",".145"),
    ("1.136","1.139",".3477",".4943",".543",".146"),
    ("1.139","1.143",".3511",".4992",".489",".1485"),
]
for raw in bands:
    d0,d1,t0,p0,x,Q=map(F,raw)
    angle_lows(d0,t0,p0)
    assert x>t0 and x+t0*t0/x>F(22,7)-2*p0-4*t0
    c=1-x*x/8
    p=d1*d1-1
    assert d1*c>Q and d1*d1*c*c>p
    assert 2*d1*c*Q>p+Q*Q
    assert d0>(2+4*sqrt2hi)*Q
    print("D bands, turn cap, shift bound:",raw[0],raw[1],raw[4],raw[5])
assert 3*14-3-23==16
assert all(any(b==a+1 for a,b in zip(s,s[1:])) for s in combinations(range(1,7),4))
print("all rational and finite support checks passed")
