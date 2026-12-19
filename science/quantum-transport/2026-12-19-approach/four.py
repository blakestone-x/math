"""Exact rational tangent planes for the four-probe square-root correction.

Python 3.11+, with assertions enabled. All quantities are outward-rounded
integer intervals with denominator SCALE. Positive exponentials use a Taylor
sum with a geometric tail, square roots the integer floor square root.
"""
from fractions import Fraction
from math import isqrt

SCALE = 10**90

def ceildiv(a, b):
    assert b > 0
    return -((-a)//b)

class I:
    def __init__(self, lo, hi):
        assert type(lo) is int and type(hi) is int and lo <= hi
        self.lo, self.hi = lo, hi
    def __neg__(self):
        return I(-self.hi, -self.lo)
    def __add__(self, y):
        y = val(y)
        return I(self.lo+y.lo, self.hi+y.hi)
    __radd__ = __add__
    def __sub__(self, y):
        return self+(-val(y))
    def __rsub__(self, y):
        return val(y)-self
    def __mul__(self, y):
        y = val(y)
        p = [a*b for a in (self.lo, self.hi) for b in (y.lo, y.hi)]
        return I(min(p)//SCALE, ceildiv(max(p), SCALE))
    __rmul__ = __mul__
    def inv(self):
        if self.hi < 0:
            return -(-self).inv()
        assert self.lo > 0
        return I(SCALE*SCALE//self.hi, ceildiv(SCALE*SCALE, self.lo))
    def __truediv__(self, y):
        return self*val(y).inv()
    def __rtruediv__(self, y):
        return val(y)*self.inv()

def val(x):
    if isinstance(x, I):
        return x
    assert isinstance(x, (str,int))
    y = Fraction(x)*SCALE
    assert y.denominator == 1
    return I(y.numerator,y.numerator)

def sqrt(x):
    x = val(x)
    return I(isqrt(x.lo*SCALE), isqrt(x.hi*SCALE)+1)

def exp(x):
    x = val(x)
    if x.hi < 0:
        return exp(-x).inv()
    assert 0 <= x.lo and x.hi <= SCALE*10
    total = term = val(1)
    for j in range(1,181):
        term = term*x/j
        total = total+term
    # Each following ratio is at most 10/181 < 1/2.
    return I(total.lo,total.hi+term.hi)

def display(name, x, digits):
    k, rem = divmod(x.lo,10**(90-digits))
    assert rem and x.hi < (k+1)*10**(90-digits)
    def fmt(n):
        s = str(n)
        return s[:-digits]+'.'+s[-digits:]
    print(fmt(k),'<', name, '<', fmt(k+1))

def eq(v):
    # v*tanh(v/2)=3
    return (v-3)*exp(v)-(v+3)

vlo = val('3.2436373501994747685390997132576063393667830448703601030842138')
vhi = vlo+val('1e-61')
assert eq(vlo).hi < 0 < eq(vhi).lo
v = I(vlo.lo,vhi.hi)
display('v*',v,25)

def objective(x,y):
    f = fx = fy = val(0)
    for u,k in [(1+x,1),(x-1,1),(x,sqrt(2))]:
        z = -y/u
        E = exp(z/2)
        # Hyperbolic addition with tanh(v*/2)=3/v*.
        pos, neg = E*(1+3/v), (1-3/v)/E
        H, Hp = (pos+neg)/2,(pos-neg)/4
        f = f+k*u*u*H
        fx = fx+k*(2*u*H+y*Hp)
        fy = fy-k*u*Hp
    sy = sqrt(y)
    return f/sy,fx/sy,(fy-f/(2*y))/sy

def bound(x,y,left,right,name):
    x,y = val(x),val(y)
    eps = val('1e-32')
    grads, intercepts = [],[]
    for i,j in ((1,0),(0,1),(-1,-1)):
        a,b = x+i*eps,y+j*eps
        if left is not None:
            assert a.lo > left*SCALE
        if right is not None:
            assert a.hi < right*SCALE
        assert b.lo > 0
        f,fx,fy = objective(a,b)
        grads.append((fx,fy))
        intercepts.append((f-a*fx-b*fy).lo)
    # For gradients a,b,c, det(b,c)*a+det(c,a)*b+det(a,b)*c=0.
    for (p,q),(r,s) in zip(grads,grads[1:]+grads[:1]):
        assert (p*s-q*r).lo > 0
    out = I(min(intercepts),objective(x,y)[0].hi)
    display(name,out,23)
    return out

cases = [
    ('-1.1219491482289568473055858137907486282095917987287',
     '.90874619955900957908002935478861256406933051095856',None,-1,'inf (x<-1)'),
    ('-.15000654376715391307420599720748659198321351685427',
     '.75317913788893786883640280200002648228637042643149',-1,0,'inf (-1<x<0)'),
    ('.29030316256649002907287847506462154343121435825557',
     '1.5479045878281607315758878190129524794903918761833',0,1,'inf (0<x<1)'),
    ('1.5167825769455864553438531346736231277628163423661',
     '4.7201765682329988807513290224856560020785204085118',1,None,'inf (1<x)')]
assert __debug__
bounds = [bound(*case) for case in cases]
D = bounds[2]
assert all(D.hi < b.lo for b in (bounds[0],bounds[1],bounds[3]))
display('D2',D,20)
gamma = 2*sqrt(3*v/2)*sqrt(27)*(1+sqrt(2))*D
display('Gamma (T_H=2,T_C=1,p=4)',gamma,14)
# The three-probe constant, by monotonicity of the ninth power.
p3 = 3*v*D*D/8
lower,upper = val('38.55653937526022'),val('38.55653937526023')
def power9(t):
    s = t*t
    s = s*s
    return s*s*t
assert power9(lower/27).hi < (p3*p3).lo
assert power9(upper/27).lo > (p3*p3).hi
print('38.55653937526022 < Gamma3 (all temperatures) < 38.55653937526023')
