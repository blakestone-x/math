#!/usr/bin/env python3
"""Finite diagnostics for the simultaneous square-root deficit.

Python 3.9+, integer and rational arithmetic; apex comparisons in Q(sqrt(3)).
Regular arcs are local and need not close up. The asymptotic proof is separate.
"""
from fractions import Fraction as Q
from itertools import product


def charges():
    total=0
    for q in range(13):
        # i=a-v, j=b-v, k=a-e. The minimum allowed F is worst
        # for all the loss estimates, regardless of the absolute a.
        for i,j,k in product(range(2*q,41),range(2*q,41),range(2*q,31)):
            F=i+j+2*k-6*q
            assert max(2*q,i,j,k)<=F
            d=2*i
            bad=3*d+4*k
            unclean=2*bad+2*d
            failed=5*unclean
            assert unclean<=24*F
            assert 2*failed+(j-i)<=241*F
            total+=1
    return total


def constants():
    # sin x >= x-x^3/6 for all the positive arguments here.
    lower=lambda x:x-x**3/6
    m=Q(1,10000)
    assert 2*lower(Q(55,100))>Q(102,100)
    assert Q(3,2)*m<lower(2*m)
    assert Q(101,100)+2*m<Q(314,300)
    assert Q(14,100)<lower(Q(20,100))
    assert Q(20,100)+Q(27,100)<1
    assert Q(29,100)<lower(Q(36,100))
    assert Q(36,100)+Q(43,100)<1
    assert Q(86,100)**2<Q(3,4)<Q(867,1000)**2
    assert Q(867,1000)+Q(27,100)<Q(115,100)
    assert 1-Q(86,100)**2<Q(52,100)**2
    assert 1-Q(110,100)**2/2>Q(39,100)
    # Derivative estimate for z(s,p/s)^2, s,t in [m,4m].
    assert Q(99,100)**2<1-4*m*m
    assert Q(16+32,4)/Q(198,100)<7  # |g-h|/m^2
    assert Q(16+20,4)/Q(99,100)<10  # |g'-h'|/m
    assert 2*7*10*m*m<Q(1,2)
    # Every admissible interval lies in [-1.01,1.01] and has
    # length >=.92, lower endpoint <=.09, upper endpoint >=-.09.
    assert 202-110==92 and 110-101==9 and 92>2*43
    assert Q(7,202)>Q(1,29)
    assert 4/Q(92,100)<5
    assert 3*4*100*Q(10,7)<1800 and Q(10,7)**2>2
    assert 7*6*29==1218 and 241*4==964
    assert 964<=500*2 and 1219<=500*3
    assert 1840+1800-2000==1640 and 6000+Q(1640,500)<6004
    assert Q(6004,7)+Q(2,3500)<860
    assert 12*Q(3,14)<4
    return "PASS"


def sign(a,b):
    # sign(a + b sqrt(3))
    if b==0:return (a>0)-(a<0)
    if b<0:return -sign(-a,-b)
    return 1 if a>=0 or 3*b*b>a*a else -1


def sub(a,b):
    return a[0]-b[0],a[1]-b[1]


def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]


def apex(a,b):
    # Lower equilateral apex represented by the rational vector pair
    # (u,v) with position u + sqrt(3) v.
    x,y=sub(b,a)
    return ((a[0]+b[0])/2,(a[1]+b[1])/2),(y/2,-x/2)


def step_sign(P,T):
    x=sub(P[0],T[0]); y=sub(P[1],T[1])
    return sign(dot(x,x)+3*dot(y,y)-1,2*dot(x,y))


def arc(d):
    # m=4s/(1+s^2), s=1/d, rationalizes sqrt(4*m^2-m^4).
    m=Q(4*d,d*d+1)
    w=Q(8*d*(d*d-1),(d*d+1)**2)
    p=w*w
    assert p==4*m*m-m**4 and m<Q(1,10000)
    c=(1-p)/(1+p)
    b=2*w/(1+p)
    assert b*b+c*c==1
    turn=lambda x:(c*x[0]+b*x[1],-b*x[0]+c*x[1])
    W=[]
    a=(-w/2,Q(1,2))
    r=(1-m*m)/2
    x=(Q(0),r)
    for i in range(7):
        W.extend((a,x))
        a,x=turn(a),turn(x)
    origin=W[6]
    V=[tuple(t/m for t in sub(y,origin)) for y in W]
    zero=(Q(0),Q(0))
    pure=lambda v:(v,zero)
    ap=[]
    for i,(a,b) in enumerate(zip(V,V[1:])):
        assert step_sign(pure(a),pure(b))==0
        assert abs((b[0]-a[0])-1)<Q(1,1000)
        assert abs(b[1]-a[1])<Q(1,100)
        P=apex(a,b)
        assert step_sign(P,pure(a))==step_sign(P,pure(b))==0
        for j,T in enumerate(ap):
            gap=i-j
            expected=1 if gap>=2 or i%2 else -1
            assert step_sign(P,T)==expected
        ap.append(P)
    return len(ap),len(ap)*(len(ap)-1)//2


if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    print("active-charge parameter profiles:",charges())
    print("trapezoid, projection, counting and closing margins:",constants())
    sizes=[arc(d) for d in (40001,45000,98765,10**6,10**12,10**30,10**60,10**100)]
    print("equilateral apices / exact pair comparisons:",tuple(map(sum,zip(*sizes))))
    print("Finite diagnostics: PASS")
