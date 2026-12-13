"""Independent finite analogues of the critical-remainder operator.
Uses a continuous uniform noise kernel and signed discrepancy primitives.
"""
from fractions import Fraction as F
from itertools import product


def integrate(f,a,b,breaks):
    pts=sorted(set([a,b]+[x for x in breaks if a<x<b]))
    result=0
    # Interior-only quadrature, exact up to degree 3.
    for x,y in zip(pts,pts[1:]):
        def at(j):return f(x+(y-x)*F(j,4))
        result+=(y-x)*(2*at(1)-at(2)+2*at(3))/3
    return result


def primitive():
    tests=0
    for gam,gap,mass in product((F(1,2),F(1,3),F(2,3)),(F(1,2),F(1),F(2)),(F(1,3),F(4,5))):
        # On [0,gap] suppress the entire background. Add two unequal atoms.
        P=[F(-1,3),gap/2]
        H=[mass,gam*gap]
        def B(x):
            return sum(h for p,h in zip(P,H) if p<=x)-gam*min(max(x,0),gap)
        def K(x): return max(1-abs(x),0)**2/F(4)
        for i in range(-12,18):
            r=F(i,5)
            def integrand(q): return (1-q)*(B(r+q)-B(r-q))/2
            T=integrate(integrand,F(0),F(1),[abs(y-r) for y in P+[0,gap]])
            lhs=gam/6+T
            rhs=sum(h*K(r-p) for h,p in zip(H,P))+gam*(F(1,6)-integrate(lambda x:K(r-x),F(0),gap,[r-1,r,r+1]))
            assert lhs==rhs>=0
            tests+=1
    print("uniform-noise operator tests with atoms and zero-density intervals:",tests)


def dyadic():
    count=0
    for h in range(1,10):
        ps=[F(1)]
        for _ in range(h): ps=[p*q for p in ps for q in (F(1,4),F(3,4))]
        # A piecewise-linear homeomorphism approximating a singular function.
        grid=[F(i,2**h) for i in range(2**h+1)]
        mass=[F(0)]
        for p in ps:mass.append(mass[-1]+p)
        y=[F(1,2+u) for u in mass]
        assert mass[-1]==1
        for i,p in enumerate(ps):
            assert p>0 and (y[i]-y[i+1])==p*y[i]*y[i+1]
            assert (grid[i+1]-grid[i])==F(1,2**h)
            count+=1
        assert sum(p*p for p in ps)==F(5,8)**h
    print("dyadic singular approximation reciprocal-transport checks:",count)


if __name__=='__main__':
    primitive()
    dyadic()
