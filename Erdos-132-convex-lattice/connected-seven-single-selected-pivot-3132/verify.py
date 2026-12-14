"""Saturated seven-path: bracket, ordinary junctions, and disjoint squared lengths."""
from fractions import Fraction as Q
from math import isqrt
from itertools import product,combinations

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 10**70

def ceildiv(a,b):
    return -((-a)//b)

class I:
    def __init__(self,a,b=None):
        self.a,self.b=(a*S,a*S) if b is None else (a,b)
        assert isinstance(self.a,int) and isinstance(self.b,int) and self.a<=self.b

    def __neg__(self):
        return I(-self.b,-self.a)

    def __add__(self,y):
        y=cast(y)
        return I(self.a+y.a,self.b+y.b)

    __radd__=__add__

    def __sub__(self,y):
        return self+(-cast(y))

    def __rsub__(self,y):
        return cast(y)+(-self)

    def __mul__(self,y):
        y=cast(y)
        v=(self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b)
        return I(min(v)//S,ceildiv(max(v),S))

    __rmul__=__mul__

    def __truediv__(self,y):
        y=cast(y)
        assert y.a*y.b>0
        return self*I((S*S)//y.b,ceildiv(S*S,y.a))

    def __rtruediv__(self,y):
        return cast(y)/self

def cast(v):
    return v if isinstance(v,I) else I(v)

def rt(v):
    assert v.a>0
    return I(isqrt(v.a*S),isqrt(v.b*S)+1)




def sq(v):
    if v.a<=0<=v.b:
        return I(0,ceildiv(max(v.a*v.a,v.b*v.b),S))
    return v*v

def parameters(z):
    c2 = 2*z*z-1
    c3 = 2*z*c2-z
    r = 1/(2*rt(1-c3*c3))
    R = 1/(2*rt(1-c2*c2))
    return r,R,r*r+R*R+2*r*R*c3-1

z = I(917769770570*S//10**12,917769770571*S//10**12)
assert 4*z.a*z.a>3*S*S and z.b<S
assert parameters(I(z.a,z.a))[2].b<0
assert parameters(I(z.b,z.b))[2].a>0
r,R,_ = parameters(z)
D2 = r*r+R*R+2*r*R*z
assert 10000*D2.a>119**2*S
assert 10000*D2.b<120**2*S
assert 17*Q('0.19')>Q(22,7)
print('Unique root bracketed; 1.19 < D < 1.20 and 17(0.19) > pi')

s = rt(1-z*z)
P = []
x,y = I(1),I(0)
for j in range(7):
    v = r if j%2==0 else -R
    P.append((v*x,v*y))
    x,y = z*x-s*y,s*x+z*y

def dist2(p,q):
    return sq(p[0]-q[0])+sq(p[1]-q[1])

def junction(i,j):
    p,q = P[i],P[j]
    x,y = (p[0]+q[0])/2,(p[1]+q[1])/2
    u,v = p[0]-q[0],p[1]-q[1]
    h = rt(1/(sq(u)+sq(v))-I(1)/4)
    points = [(x-v*h,y+u*h),(x+v*h,y-u*h)]
    inside = [w for w in points if all(dist2(w,a).a<=S for a in P)]
    assert len(inside)==1
    return inside[0]

def distinct(points):
    intervals = [dist2(x,y) for x,y in combinations(points,2)]
    end = n = 0
    for v in sorted(intervals,key=lambda v:v.b):
        if v.a>end:
            end = v.b
            n += 1
    return n

base = P+[junction(0,5),junction(6,1)]
print("Path plus two ordinary junctions:",distinct(base),"disjoint intervals")
assert distinct(base)>=11
for j in range(1,6):
    Y = junction(j-1,j+1)
    n = distinct(base+[Y])
    print("Selector",j,":",n,"disjoint positive squared-length intervals")
    assert n>=15
for n in range(7,25):
    assert n*(n-1)//2<6+11*(n+1)
print("All checks passed")
