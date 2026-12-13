"""Rational enclosure certificate for all four scalar rows of the centered
short-label theorem. Standard library only; run with assertions enabled.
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
def radii(g,inner=False):
    if inner:
        return 1/(2*s(g)),(c(g)/s(g)+rt)/2
    return (c(g)/s(g)-rt)/2,1/(2*s(g))
def own(r,w): return 2*r*s(interval(w)/2)
def bracket(w,f,t):
    assert f(w.l)<t<f(w.h),(w,f(w.l),t,f(w.h))
    return w

# theta=eta-gamma in row I, theta=3 gamma in row II.
# L(theta)=u iff v/(2u)=cos(theta); difference increases strictly.
def sign(g,l,h):
    u,v=radii(I(g))
    e=bracket(I(l,h),lambda w:own(u,w),I(1))
    return v/(2*u)-c(e-g)
def sign2(g):
    u,v=radii(I(g))
    return v/(2*u)-c(3*g)
assert sign(F('12.904'),'44.645','44.647')<0
assert sign(F('12.905'),'44.651','44.654')>0
assert sign2(F('11.999'))<0<sign2(F('12.001'))

def row(k,g,w,z,A,B,ea=None):
    u,v=radii(g,k>=3)
    if ea is not None:
        e=bracket(ea,lambda x: own(u,x),I(1))
    else:
        e=2*g
    def L2(x):
        return sq(v-u)+4*u*v*sq(s(interval(x)/2))
    # Bound w from its formula, or from the two values of L.
    if k==1:
        assert w.l<(e+g).l<=(e+g).h<w.h
        assert z.l**2<L2(w).l<=L2(w).h<z.h**2
    elif k==3:
        assert w.l<(3*g).l<=(3*g).h<w.h
        assert z.l**2<L2(w).l<=L2(w).h<z.h**2
    else:
        exact=2*c(g)
        assert z.l<exact.l<=exact.h<z.h
        bracket(w,L2,sq(z))
    assert u<z<v and z<2
    bracket(A,lambda x: own(v,x),z)
    bracket(B,lambda x: own(u,x),z)
    assert -g<A-w<g
    t=B-w
    assert g<t<3*g
    if k==1:
        assert e-g<t
    elif k>=3:
        assert t<60-g
    print('row',k,'strict signed exclusions PASS')

row(1,I('12.904','12.905'),I('57.54','57.57'),I('1.891','1.895'),
    I(49,51),I(91,93),I('44.64','44.66'))
row(2,I('11.999','12.001'),I(54,55),I('1.955','1.957'),
    I(47,49),I(82,83),I(39,40))
row(3,I(18),I('53.99','54.01'),I('1.955','1.957'),
    I(47,49),I(74,75))
row(4,I(24),I(64,65),I('1.827','1.828'),
    I(54,55),I(95,97))
print('PASS')
