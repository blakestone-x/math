"""Independent scalar enclosures for the rare angular window."""
from fractions import Fraction as F
from math import isqrt

def const(v):
    x=F(v)
    return x,x
def plus(a,b):return a[0]+b[0],a[1]+b[1]
def minus(a,b):return a[0]-b[1],a[1]-b[0]
def times(a,b):
    vals=[x*y for x in a for y in b]
    return min(vals),max(vals)
def power2(x):
    a,b=x
    return (F(0) if a<=0<=b else min(a*a,b*b),max(a*a,b*b))
def reciprocal(x):
    a,b=x
    assert a>0
    return 1/b,1/a
def root_edge(x):
    q=10**12
    k=isqrt(x.numerator*q*q//x.denominator)
    return F(k,q),F(k+1,q)
def rho(x):return (root_edge(x[0])[0],root_edge(x[1])[1])
ONE=const(1)
HH=const(F(1,2))
TWO=const(2)
FOUR=const(4)
k=const(F(433,250)/(8*F(22,7)))
c=const('1.28')
bc=const(F('1.8')**2*F(3,4))
ct=0
for i in range(128):
    s=F(i,512),F(i+1,512)
    W=rho(minus(ONE,s))
    top=reciprocal(minus(times(k,minus(const(18),s)),times(s,W)))[1]
    for j in range(80):
        u=top*j/80,top*(j+1)/80
        f=minus(const('.70'),times(const('.34'),s))
        g=plus(const('1.40'),times(const('.90'),s))
        z=plus(W,times(HH,times(power2(W),times(s,u))))
        # Avoid cancelling W^2=1−s in inexact interval arithmetic.
        R3=times(power2(W),W)
        R4=power2(power2(W))
        Q=minus(minus(ONE,times(R3,u)),times(const(F(1,4)),times(R4,times(s,power2(u)))))
        frac=plus(ONE,times(W,times(s,u)))
        S1=minus(times(FOUR,power2(f)),s)
        S2=minus(times(FOUR,power2(g)),times(s,power2(u)))
        assert Q[0]>0
        assert times(f,u)[1]<g[0] and times(power2(g),s)[1]<1
        assert power2(minus(z,times(power2(f),u)))[1]<times(Q,S1)[0]
        assert power2(minus(power2(g),times(z,u)))[1]<times(Q,S2)[0]
        assert plus(power2(times(c,frac)),times(power2(W),times(s,power2(u))))[1]<power2(g)[0]
        assert power2(times(TWO,times(f,frac)))[1]<times(bc,minus(ONE,times(const(F(1,4)),times(power2(f),times(s,power2(u))))))[0]
        ct+=1
assert (F(7,44)*F('1.28')-F(1,22))*F('17.75')>F('2.8')
print('independent scalar enclosure rectangles',ct)
