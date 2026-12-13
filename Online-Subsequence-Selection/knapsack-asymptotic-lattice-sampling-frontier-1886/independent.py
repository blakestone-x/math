#!/usr/bin/env python3
"""Exact continuous-circle analog: uniform (not Gaussian) wrapped increments.
Polynomial integration with rational coefficients and explicit endpoint atoms.
"""
from fractions import Fraction as F


def trial(p,gamma):
    M=gamma*p
    def dist(x):
        t=x%p
        return min(t,p-t)
    def K(x):
        t=dist(x)
        return p-t/2+t*t/(2*p)
    def integral(x,l,r):
        if l<x<r:
            return integral(x,l,x)+integral(x,x,r)
        # K(x-y) is one quadratic here; across its symmetry midpoint
        # the same quadratic formula continues.
        return (r-l)*(K(x-l)+4*K(x-(l+r)/2)+K(x-r))/6
    mean=M*(p-p/12)
    assert mean==gamma*integral(F(0),F(0),p)
    points=[(mean,mean),(M*K(p/2),M*K(0))]
    dual=[]
    tests=0
    for i in range(1,21):
        a=p*i/42
        alpha=2*gamma*a
        V=(p-2*a)/(2*a)
        # Primal: equal endpoint atoms alpha/2 plus gamma dx on [a,p-a].
        # Dual: unit mass at 0 plus dx/(2a) on the same arc.
        assert alpha+gamma*(p-2*a)==M
        assert 1+V==p/(2*a)
        def primal(x):
            return alpha*(K(x-a)+K(x+a))/2+gamma*integral(x,a,p-a)
        def certificate(x):
            return K(x)+integral(x,a,p-a)/(2*a)
        h=mean+2*gamma*a**3/(3*p)
        q=h-gamma*a*a/2
        vmin=certificate(a)
        assert M*vmin==q+V*h
        assert -(2*gamma*a*a/p)/(2*gamma*a*a/p-gamma*a)==1/V
        for x in [p*j/53 for j in range(54)]+[a,p-a,p/2]:
            r=dist(x)
            assert primal(x)==h-gamma*max(0,a*a-r*r)/2
            assert certificate(x)==vmin+max(0,a-r)**2/(4*a)
            tests+=1
        points.append((q,h))
        dual.append((V,M*vmin))
    slopes=0
    for q,h in points:
        for V,b in dual:
            assert q+V*h>=b
            slopes+=1
    return tests,slopes


if __name__=='__main__':
    out=[trial(p,gamma) for p in (F(1,9),F(1),F(13,7),F(10))
         for gamma in (F(1,7),F(1,2),F(8,9))]
    print('uniform-step continuous circles, interior radii:', len(out),20*len(out))
    print('exact primal-dual point tests, supporting inequalities:', *map(sum,zip(*out)))
    print('Finite algebra for a non-Gaussian analogue only: PASS')
