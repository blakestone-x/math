"""Independent exact stress tests of the inverse affine-fit transfer and
the mixed-kernel hinge coefficient. Use python3 -IB independent.py."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

if not __debug__:
    raise RuntimeError("enable assertions")

@lru_cache(maxsize=None)
def moments(x,y,z,w,h):
    l,r=max(x,-h),min(z,h)
    if l>=r:
        return (F(0),)*3
    b=(w-y)/(z-x)
    a=y-b*x
    p,q,s=(r-l),(r*r-l*l)/2,(r**3-l**3)/3
    return a*p+b*q, a*q+b*s, a*a*p+2*a*b*q+b*b*s

def square(poly,h):
    m=r=n=F(0)
    for (x,y),(z,w) in zip(poly,poly[1:]):
        i,j,k=moments(x,y,z,w,h)
        m+=i
        r+=j
        n+=k
    slope=3*r/(2*h**3)
    assert F(1,2)<=slope<=2
    e=(n-m*m/(2*h)-r*slope)/h**3
    assert e>=0
    return e

def tests():
    levels=[F(1,2**j) for j in range(8)]
    edges=[F(0),F(1,32),F(1,8),F(1,2),F(1)]
    cases=nontrivial=0
    for bits in product((F(1,2),F(2)),repeat=8):
        poly=[(F(0),F(0))]
        for sign,slopes in ((1,bits[:4]),(-1,bits[4:])):
            y=F(0)
            for l,r,d in zip(edges,edges[1:],slopes):
                y+=d*(r-l)
                poly.append((sign*r,sign*y))
        poly.sort()
        inv=[(y,x) for x,y in poly]
        # The graphs are linear outside [-1,1] with the same end slopes.
        # Add those linear continuations so inverse tests extend to [-1,1].
        for p in [poly,inv]:
            if p[0][0]>-1:
                (x,y),(z,w)=p[:2]
                p.insert(0,(F(-1), y+(-1-x)*(w-y)/(z-x)))
            if p[-1][0]<1:
                (x,y),(z,w)=p[-2:]
                p.append((F(1),w+(1-z)*(w-y)/(z-x)))
        a=[square(poly,h) for h in levels]
        b=[square(inv,h) for h in levels]
        for i in range(1,len(levels)):
            assert b[i]<=64*a[i-1] and a[i]<=64*b[i-1]
            cases+=2
            nontrivial+=int(a[i]>0)+int(b[i]>0)
    print("directed inverse beta^2 comparisons",cases,"positive LHS",nontrivial)

def hinge():
    # In the audit, the expectation of the squared Mills ratio at |N(0,1)|
    # becomes integral_1^infty 1/[b(b+1)] db = log 2. Bound independently
    # via the elementary telescoping rational substitution u=1/(1+b)
    # (integral_0^(1/2) du/(1-u)) and the faster atanh(1/3) series.
    n=120
    a=sum(F(1,j*2**j) for j in range(1,n+1))
    b=2*sum(F(1,(2*j+1)*3**(2*j+1)) for j in range(n))
    ua=a+F(1,(n+1)*2**n)
    ub=b+F(9,4*(2*n+1)*3**(2*n+1))
    assert max(a,b)<min(ua,ub)
    assert F(".17328679513998632735430803036454414")<a/4
    assert ua/4<F(".17328679513998632735430803036454415")
    print("unit-Gaussian hinge energy / sigma^2 = log(2)/4: 35-digit enclosure")

tests()
hinge()
print("PASS")
