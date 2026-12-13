"""Independent binary-root rational checker for the original tiling.
Needs a copy of frozen verify.py in the working directory for its tile data.
Use python3 -IB tiles.py; floating angles are not used.
"""
from fractions import Fraction as F
from math import isqrt
from collections import Counter
import runpy

# Tile data from the original checker only; re-evaluate each leaf independently.
orig=runpy.run_path('verify.py')
B=orig['B']
test=orig['test']
leaves=[]
def collect(*box):
    kind=test(*box)
    if kind:
        leaves.append((kind,[(F(x.l,B),F(x.h,B)) for x in box]))
    return kind
orig['run'].__globals__['test']=collect
orig['run']()

# Exact rational intervals except dyadic outward root enclosure.
class R:
    def __init__(self,x,y=None):
        self.l=F(x);self.h=self.l if y is None else F(y)
        assert self.l<=self.h
    def __add__(x,y):
        z=toR(y);return R(x.l+z.l,x.h+z.h)
    __radd__=__add__
    def __neg__(x): return R(-x.h,-x.l)
    def __sub__(x,y): return x+(-toR(y))
    def __rsub__(x,y): return (-x)+y
    def __mul__(x,y):
        z=toR(y)
        s=(x.l*z.l,x.l*z.h,x.h*z.l,x.h*z.h)
        return R(min(s),max(s))
    __rmul__=__mul__
    def __truediv__(x,y):
        z=toR(y)
        assert z.l>0
        return x*R(1/z.h,1/z.l)
    def __rtruediv__(x,y): return toR(y)/x
    def sq(x):
        s=x.l*x.l,x.h*x.h
        return R(0 if x.l<=0<=x.h else min(s),max(s))
    def rt(x):
        assert x.l>=0
        L=1<<70
        down=lambda z:F(isqrt(z.numerator*L**2//z.denominator),L)
        return R(down(x.l),down(x.h)+F(1,L))
    def co(x):return (1-x.sq()).rt()
def toR(x): return x if isinstance(x,R) else R(x)

def recertify(s,k,x):
    D=s+1; p=s*(s+2); delta=k*p
    if (x.sq()+delta).l>1: return 'x',None
    A=x/(2*D)
    G=(p*(1+k)+x.sq())/(2*D*x)
    C=(delta+x.sq())/(2*x)
    csum=lambda z,w:((1+z.co()*w.co()-z*w)/2).rt()
    r=(1+k)/(2*x*csum(A,G))
    y=p*r
    if (y.sq()+delta).l>1: return 'y',None
    t=(2+s-x.sq()-delta)/(4*D*x*csum(C,G))
    F1=(k/r+y)/2;U=y/(2*D)
    u=F1*U.co()-U*F1.co()
    v=F1.co()*U.co()+F1*U
    n=2*v-s+4*t*(s*t).co()*u-4*s*t.sq()*(D-v)-k*(2+s)
    assert n.l>F(1,5)
    return 'strict',n.l

vol=F(0);rows=Counter(); glb=None
for kind,box in leaves:
    (a,b),(c,d),(e,f)=box
    assert 0<=a<b<=F(54,1000) and 0<=c<d<=1 and F(7,25)<=e<f<=1
    vol+=(b-a)*(d-c)*(f-e)
    r,h=recertify(*(R(x,y) for x,y in box))
    assert (r=='strict') == (kind=='strict')
    rows[r]+=1
    if h is not None: glb=h if glb is None else min(glb,h)
for i,(_,X) in enumerate(leaves):
    for _,Y in leaves[:i]:
        assert any(max(a,c)>=min(b,d) for (a,b),(c,d) in zip(X,Y))
assert vol==F(54,1000)*F(18,25)
print(len(leaves),'nonoverlapping interiors, total volume',vol)
print(sorted(rows.items()),'lower bound floored at 10^-8:',glb*10**8//1)
