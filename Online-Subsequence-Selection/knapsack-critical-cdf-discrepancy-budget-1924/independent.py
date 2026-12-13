#!/usr/bin/env python3
"""Exact signed atom stress and discrepancy endpoint checks."""
from fractions import Fraction as F
from itertools import product


def split():
    # Start with F(t)=t^d on [0,1]. Collapse a short interval immediately
    # to the left (-) or right (+) of t to a single atom at t.
    # Include half-integral d via rational square roots of sizes.
    low=high=0
    worst=F(0)
    for e,N,sign,c in product((1,2,3,4,7,8,11),(100,500,10000),(-1,1),(1,2)):
        z=F(1,N)
        t=z*z
        d=F(e,2)
        a0=d/(d+1)
        a=F(1,e+2)
        alpha=e+1
        q0=z-c*z*z if sign<0 else z
        q1=z if sign<0 else z+c*z*z
        base=q0**e
        atom=q1**e-base
        m0=a0*q0**(e+2)
        m1=m0+t*atom
        left=(base-z**e)/z**(e+1)
        right=(base+atom-z**e)/z**(e+1)
        assert left<=0<=right and left<right
        assert (right==0)==(sign<0)
        # Select a rank inside this atom via its unperturbed inverse.
        for j in range(1,10):
            h=q0+F(j,10)*(q1-q0)
            rank=a0*h**(e+2)
            assert m0<rank<m1
            r=1/(a*h)
            S=base+(rank-m0)/t
            E=(S-z**e)/z**(e+1)
            assert left<E<right
            # For s from r to 1/(a*q0), 1/y(v(s))=1/t; beyond this
            # interval the rank is back in the unmodified power tail.
            q=q0/h
            b=h/t-1/h
            T=(h/t)*(1-q**(alpha+1))/(alpha+1)-(1/h)*(1-q**(alpha-1))/(alpha-1)
            assert S==h**e*(1+2*d*h*T)
            diff=abs(E-d*(b+2*T))
            assert diff<=1000*z
            worst=max(worst,diff/z)
            assert r>0 and z>0
            low+=int(E<0)
            high+=int(E>0)
    return low,high,worst<1000


def jitter():
    # A periodic comb with an alternating jitter. Its errors modulo
    # the fixed density occur at one-sided limits, including atoms.
    tests=0
    for p,gamma,k in product((1,2,7),(F(1,2),F(1,3),F(2,9)),(10,100,1000)):
        eps=F(1,k)
        atoms=[(i*p+(1-2*(i%2))*eps,gamma*p) for i in range(-5,6)]
        # Primitive just before and just after each atom.
        values=[]
        for j,(x,mass) in enumerate(atoms):
            w=gamma*p*j-gamma*x
            values.extend([w,w+mass])
        assert max(values)-min(values)==gamma*(p+2*eps)
        # An arbitrarily short half-open interval can see a whole jump,
        # even if its endpoints converge to the same point.
        for i,(x,mass) in enumerate(atoms[1:-1]):
            for step in (eps,eps**2,eps**3):
                actual=sum(m for y,m in atoms if x-step<y<=x)
                assert actual==mass
                assert actual-gamma*step<=gamma*p
                assert actual-gamma*step>=gamma*(p-eps)
                tests+=1
    return tests


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    print("negative / positive split errors, scaled remainder below 1000",split())
    print("shrinking jump intervals",jitter())
    print("Finite rational diagnostics: PASS")
