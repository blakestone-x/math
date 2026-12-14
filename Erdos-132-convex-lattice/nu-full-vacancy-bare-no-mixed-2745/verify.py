#!/usr/bin/env python3
"""Exact rational scalar checks and actual adjacent ν / vacancy fixture for 2745."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt


def cos_lo(x):
    return 1-x*x/2+x**4/24-x**6/720


def cos_hi(x):
    return 1-x*x/2+x**4/24


def sin_lo(x):
    return x-x**3/6


def sin_lo7(x):
    return x-x**3/6+x**5/120-x**7/5040


def scalars():
    # Far intersection rejection, bearing order, directed compact angle bounds.
    assert cos_lo(F(95,100))**2 > F(1,3)
    assert cos_lo(F(67,100)) > F(78,100)
    assert sin_lo(F(62,100))**2 > F(1,3)
    assert cos_lo(F(130,100)) > F(26,100)
    assert sin_lo7(F(92,100)) > F(78,100)
    assert sin_lo(F(49,100)) > F(47,100)
    assert 1-F(46,100)**2/6 > F(96,100)
    assert 3*1081**2 > (F(72,100)*2600)**2
    assert F(96,100)*F(47,100)*F(72,100) > F(27,100)
    assert 2*46 < 54*F(173,100)  # D / (2(D+1)) < .27 using sqrt3>1.73
    # Increasing denominator in the sine endpoint formula.
    assert 2+F(5,3) == F(11,3) and F(8,3) < F(5,3)**2
    # Endpoints of the concave check; p maximum 1/3.
    p=F(1,3)
    small=F(25,27)
    Hlo=small-(1+small*p)**2/(4*(1+p))
    Hhi=F(27,100)-(p+F(27,100))**2/(4*(1+p))
    assert Hlo>F(3,5) and Hhi>F(1,5)
    assert F(1,4)+small*p/2 < F(405,1000) and p/4+F(135,1000)<F(219,1000)
    assert (F(6,11)**2)*Hlo > (F(1,4)+small*p/2)**2
    assert (F(6,11)**2)*Hhi > (p/4+F(135,1000))**2
    print('directed angle, denominator and two concavity endpoint inequalities pass')


def mul(a,b):
    x=[u*v for u in a for v in b]
    return min(x),max(x)


def sub(a,b):
    return a[0]-b[1],a[1]-b[0]


def plus(a,b):
    return a[0]+b[0],a[1]+b[1]


def sq(a):
    lo,hi=mul(a,a)
    # The product hull encloses the square; using zero removes spurious negative lower values.
    return max(F(0),lo),hi


def I(x):
    return F(x),F(x)


def fixture():
    # Store coordinates multiplied by D. Distances squared are divided by exact D^2.
    D2=F(29,25); d=F(23,25); p=D2-1; delta=1-d*d
    assert D2<F(27,25)**2 and p*2/3<delta<p
    raw={'U':(0,0),'V':(D2,0),'A':(F(196,625),F(-322,625)),
         'T':(F(4,25),F(2,5)),'P':(F(3,25),F(-7,25))}
    for u,v in [('A','B'),('T','W'),('P','Q')]:
        a,b=raw[u]; raw[v]=(D2-a,-b)
    pt={k:tuple(map(I,z)) for k,z in raw.items()}
    scale=10**14
    lo=isqrt(6*scale**2)
    sqrt6=(F(lo,scale),F(lo+1,scale))
    ax,ay=raw['T']
    pt['J']=(plus(I(ax/2),mul(sqrt6,I(ay))),sub(I(ay/2),mul(sqrt6,I(ax))))
    def dr(a,b):
        x,y=pt[a],pt[b]
        return mul(plus(sq(sub(x[0],y[0])),sq(sub(x[1],y[1]))),I(1/D2))
    key=lambda *args: ''.join(sorted(args))
    diam={key(a,b) for a,b in [('U','V'),('A','B'),('T','W')]}
    unit={key(a,b) for a,b in [('T','V'),('W','U'),('P','Q'),('P','V'),('P','B'),
                               ('Q','U'),('Q','A'),('J','U'),('J','T')]}
    thirds={key('A','V'),key('B','U')}
    for a,b in combinations(pt,2):
        k=key(a,b)
        z=dr(a,b)
        if k in diam:
            assert z==(D2,D2)
        elif k in unit:
            if 'J' in k:
                # Exact: J=T/2+sqrt(6)*quarter_turn(T)
                # so its squared distance to either endpoint is |T|^2*(1/4+6)=1.
                assert (ax*ax+ay*ay)/D2*(F(1,4)+6)==1 and z[0]<1<z[1]
            else:
                assert z==(1,1)
        elif k in thirds:
            assert z==(d*d,d*d)
        else:
            assert 0<z[0]<=z[1]<d*d, (k,z)
    outer='UPAWVQBT'
    for a,b,c in zip(outer,outer[1:]+outer[:1],outer[2:]+outer[:2]):
        X,Y,Z=raw[a],raw[b],raw[c]
        assert (Y[0]-X[0])*(Z[1]-Y[1])-(Y[1]-X[1])*(Z[0]-Y[0])>0
    print('nine actual sites: three bare diameters, ν=P-Q, full vacant U-T/V-W, selected J')
    print('exact mixed exits JP and QT strictly below d; arms and both d legs genuine')


if __name__=='__main__':
    scalars()
    fixture()
