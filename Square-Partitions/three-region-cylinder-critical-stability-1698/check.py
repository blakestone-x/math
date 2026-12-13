"""Directed rational intervals for the four-family critical-ray formulas."""
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions on.")

# Interval endpoints on the 10^-32 grid, rounded outwards.
S=10**32


class R:
    def __init__(self,lo,hi=None):
        if hi is None: hi=lo
        assert Q(lo)<=Q(hi)
        self.lo=Q(Q(lo)*S//1,S)
        self.hi=Q(-((-Q(hi)*S)//1),S)

    def __add__(self,y):
        y=interval(y)
        return R(self.lo+y.lo,self.hi+y.hi)

    __radd__=__add__

    def __neg__(self):
        return R(-self.hi,-self.lo)

    def __sub__(self,y):
        return self+(-interval(y))

    def __rsub__(self,y):
        return interval(y)-self

    def __mul__(self,y):
        y=interval(y)
        vals=[u*v for u in (self.lo,self.hi) for v in (y.lo,y.hi)]
        return R(min(vals),max(vals))

    __rmul__=__mul__

    def __truediv__(self,y):
        y=interval(y)
        assert y.lo>0
        return self*R(1/y.hi,1/y.lo)

    def __rtruediv__(self,y):
        return interval(y)/self

    def __pow__(self,k):
        assert isinstance(k,int) and k>=0
        z=R(1)
        for j in range(k): z*=self
        return z

    def __lt__(self,y):
        return self.hi<interval(y).lo

    def __gt__(self,y):
        return self.lo>interval(y).hi


def interval(x):
    return x if isinstance(x,R) else R(x)


def sqrt(x):
    x=interval(x)
    assert x.lo>=0
    a=isqrt(x.lo*S*S//1)
    b=1+isqrt(x.hi*S*S//1)
    assert Q(a*a,S*S)<=x.lo<=x.hi<Q(b*b,S*S)
    return R(Q(a,S),Q(b,S))


def atan(x):
    x=interval(x)
    assert 0<=x.lo<=x.hi<1
    def value(y,k):
        return sum((-1)**j*y**(2*j+1)/(2*j+1) for j in range(k))
    return R(value(x.lo,32),value(x.hi,33))


def printbounds(name,x,k=13):
    m=10**k
    i=x.lo*m//1
    assert Q(i,m)<x.lo<=x.hi<Q(i+1,m)
    def fmt(j):
        j0=abs(j)
        return ("-" if j<0 else "")+"%d.%0*d"%(j0//m,k,j0%m)
    print(fmt(i),"<",name,"<",fmt(i+1))


pi=16*atan(Q(1,5))-4*atan(Q(1,239))
root=sqrt(3)
c=pi/6+root/4
g=pi/6-root/4
H=5/(3*c)
p=H/2
a=H/3
d=R(2)/3-g*p
assert R(".5806")<a<R(".581")
assert R(".56")<d<R(".61")
assert d>R(".5") and d+(1-root/2)*p<1
assert 2*p*(1-root/2)*p<a/2
# Integral of sqrt(1-u^2) on [1/6,1/2].
I=(root/4+pi/6-sqrt(35)/36-atan(1/sqrt(35)))/2
D=8*((R(2)/3-c*p)*p/3+p**2*I)
assert 0<D<H
for name,val in [("H*",H),("D",D),("D^2/c",D**2/c),("H*^3/2",H**3/2)]:
    printbounds(name,val)

K=2*root*d*p+2*p*p+2*g*p**3/d-4*d*d/3
Kraw=(2*d+4*g*p)*(root*p+p*p/(2*d))+2*(R(1)/2-2*root*g)*p*p-4*d*d/3
assert Kraw.lo<K.hi and K.lo<Kraw.hi
F=d*K
Fp=-(pi/6)*(4*root*d*p+2*p*p-4*d*d)+(2*root*d*d+4*d*p+6*g*p*p)/2
critical=sqrt(20*F/(3*H**2))
chi=5/(3*H**2)*(1/H-Fp/F)
assert F>0 and Fp<0 and 0<critical<R("2.5") and chi>0
for name,val in [("F*",F),("F* prime",Fp),("critical split",critical),
                 ("cubic coefficient chi",chi),("D^2/chi",D**2/chi)]:
    printbounds(name,val)

# Signed calibration and explicit tube guards; compare to the unequal
# chain construction at the broader bounds of its two-pressure estimate.
s=R("1.59")
assert sqrt(R("2.5"))<s
assert R("2.2")*sqrt(Q(5,4))+R(".2")*s<R("2.8")
assert sqrt(2*R("1.10")*Q(5,4))<R("1.66")
assert R(".76")/sqrt(1-R(".76")**2)<R("1.18")
assert R("2.8")+R("2.3")*sqrt(Q(5,4))+R("1.18")*R("1.66")+R(".14")/R(".987")*s<8
assert R("1.66")+s<4
assert sqrt(2*R("1.27")*Q(5,4))<R("1.79")
assert R("1.79")/sqrt(1-R(".35")**2)<R("1.92")
assert 1/(2*sqrt(1-R(".35")**2)**3)<R(".61")
assert R(".013")/sqrt(1-R(".013")**2)<R(".014")
assert R("2.8")+R("1.79")<5
assert s+R("1.92")+2*R(".61")*R("2.88")*s+R(".014")*(R("2.8")+5)<10
assert 8**2+4**2<12**2 and 10**2+5**2<12**2
assert R(".91")/R(".86")+2*R(".61")/R(".99")+R(".92")<4
assert 8+pi*R("1.2")<12
assert 48*12+4/pi*R("1.25")**2*R(".001")<577
assert 577**2<10**6
assert 4*sqrt(6+R(".0001"))+10*R(".000001")/pi<11
assert (2*R("1.743"))**2<100
print("All uniform guards passed.")
