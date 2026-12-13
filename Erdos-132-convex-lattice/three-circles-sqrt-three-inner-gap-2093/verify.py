"""Rational diagnostics for the inner sqrt(3)-gap argument. Standard library only.
"""
from fractions import Fraction as F
from math import factorial

def rat(x): return F(str(x))
class I:
    def __init__(self,l,h=None):
        self.l=rat(l)
        self.h=rat(l if h is None else h)
        assert self.l<=self.h
    def __add__(self,z):
        z=interval(z)
        return I(self.l+z.l,self.h+z.h)
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,z): return self+(-interval(z))
    def __rsub__(self,z): return (-self)+z
    def __mul__(self,z):
        z=interval(z)
        p=[x*y for x in (self.l,self.h) for y in (z.l,z.h)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def inv(self):
        assert self.l>0
        return I(1/self.h,1/self.l)
    def __truediv__(self,z): return self*interval(z).inv()
    def __rtruediv__(self,z): return interval(z)*self.inv()
    def __lt__(self,z): return self.h<interval(z).l
    def __gt__(self,z): return self.l>interval(z).h
    def __repr__(self):
        # Display only; not used for tests.
        return '[%.7f,%.7f]'%(float(self.l),float(self.h))
def interval(x): return x if isinstance(x,I) else I(x)
def sq(x): return x*x

# Machin, alternating truncations
def atan_r(q,k):
    return sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(k+1))
pi=I('3.1415926535','3.1415926536')
assert pi.l<16*atan_r(5,9)-4*atan_r(239,4)
assert pi.h>16*atan_r(5,10)-4*atan_r(239,3)
rt=I('1.7320508075','1.7320508076')
assert rt.l**2<3<rt.h**2
def trig(x,a,k):
    return sum((-1)**j*x**(2*j+a)/factorial(2*j+a) for j in range(k+1))
def s(deg):
    deg=interval(deg)
    assert 0<=deg.l<=deg.h<=90
    x=deg*pi/180
    return I(trig(x.l,1,7),trig(x.h,1,8))
def c(deg): return s(90-interval(deg))

assert (c(6)/s(6)-rt)/2>rt+2
assert 2*(rt+1)*s(11)>1
assert 2*c(49)<I('1.32')
assert 1-sq(11*pi/180)/6>I('.993')
assert F(132,100)*F(3,4)<F(993,1000)
assert sq(2*c(19))<F(11,3)
assert 4*s(14)<1 and 4*s('25.5')<rt
assert 4*28+5*51>360
def geom(g):
    g=I(g)
    u=1/(2*s(g))
    t=1/(2*s(30-g))
    G=u-t
    Y=2*c(30-g)
    return u,t,G,Y
assert geom('8.8')[2]>geom('8.8')[3]
assert geom('9.2')[2]<rt
assert geom('9.2')[1]<F(142,100)
assert I('2.84')*s('37.5')<rt
assert s('12.4')<rt*s('8.8') and s('11.6')>s('9.2')
assert 7*F('41.6')+75>360
assert [i for i in range(1,51) if F('8.8')<F(180,i)<F('9.2')]==[20]
assert [i for i in range(1,51) if F('41.6')<F(360,i)<F('42.4')]==[]
u,t,G,Y=geom(9)
assert G>rt and sq(G)+4*u*t*sq(s('4.5'))<sq(Y)
print('scalar and equality brackets PASS')

# Direct rational checks of the squared-amplitude identity, parametrized
# by q = sqrt(3) tan(gamma). For 0<gamma<15 put Y²=1+2d cos(gamma).
N=0
for i in range(1,1000):
    q=F(i,1000)
    if (3+q)**2>=12: continue
    c2=3/(3+q*q)
    Y2=1+2*(1+q)*c2
    h2=4*c2
    assert h2>Y2>3
    assert 0<1+Y2-h2 and (1+Y2-h2)**2==4*(1-c2)*Y2
    N+=1
print('squared-amplitude checks:',N)

# Finite ledger at the center tie G=Y=t and the separate equality
# G=Y=h_C. Use minimal g,P constraints, holding other counts fixed.
from itertools import product
rows=0
for c0 in range(1,9):
    for e in range(c0//2+1):
        f=c0-e
        for g in range(16):
            P=g+f+2
            assert -2*P+f+3*c0<=2*c0+2
            if c0<=7 and g>=1:
                r=min(c0,f+g)
                assert -2*P+f+3*c0+r<=2*c0+2
            rows+=1
print('centered capacity rows:',rows)

# Every C unit-edge and radial-alignment mask for c<=8, checked using
# literal incident signs, not just the degree bound. A singleton and
# a two-site circle cannot have a closed unit cycle.
total=0; match=0
for c0 in range(1,9):
    for mask in range((1<<c0)-1):
        if c0==1 and mask:continue
        edges=[(i,(i+1)%c0) for i in range(c0) if (mask>>i)&1]
        f=c0-len(edges)
        assert f>=1
        trip=sum(((mask>>i)&1)*((mask>>((i+1)%c0))&1) for i in range(c0))
        assert not trip or f+trip<=c0-1
        for alignment in range(1<<c0):
            used=set()
            r=alignment.bit_count()
            for i,j in edges:
                if (alignment>>i)&(alignment>>j)&1:
                    assert not {(i,1),(j,-1)}&used
                    used.update([(i,1),(j,-1)])
            g0=len(used)//2
            assert 2*r-c0-f<=g0
            if not trip:
                assert r<=f+g0
                match+=1
            if c0<=7 and trip:
                g=max(1,g0); P=1+f+g
                assert -2*P+c0-1+2*c0<=2*c0
                assert -P+c0-1+r<=c0
            total+=1
print('cyclic unit/alignment masks:',total,'including matchings:',match)
print('PASS')
