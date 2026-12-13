#!/usr/bin/env python3
"""Exact analogue tests for the strict positive-kernel and fixed-width surgery.
The integer-grid kernel has the same Gaussian-times-Laplace structure,
but is NOT the continuous Gaussian kernel of the theorem.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


@lru_cache(None)
def K(x):
    x=abs(x)
    return sum(F(w,2**(x*x+k*x)) for k,w in ((1,2),(2,3),(3,1)))/6


def rigidity():
    tests=equal=0
    for r in range(1,21):
        for a,x in product(range(2*r+1),range(-15,16)):
            b=2*r-a
            lhs=(b*K(x-a)+a*K(x+b))*K(0)
            rhs=2*r*K(x)*K(r)
            assert lhs>=rhs
            assert (lhs==rhs)==(x==0 and a==b)
            tests+=1
            equal+=int(lhs==rhs)
    return tests,equal


def surgery():
    # Input support is truncated, so this tests finite center patches
    # and both sampled caps only on the finite grid under inspection.
    tests=peaks=0
    for period,phase in product((2,3,5),(0,1)):
        mu={j:1+F((j+phase)%period,2*period) for j in range(-35,36)}
        def potential(nu,x):
            return sum(w*K(t-x) for t,w in nu.items())
        pre={x:potential(mu,x) for x in range(-23,24)}
        assert max(pre.values())<3
        for radius,L,U in ((1,3,3),(1,3,5),(2,4,6)):
            assert K(radius)*U<K(0)*L
            x0=7
            J=16
            outside={t:w for t,w in mu.items() if abs(t)>J}
            for value in (L,U):
                h=(value-potential(outside,0))/K(0)
                assert 0<h<value/K(0)
                for sign in (-1,1):
                    assert sum(w for t,w in mu.items() if 0<=sign*t<=x0)>=h
                patch={**outside,0:h}
                post={x:potential(patch,x) for x in pre}
                assert post[0]==max(post.values())==value
                peaks+=1
                for x in pre:
                    if abs(x)>=x0: assert post[x]<=pre[x]
                    if abs(x)>=radius: assert post[x]<L
                    if 1<=abs(x)<=x0:
                        assert post[x]<post[x-(1 if x>0 else -1)]
                    tests+=1
    return tests,peaks


def drift():
    # Cell widths whose error changes sign but cumulative drift diverges.
    # x is a translated window location and y a physical coordinate.
    count=0
    for n in (10,20,40,80):
        widths={i:1+F(2+3*(-1)**i,4*i) for i in range(n,2*n+1)}
        cells={n:F(0)}
        for i,w in widths.items():
            cells[i+1]=cells[i]+w
        for phase in (F(0),F(2,7),F(1,2),F(11,12)):
            for i in range(n+3,2*n-2):
                x=cells[i]+phase*widths[i]
                for k,atom in product(range(-3,4),(F(0),F(1,4),F(8,9))):
                    y=cells[i+k]+atom*widths[i+k]
                    # Explicit interior and endpoint displacement estimate.
                    assert abs((y-x)-(k+atom-phase))<=F(5,4*n)*(abs(k)+2)
                    count+=1
    return count


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    print("strict kernel tests / equalities",rigidity())
    print("surgery caps / peaks",surgery())
    print("straightened local offsets",drift())
    print("Finite analogue diagnostics: PASS")
