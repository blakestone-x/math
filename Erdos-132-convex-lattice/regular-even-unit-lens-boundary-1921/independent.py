#!/usr/bin/env python3
"""Exact rational checks on the relaxed one-sector parameter domain."""
from fractions import Fraction as F
from itertools import combinations,product


def circle(u):
    return 2*u/(1+u*u),(1-u*u)/(1+u*u)


def main():
    tested=reachable=triples=0
    for i in range(1,24):
        u=F(i,100)
        b,ab=circle(u)
        # The regular-polygon conditions are not presumed realizable:
        # test all rational parameters satisfying these local inequalities.
        for j in range(30,51):
            a=F(j,100)
            R2=a*a+b*b
            r=ab-a
            if not (0<b<=a<F(1,2)<r and R2>F(1,4)): continue
            assert 2*r*a>R2
            assert 1-8*r*a*b*b/R2<4*a*a
            prev=4*r*r
            for z in range(1,151):
                v=u*(1+F(z,150))
                bt,hp=circle(v)
                t,h=bt-b,hp-a
                if bt*bt*R2>b*b: break
                assert 0<t<b and h>0 and b*h>=a*t
                d2=1-4*b*t
                assert (h+a)**2+(t+b)**2==1
                assert (h+a)**2+(t-b)**2==d2
                assert (r-h)*(2*a+r+h)==t*(2*b+t)
                assert t-(h+r)*bt/hp<0
                bound=(h+r)**2+t*t
                assert bound<prev
                prev=bound
                tested+=1
                if bound<1: continue
                reachable+=1
                assert 4*a*a<d2<1
                actual=4*(h*h+t*t)-(bound-4*b*t)
                assert actual*(2*a+r+h)==2*t*(b*(4*a+r-h)+t*(3*a+r))
                assert 4*(h*h+t*t)>d2
                assert d2<1-4*t*t<1
                for vertices in combinations(product((-h,h),(-t,t)),3):
                    squared=[(x-y)**2+(u0-v0)**2 for (x,u0),(y,v0)
                             in combinations(vertices,2)]
                    assert 4*(h*h+t*t) in squared and 4*h*h in squared
                    assert any(w>d2 and w!=1 for w in squared)
                    triples+=1
    assert 0<reachable<tested and triples==4*reachable
    print("relaxed parameters",tested)
    print("reachable parameters",reachable)
    print("infeasible triples",triples)
    print("Finite rational diagnostics: PASS")


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    main()
