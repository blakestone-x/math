"""Exact interval certificate for the one-fold lemma. Python 3.9+, no packages."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise SystemExit("Run without -O: the certificate uses assertions.")

Q = 10**32


def ceildiv(a,b):
    return -((-a)//b)


class I:
    """Closed intervals in units of 1/Q. Constructors take scaled integers."""
    __slots__ = 'a','b'

    def __init__(self,a,b):
        assert a <= b
        self.a,self.b = a,b

    def __neg__(self):
        return I(-self.b,-self.a)

    def __add__(self,y):
        if isinstance(y,int):
            return I(self.a+y*Q,self.b+y*Q)
        if isinstance(y,I):
            return I(self.a+y.a,self.b+y.b)
        return NotImplemented

    __radd__ = __add__

    def __sub__(self,y):
        return self+(-y)

    def __rsub__(self,y):
        return y+(-self)

    def __mul__(self,y):
        if isinstance(y,int):
            return I(self.a*y,self.b*y) if y>=0 else (-self)*(-y)
        if isinstance(y,I):
            s = self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b
            return I(min(s)//Q,ceildiv(max(s),Q))
        return NotImplemented

    __rmul__ = __mul__

    def inv(self):
        assert self.a>0
        return I(Q*Q//self.b,ceildiv(Q*Q,self.a))

    def __truediv__(self,y):
        if isinstance(y,int):
            assert y>0
            return I(self.a//y,ceildiv(self.b,y))
        return self*y.inv()


ZERO,ONE = I(0,0),I(Q,Q)
root = isqrt(3*Q*Q)
R = I(root,root+1)


def atan_at(q):
    # Input q/Q. A 32-term partial sum and the following positive term.
    assert 0<=5*q<=3*Q
    a = b = q
    lo = hi = 0
    for j in range(32):
        d = 2*j+1
        if j%2==0:
            lo += a//d
            hi += ceildiv(b,d)
        else:
            lo -= ceildiv(b,d)
            hi -= a//d
        a = a*q*q//(Q*Q)
        b = ceildiv(b*q*q,Q*Q)
    return I(lo,hi+ceildiv(b,65))


def atan(q):
    return I(atan_at(q.a).a,atan_at(q.b).b)


PI = 16*atan(ONE/5)-4*atan(ONE/239)
BETA = PI/6
assert 314*Q < 100*PI.a and 7*PI.b < 22*Q
assert 173*Q < 100*R.a and 100*R.b < 174*Q


# M(v) = sum n a_n v^(2n-1), with 1-v cot(v) = sum a_n v^(2n).
N = 44
a = [F(0),F(1,3)]
for n in range(2,N+1):
    a.append(sum(a[j]*a[n-j] for j in range(1,n))/(2*n+1))
coefs = []
for j in range(4):
    p = []
    for n in range(N,0,-1):
        k = 2*n-1
        if k<j:
            break
        c = n*a[n]*Q
        for i in range(j):
            c *= k-i
        p.append((c.numerator//c.denominator,ceildiv(c.numerator,c.denominator)))
    coefs.append(p)
ratio = F(147,400)
assert ratio*F(N+2,N+1)**4 < F(1,2)
tail = 16*(N+1)**4 * ratio**(N+1) * Q
TAIL = ceildiv(tail.numerator,tail.denominator)


def M(v,j):
    # Restrict to the known domain 0 <= v <= pi/3 < 21/20.
    l = max(0,v.a)
    u = min(21*Q//20,v.b)
    assert l<=u
    lo = hi = 0
    for c,d in coefs[j]:
        lo = lo*l*l//(Q*Q) + c
        hi = ceildiv(hi*u*u,Q*Q) + d
    if j%2==0:
        lo = lo*l//Q
        hi = ceildiv(hi*u,Q)
    return I(lo,hi+TAIL)


class J:
    """Jet: value, lambda derivative, t derivative, second t derivative."""
    __slots__ = 'v','p','t','u'
    def __init__(self,v,p=ZERO,t=ZERO,u=ZERO):
        self.v,self.p,self.t,self.u = v,p,t,u

    def __neg__(self):
        return J(-self.v,-self.p,-self.t,-self.u)

    def __add__(self,y):
        if isinstance(y,J):
            return J(self.v+y.v,self.p+y.p,self.t+y.t,self.u+y.u)
        return J(self.v+y,self.p,self.t,self.u)

    __radd__ = __add__

    def __sub__(self,y):
        return self+(-y)

    def __rsub__(self,y):
        return (-self)+y

    def __mul__(self,y):
        if isinstance(y,J):
            return J(self.v*y.v,self.p*y.v+self.v*y.p,self.t*y.v+self.v*y.t,
                     self.u*y.v+2*self.t*y.t+self.v*y.u)
        return J(self.v*y,self.p*y,self.t*y,self.u*y)

    __rmul__ = __mul__

    def composition(self,f,df,ddf):
        return J(f,df*self.p,df*self.t,ddf*self.t*self.t+df*self.u)

    def inv(self):
        b = self.v.inv()
        return self.composition(b,-b*b,2*b*b*b)

    def __truediv__(self,y):
        return self*(ONE/y) if isinstance(y,int) else self*y.inv()


def segments(v):
    if isinstance(v,I):
        return M(v,0),M(v,1)
    a,b,c,d = (M(v.v,j) for j in range(4))
    return v.composition(a,b,c),v.composition(b,c,d)


def determinant(l,t,jets):
    if jets:
        l,t = J(l,p=ONE),J(t,t=ONE)
    y,z = (1+t)/2,(1-t)/2
    g = (1-t*t)/2
    h = R+l*g
    E = h*h+t*t
    v = t*g/E
    w = (h+l*t*t)/E
    if jets:
        D = J(atan(t.v/h.v), -v.v, w.v, w.t)
    else:
        D = atan(t/h)
    a,b = segments(BETA+D)
    c,d = segments(BETA-D)
    e,f = segments(D)
    U = y*a+z*c
    V = y*a-z*c
    K = y*y*b-z*z*d
    L = y*y*b+z*z*d
    return ((l+l*l*U)*(1+K*l*l*v) - (l*l*t-4*l*e)*(V+K*w)
            + (l*l*L-2*f)*(w-V*l*l*v))


def certify(l,t,mode,depth=0):
    assert depth<36
    b = determinant(l,t,mode==0)
    if mode==0:
        ok = b.p.a>0 and (b.t.a>0 or (t.a==0 and b.u.a>0))
    elif mode==1:
        ok = b.a>0
    else:
        ok = b.b<0
    if ok:
        return (1,depth)
    if l.b-l.a >= t.b-t.a:
        m = (l.a+l.b)//2
        p,d = certify(I(l.a,m),t,mode,depth+1)
        q,e = certify(I(m,l.b),t,mode,depth+1)
    else:
        m = (t.a+t.b)//2
        p,d = certify(l,I(t.a,m),mode,depth+1)
        q,e = certify(l,I(m,t.b),mode,depth+1)
    return p+q,max(d,e)


for l0,l1,mode in [(0,1,-1),(1,2,0),(2,10,1)]:
    count,depth = certify(I(l0*Q//5,l1*Q//5),I(0,Q),mode)
    print("lambda in [%d/5,%d/5]: %d rectangles, max depth %d: PASS" %
          (l0,l1,count,depth))

def number(s):
    u = F(s)*Q
    assert u.denominator==1
    return I(u.numerator,u.numerator)


def sqrt(u):
    assert u.a>=0
    return I(isqrt(u.a*Q),isqrt(u.b*Q)+1)


m = PI/3-R/2
n = (2*PI/3-R/2)/3
assert determinant(2-R,ONE,False).a>0


def cubic(S):
    x = number(S)-m/2
    return 2*x*x*x-3*R*x*x-3*x-3*m/2


def endpoint(S):
    S = number(S)
    return S-2*m*(S-n)*(S-n)


def boundary(t):
    y = (1+t)/2
    return y*(R+sqrt(3+2*t-t*t))/t


def areas(x,t):
    y,z = (1+t)/2,(1-t)/2
    d = atan(t/(R+2*y*z/x))
    a = y*y*M(BETA+d,0)
    b = z*z*M(BETA-d,0)
    return x+a+b,t*x+a-b-2*x*x*M(d,0)


assert cubic("3.18722").b<0 and cubic("3.18724").a>0
assert endpoint("3.53123").a>0 and endpoint("3.53125").b<0
tl,tr = number(".93040811"),number(".93040812")
assert determinant(boundary(tl).inv(),tl,False).b<0
assert determinant(boundary(tr).inv(),tr,False).a>0
tb = I(tl.a,tr.b)
sb = areas(boundary(tb),tb)[0]
assert number("4.23500").b<sb.a and sb.b<number("4.23503").a
print("All three transition brackets: PASS")


def example(t,x0,x1,sign):
    t,x0,x1 = number(t),number(x0),number(x1)
    assert areas(x0,t)[0].b<number("3.19999").a
    assert areas(x1,t)[0].a>number("3.20001").b
    assert (sign*areas(I(x0.a,x1.b),t)[1]).a>number(".001").b


example(".1","3.10640","3.10645",-1)
example(".3","3.08239","3.08243",1)
print("Explicit open-set example: PASS")
