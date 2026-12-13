"""Alternative exact interval check for unmarked common-turn paths.
Independent parameter cos(theta), normalized radius ratios, and
Chebyshev derivative bounds. Python 3 standard library, assertions on.
"""
from fractions import Fraction as F
from math import isqrt
from collections import Counter
assert __debug__

B = 10**18
def sqrt_bounds(lo, hi):
    assert 0 <= lo <= hi
    return I(F(isqrt(int(lo*B*B)),B), F(1+isqrt(int(hi*B*B)),B))

class I:
    def __init__(self,Lo,Hi=None):
        self.lo = F(Lo)
        self.hi = F(Hi) if Hi is not None else self.lo
        assert self.lo <= self.hi

    def __add__(self,y):
        return I(self.lo+y.lo,self.hi+y.hi)

    def __sub__(self,y):
        return I(self.lo-y.hi,self.hi-y.lo)

    def __mul__(self,y):
        assert self.lo>=0 and y.lo>=0
        return I(self.lo*y.lo,self.hi*y.hi)

    def __truediv__(self,y):
        assert self.lo>=0 and y.lo>0
        return I(self.lo/y.hi,self.hi/y.lo)

    def sq(self):
        a,b = self.lo**2,self.hi**2
        return I(min(a,b) if self.lo*self.hi>0 else 0,max(a,b))

    def root(self):
        return sqrt_bounds(self.lo,self.hi)

    def overlaps(self,y):
        return self.lo<=y.hi and y.lo<=self.hi

one,two,four = I(1),I(2),I(4)

def T(x,n):
    # Exact center values of T_j, with |T_j'| <= j^2.
    assert -1<=x.lo<=x.hi<=1
    y=(x.lo+x.hi)/2
    e=(x.hi-x.lo)/2
    a,b=y.numerator,y.denominator
    p,q,r=1,a,b
    out=[one]
    for j in range(1,n+1):
        # Round the bound outward to use short denominators.
        v=F(q,r)
        l=max(-1,v-j*j*e)
        h=min(1,v+j*j*e)
        out.append(I(F((l*B)//1,B), F(-((-h*B)//1),B)))
        p,q,r=q,2*a*q-b*b*p,r*b
    return out

def test(L,w):
    tt = T(w,L-1)
    A=two*(one-tt[L-2])  # 1/rho^2
    if A.hi<=1:
        return 0
    if A.lo<=1:
        return -1
    def radius(c):
        return (A-one)/((A-one+c.sq()).root()+c)
    def C(k):
        q=((one-tt[L-k])/two).root()
        return I(q.lo,min(q.hi,F(1)))
    x,y,z=radius(w),radius(C(1)),radius(C(3))
    if x.lo>=1:
        return 0
    u=(one-x).sq()/A
    if u.hi>=1:
        return -1
    chord=[four*x.sq()*(one-w.sq())/A,
           ((x-y).sq()+two*x*y*(one-C(3)))/A,
           ((x-z).sq()+two*x*z*(one-C(5)))/A]
    steps=[two*(one-v) for v in T(one-u/two,L+9)[1:]]
    possible=[k for k in range(3) if any(chord[k].overlaps(t) for t in steps)]
    if len(possible)>=2:
        return -1
    return 1 if not possible else 2+possible[0]

def main(L):
    # 3.14 < pi < 22/7; cos t is bracketed by 1-t^2/2 and
    # 1-t^2/2+t^4/24, both decreasing here.
    l=1-F(22,7*(L-1))**2/2
    u=F(314,100*(L+1))
    h=1-u*u/2+u**4/24
    stack=[(l,h,0)]
    counts=Counter()
    maxdep=0
    length=F(0)
    while stack:
        a,b,k=stack.pop()
        maxdep=max(maxdep,k)
        testcode=test(L,I(a,b))
        counts[testcode]+=1
        if testcode == -1:
            assert k<64,(a,b,L)
            mid=(a+b)/2
            stack.extend([(a,mid,k+1),(mid,b,k+1)])
        else:
            length+=b-a
    assert length==h-l and counts[-1]+1==sum(counts[j] for j in range(5))
    print(L,*(counts[j] for j in range(-1,5)),maxdep,flush=True)

if __name__=="__main__":
    print("L split outside none type0 type1 type2 depth")
    for L in (6,8,10,12):
        main(L)
