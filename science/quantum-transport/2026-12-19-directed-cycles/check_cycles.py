"""Exact checks for the four-cycle example and the multi-pair family. Python 3.11+."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled.")


def moments(a,b,l,r):
    return tuple(a*(r**(k+1)-l**(k+1))/(k+1)+b*(r**(k+2)-l**(k+2))/(k+2)
                 for k in (0,1))


def det(x,y):
    return x[0]*y[1]-x[1]*y[0]


def finite():
    a,s = F(7,30),F(7,10)
    X = moments(a,s,-F(1,3),F(0))
    Y = moments(-a,1-s,F(1),F(4,3))
    zlo,zhi = -10-F(1,1500),F(-10)
    W = moments(a,s,zlo,zhi)
    Z = moments(-a,1-s,zlo,zhi)
    assert X == (F(7,180),-F(7,1620)) and Y == (F(7,180),F(5,108))
    assert det(X,Y)>0
    x = -det(W,Y)/det(X,Y)
    y = det(X,W)/det(X,Y)
    assert x==F(5111578507,5125000000) and 0<x<1
    assert y==F(4517058007,5125000000) and 0<y<1
    # For any permutation, each destination's outgoing particle density is
    # own Fermi input less the input on the incident source. At leading order
    # this gives source logit minus destination logit.
    lines = {"H":(F(0),F(0)), "C":(F(0),F(1)),
             "A":(a,s), "B":(-a,1-s)}
    net = {i:[F(0),F(0)] for i in lines}
    for band,left,right,weight in [
        ("HA",-F(1,3),F(0),x),("BC",-F(1,3),F(0),x),
        ("HB",F(1),F(4,3),y),("AC",F(1),F(4,3),y),
        ("HACB",zlo,zhi,F(1))]:
        for src,dst in zip(band,band[1:]+band[0]):
            assert src not in "AB" or dst not in "AB"
            u,v = [p-q for p,q in zip(lines[src],lines[dst])]
            for i,m in enumerate(moments(u,v,left,right)):
                net[dst][i] += weight*m
    assert net["A"]==net["B"]==[0,0]
    assert net["H"]==[-j for j in net["C"]]
    assert net["H"]==[x*u+y*v+w for u,v,w in zip(X,Y,Z)]
    I,D = 1+net["H"][0],F(2,3)+net["H"][1]
    coefficient = F(8,9)*I**3/D**2
    assert F("2.07856867") < coefficient < F("2.07856869")
    print("PASS four-probe rational example",x,y,"coefficient",coefficient)


def family():
    # Directed lower bounds, using monotonicity in s and rho.
    s = F(isqrt(2*10**40),2*10**20)
    rho = 2*s-1
    for m, r, target in [(1,F(1,50),"2.0877"),(2,F(1,50),"2.1084"),
                         (10,F(3,128),"2.1257"),(None,F(3,128),"2.1272995")]:
        factor = 1 if m is None else 1-1/(1+2*m*rho)**2
        lower = 2-12*r*r+8*r**3+2*rho**2*(s+r)**3*factor
        assert lower > F(target)
        print("PASS",2+2*m if m else "supremum over finite", "probes >",target)


if __name__=="__main__":
    finite()
    family()
