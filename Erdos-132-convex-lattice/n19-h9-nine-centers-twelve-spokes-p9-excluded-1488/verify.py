"""Exact polynomial and rational interval checks; no external modules."""
from fractions import Fraction as Q
from math import comb

# Low coefficient first.
F=(-1,80,-960,4416,-9728,10240,-4096)
P=(0,)*7
for i,f in enumerate(F):
    for j in range(i+1):
        for k in range(7-i):
            q=f*Q(comb(i,j),2**(i-j))*comb(6-i,k)
            P=tuple(x+q if a==j+k else x for a,x in enumerate(P))
assert P==(-1,-6,-7,52,185,146,-49)
print('transformed',*P)
def sign(x):
    a=sum(f*x**i for i,f in enumerate(F))
    assert a
    return (1 if a>0 else -1)

class I:
    def __init__(self,a,b=None):
        self.a=Q(a)
        self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __neg__(self): return I(-self.b,-self.a)
    def __add__(self,y):
        z=i(y);return I(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __sub__(self,y):return self+(-i(y))
    def __rsub__(self,y):return i(y)+(-self)
    def __mul__(self,y):
        z=i(y)
        p=[a*b for a in (self.a,self.b) for b in (z.a,z.b)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,y):
        z=i(y);assert z.a>0
        return self*I(1/z.b,1/z.a)
def i(y):return y if isinstance(y,I) else I(y)
def check(name,x,a,b):
    assert Q(a,1000)<x.a<=x.b<Q(b,1000)
    print(name,a,b)

for a,b,sa,sb in [(61741379,61741380,-1,1),(89979551,89979552,1,-1)]:
    u=I(Q(a,10**8),Q(b,10**8))
    assert sign(u.a)==sa and sign(u.b)==sb
    print('isolation',a,b,sa,sb)
    W,V=8*u-4,4*u-1
    L=u*W*W+2*u*W*V+V*V
    A=4*(1-u)*V*V/L
    B=4*(1-u)*u*W*W/L
    R=A*u*W*W
    if sa<0:
        check('r2',R,408,410)
        check('02',A,748,751)
    else:
        check('r2',R,806,807)
        K=1+2*(1-u)*V*W/L
        check('02',A,87,88)
        check('13',B,119,120)
        check('07',u*W*W+V*V-2*u*K*W*V,193,194)
        check('04',4*u*A,315,316)
        check('15',4*u*B,429,430)
        check('05',V*V+4*u-4*u*K*V,495,496)
        check('06',V*V*A,591,592)
