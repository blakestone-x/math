"""Independent numerical checks on polygons without twelvefold symmetry.
Only gap.py is needed for the new inequalities.
"""
from math import atan2,cos,fsum,pi,sin,sqrt
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
                      "FourierZeros-RotationalSymmetry-20270101"))
from examples import test

def moments(t,shift):
    # At the seven simple roots on the unit circle of
    # exp(i shift) z^6 (t+z)/(1+tz) = 1 the reciprocal angular
    # derivatives give positive masses. Check all needed moments directly.
    measure=[]
    for j in range(1,8):
        a,b=0.,2*pi
        for _ in range(61):
            x=(a+b)/2
            if 7*x-2*atan2(t*sin(x),1+t*cos(x))+shift<2*pi*j:a=x
            else:b=x
        x=(a+b)/2
        w=1/(6+(1-t*t)/(1+2*t*cos(x)+t*t))
        measure.append((x,w))
    assert abs(sum(w for x,w in measure)-1)<1e-11
    def moment(j):
        return sum(w*complex(cos(j*x),sin(j*x)) for x,w in measure)
    assert max(abs(moment(j)) for j in range(1,6))<1e-11
    assert abs(abs(moment(6))-t)<1e-11
    return measure

def polygon(measure):
    v=[]
    for psi,w in measure:
        g=sum(t*abs(sin((psi-x)/2)) for x,t in measure)
        v.append((cos(psi/2)/g,sin(psi/2)/g))
    v=v+[(-x,-y) for x,y in v]
    area=fsum(x*d-y*c for (x,y),(c,d) in zip(v,v[1:]+v[:1]))/2
    scale=sqrt(pi/area)
    return [(x*scale,y*scale) for x,y in v]

if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    for t in (0,.01,.05,.10,.25,.5,.75,.90,.95,.98,.99,.999,.9999):
        values=[]
        for j in range(10):
            mu=moments(t,(j+.25)*pi/5)
            v=polygon(mu)
            value=fsum(w*test(v,psi/2+pi/12+i*pi/6)/6 for psi,w in mu for i in range(6))
            values.append(-value/(1-t*t))
        assert min(values)>4e-8
        print("t",t,"smallest normalized gain",min(values))
