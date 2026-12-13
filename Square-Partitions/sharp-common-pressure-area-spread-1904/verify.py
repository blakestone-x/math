#!/usr/bin/env python3
"""Independent finite support and junction checks for the sharp threshold.
All quantities are rational in indicated coordinates. No graph enumeration.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt

H=F(1,2)
def polygon_area(P):
    return sum(a*d-b*c for (a,b),(c,d) in zip(P,P[1:]+P[:1]))/2

def meet(r,s):
    a,b,c=r; d,e,f=s
    return (c*e-b*f)/(a*e-b*d), (a*f-c*d)/(a*e-b*d)

def check_hex():
    total=nondeg=0
    for i in range(11,21):
        x=F(i,20)
        t=x+H
        for j in range(2*i-20+1):
            y=F(j,20)
            for k in range(j+1):
                yp=F(k,20)
                for h in (-yp,F(0),t-yp-y,F(1)):
                    # Coordinates (X,sqrt(3) Y), shoelace area equals b.
                    rows=[(-1,0,t),(-1,-1,2*t),(1,-1,2*(t-yp)),
                          (1,0,h),(1,1,2*(t-y)),(-1,1,2*t)]
                    points=[meet(row,rows[(n+1)%6]) for n,row in enumerate(rows)]
                    if not all(a*X+b*Y<=c for X,Y in points for a,b,c in rows):
                        continue
                    total+=1
                    nondeg+=len(set(points))==6
                    assert h>=-y
                    trap=[(-t,-t),(-y,-2*t+y),(-y,2*t-y),(-t,t)]
                    assert all(a*X+b*Y<=c for X,Y in trap for a,b,c in rows)
                    assert polygon_area(points)>=polygon_area(trap)==(3*t-y)*(t-y)
    return total,nondeg

def exact_bounds():
    # Alternating bounds for Machin's identity.
    def atan(q):
        a=sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(12))
        return a,a+F(1,25*q**25)
    l,u=atan(5); s,t=atan(239)
    pl,pu=16*l-4*t,16*u-4*s
    r=F(isqrt(3*10**30),10**15)
    rl,ru=r,r+F(1,10**15)
    assert pl/6-1/(4*rl)>F(37926,100000)
    assert pu/6-1/(4*ru)<F(37927,100000)
    assert F(9,10)<pl*rl/6<pu*ru/6<1

def identities():
    # Degree <= 2 separately in x,y. Affine in z.
    n=0
    for z in (F(9,10),F(1)):
        w=z-F(1,4)
        b3=lambda x:2*z+F(5,4)-x-x*x
        b4=lambda x,y:z+F(3,2)-x-y-(x-y)**2
        for x,y in product((F(-2),F(1,4),F(3)),repeat=2):
            t=x+H
            assert b3(x)-b4(x,y)==w+y*(y+1-2*x)
            assert (3*t-y)*(t-y)-b4(x,y)==F(9,4)-z+(2*x-2*y+3)*(2*x-y-1)
            n+=1
        means=(6*z,4*z+F(3,4),3*z+1,(9+12*z)/7)
        assert min(a-b for a,b in zip(means,means[1:]))==w
        assert 3*z+1-b3(0)==w
        assert 2*z+F(3,2)-(z+F(7,4))==w
        assert 4*z+F(3,4)-(2*z+F(3,2))>w
        assert b3(H)>F(3,2)+w
        assert F(9,4)-z>w
        a=F(1,6)
        # Petal loses triangle JKA and the 60-degree segment;
        # a 120-degree segment is shaved from each tip.
        assert b3(a)-H-(z-F(3,4))==b4(a,0)
        tip=3*z+1-(2*z-F(3,4))
        assert tip==z+F(7,4)
        for v in (tip,F(8,3)):
            assert b4(a,0)<v<b3(a)
        assert b3(a)-b4(a,0)==w
    return n

def junctions():
    # Coordinates (X, Y/sqrt(3)) in rhombus.
    def d3(P,Q):
        return (P[0]-Q[0])**2+3*(P[1]-Q[1])**2
    left=(F(0),F(0)); right=(F(1),F(0))
    for sign in (-1,1):
        T=(H,sign*F(1,6))
        K=(H,sign*H)
        L=(-H,sign*H); R=(1+H,sign*H)
        assert d3(L,T)==d3(R,T)==F(4,3)
        assert d3(K,L)==d3(K,R)==d3(left,L)==d3(right,R)==1
        assert d3(K,T)==d3(left,T)==d3(right,T)==F(1,3)
    # Coordinates (X/sqrt(3), Y) in the tipped patch.
    def d(P,Q):
        return 3*(P[0]-Q[0])**2+(P[1]-Q[1])**2
    J=(F(2,3),F(0)); K=(F(1),F(0)); I=(F(4,9),F(0))
    assert I[0]<J[0]<K[0]
    for sign in (-1,1):
        O=(H,sign*H); A=(F(1),sign*F(1))
        assert d(K,A)==d(K,O)==d(O,A)==1
        assert d(A,J)==F(4,3) and d(J,K)==d(J,O)==F(1,3)
        assert 3*abs(polygon_area([J,K,A]))==H
    # Joined tip centers at separation 1, in rhombus coordinates.
    for sign in (-1,1):
        assert d3(left,(H,sign*H))==d3(right,(H,sign*H))==1
    assert d3((H,H),(H,-H))==3

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    exact_bounds()
    print("coefficient grid nodes:",identities())
    print("closed support hexagons, six distinct vertices:",*check_hex())
    junctions()
    print("sharp bound, rhombus, petal cuts, joined tip coordinates: PASS")
