"""Independent rational enclosure of the equal-cost crossing in the example."""
from fractions import Fraction as Q
from math import isqrt

scale=10**38
class I:
    def __init__(self,a,b=None):
        a=Q(a)
        b=a if b is None else Q(b)
        assert a<=b
        self.a=Q((a*scale)//1,scale)
        self.b=Q(-((-b*scale)//1),scale)
    def __add__(self,z):
        z=iv(z)
        return I(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,z):return self+(-iv(z))
    def __rsub__(self,z):return iv(z)+(-self)
    def __mul__(self,z):
        z=iv(z)
        w=(self.a*z.a,self.a*z.b,self.b*z.a,self.b*z.b)
        return I(min(w),max(w))
    __rmul__=__mul__
    def __truediv__(self,z):
        z=iv(z)
        assert z.a>0
        return self*I(1/z.b,1/z.a)
    def __rtruediv__(self,z):return iv(z)/self
    def __pow__(self,n):
        assert n>=1
        return self if n==1 else self*(self**(n-1))
    def has(self,x):return self.a<=x<=self.b
    def inside(self,a,b):return Q(a)<self.a<=self.b<Q(b)
    def dec(self,n=15):
        return (int(self.a*10**n),int(self.b*10**n)+1)
def iv(x):return x if isinstance(x,I) else I(x)
def atan1(m):
    n=38
    a=sum(Q((-1)**j,(2*j+1)*m**(2*j+1)) for j in range(n))
    return I(a,a+Q(1,(2*n+1)*m**(2*n+1)))
pi=16*atan1(5)-4*atan1(239)
z=isqrt(3*scale*scale);sqrt3=I(Q(z,scale),Q(z+1,scale))
assert (sqrt3**2).has(3)
def sincos(x):
    assert 0<x<Q('.007')
    def expand(delta):
        term=x**delta; val=term
        for j in range(2,20,2):
            term*=-x*x/((j+delta)*(j+delta-1))
            val+=term
        return I(val,val-term*x*x/((20+delta)*(19+delta)))
    return expand(1),expand(0)
def direct(xi):
    # Fix the angle, recover d explicitly from the curvature jump.
    # In this parameterization the first area is strictly decreasing in x.
    A=Q('.578'); p=Q('.874')
    s,c=sincos(xi)
    aa,bb=c-sqrt3*s,c+sqrt3*s
    cs1,cs2=(sqrt3*c+s)/2,(sqrt3*c-s)/2
    t1,t2=pi/6-xi,pi/6+xi
    G1,G2=(t1-aa*cs1/2)/(aa**2),(t2-bb*cs2/2)/(bb**2)
    J=(xi-s*c)/(2*s*s)
    assert min(s.a,c.a,G1.a,G2.a,J.a)>0
    def point(x):
        U=p-x;V=p+x
        d=s*U*V/(2*(x*c-sqrt3*p*s))
        return d*U+G1*U*U+2*d*d*J,d,U,V
    left=2*xi;right=Q(5,2)*xi
    assert point(left)[0].a>A>point(right)[0].b
    for _ in range(71):
        mid=(left+right)/2
        t=point(mid)[0]
        if t.a>A:left=mid
        elif t.b<A:right=mid
        else:raise AssertionError('increase rational precision')
    area,d,U,V=point(I(left,right))
    B=d*V+G2*V*V-2*d*d*J
    L=2*(U*t1/aa+V*t2/bb+d*xi/s)
    assert area.has(A) and B.inside('.578','.585')
    assert left>0 and right<Q('.018') and d.inside('.56','.61')
    assert (aa/U-bb/V-s/d).has(0)
    assert (2*p*d+G1*U*U+G2*V*V-A-B).has(0)
    # Recompose cost via signed volume terms, no arc-length formula.
    r,l,M=aa/U,bb/V,s/d
    I1=U*cs1/2+t1/r
    I2=V*cs2/2+t2/l
    F=d*c/2+xi/(2*M)
    val=r*A+l*B+I1+I2+2*F-d*(aa+bb)
    assert (L-val).has(0)
    return B,L

assert __debug__
lo,u=direct(Q('0.001488125932'))
hi,v=direct(Q('0.001488125934'))
assert u.b<3<v.a and lo.b<hi.a
assert Q('.58253742510')<lo.a<hi.b<Q('.58253742513')
print('scale 10^15; low-angle second area and length bounds',lo.dec(),u.dec())
print('scale 10^15; high-angle second area and length bounds',hi.dec(),v.dec())
print('H=1.748, a=.578: .58253742510 < b_crit < .58253742513')
# Independent quadratic-form check after inserting the two endpoint bounds.
a,b,c,d,e=map(Q,['.95','.5','.021','.0001','2.2'])
f=Q('.2')
A=a-2*d*e*e-Q('.90')
B=b-2*c*f-2*d*f*f-Q('.44')
C=2*c*e+4*d*e*f
assert min(A,B)>0 and 4*A*B>C*C
print('post-substitution form dominates .90 Z + .44 Delta^2 by determinant')
