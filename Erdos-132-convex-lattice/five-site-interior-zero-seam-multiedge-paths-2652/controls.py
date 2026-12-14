from fractions import Fraction as F
from itertools import combinations
from math import isqrt

Q=10**12


def I(x):
    return x if isinstance(x,tuple) else (F(x),F(x))


def add(a,b):
    al,ar=I(a);bl,br=I(b)
    return al+bl,ar+br


def neg(a):
    l,r=I(a)
    return -r,-l


def sub(a,b):
    return add(a,neg(b))


def mul(a,b):
    al,ar=I(a);bl,br=I(b)
    z=(al*bl,al*br,ar*bl,ar*br)
    return min(z),max(z)


def square(a):
    l,r=I(a)
    return (0 if l<=0<=r else min(l*l,r*r),max(l*l,r*r))


def root(a):
    def exact_r(x):
        v=x*Q*Q;k=isqrt(v.numerator//v.denominator)
        return F(k,Q),F(k+1,Q)
    l,r=I(a)
    assert l>=0
    return exact_r(l)[0],exact_r(r)[1]


def za(a,b):
    return tuple(add(x,y)for x,y in zip(a,b))


def zs(a,b):
    return tuple(sub(x,y)for x,y in zip(a,b))


def zm(a,v):
    return tuple(mul(x,v)for x in a)


def sqdist(a,b):
    x,y=zs(a,b)
    return add(square(x),square(y))


def det(a,b,c):
    x,y=zs(b,a);v,w=zs(c,a)
    return sub(mul(x,w),mul(y,v))


def unit(x):
    return (1-x*x)/(1+x*x),2*x/(1+x*x)


def control():
    U,V=unit(F(1,200)),unit(F(1,10))
    co,si=U[0]*V[0]-U[1]*V[1],U[0]*V[1]+U[1]*V[0]
    D2=1/(1-8*U[1]*V[1]*co)
    D=root(D2)
    k=mul(D,2*V[1])
    f=root(sub(1,mul(F(1,4),square(k))))
    X0=zm((si,co),k)
    X1=zm((U[0],-U[1]),D)
    X2=(0,0)
    X3=(X1[0],neg(X1[1]))
    X4=(X0[0],neg(X0[1]))
    Y=za(zm(X0,F(1,2)),zm((co,-si),f))
    X=[X0,X1,X2,X3,X4,Y]
    order=(2,4,1,3,0)
    for i,j,k in combinations(order,3):
        assert det(X[i],X[j],X[k])[0]>0
    assert D[0]>1 and D[1]<F(126,125)
    Dpairs={(0,1),(1,2),(2,3),(3,4)}
    units={(0,3),(1,4),(0,5),(2,5)}
    a,b=F(9933,10000),F(9935,10000)
    g,h=F(79,10000),F(81,10000)
    lows=0
    for i,j in combinations(range(6),2):
        p=sqdist(X[i],X[j]);e=(i,j)
        if e in Dpairs:
            assert p[0]<=D2<=p[1]   # exact identity is established symbolically in theorem
        elif e in units:
            assert p[0]<=1<=p[1]
        else:
            lows+=1
            assert g*g<p[0]
            if e==(4,5):
                assert a*a<p[0]<=p[1]<b*b
            else:
                assert p[1]<F(99,100)**2
            if e==(1,5):
                assert p[1]<h*h
            else:
                assert p[0]>h*h
    assert lows==7
    assert (1-b*b)>F(139,200)*(D2-1)
    assert (1-a*a)/g+h<F(17,10) and F(17,10)**2<3
    print("Exact six-site control: P5 with one selected seam, 4 diameters, 4 units, 7 lows.")
    print("Only YX4 is third-rank d, with 0.9933<d<0.9935 and 0.0079<m<0.0081.")
    print("10 strict ordered active triples; original low ratio <17/10, but delta>139p/200.")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    control()
