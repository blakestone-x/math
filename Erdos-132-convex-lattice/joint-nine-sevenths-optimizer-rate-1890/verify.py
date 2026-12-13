#!/usr/bin/env python3
"""Exact finite diagnostics for the relative-gap proof (Python 3.9+).
No finite computation is needed for the asymptotic theorem.
"""
from fractions import Fraction as F
from itertools import product


def corners():
    # Set m=1 as a unit of projection error, hence W=R and p=tau here.
    # Parametrize a pair of normals separated by theta via r=tan(theta/2).
    # theta<=2r, sqrt(2)*theta<=3r. Check every vertex of the
    # feasible triangle (P,Q)=(v dot delta,w dot delta) with
    # P<=tau/2, Q<=tau+3rR, h*P+Q>=0 (h is the net coefficient ratio).
    checked = 0
    for den, num in product((1,2,5,100,10**6,10**18), (1,2,3)):
        tau=F(num,den)
        for r,R,h in product((tau/200,tau/100,tau/10,F(1,2),F(3,4)),
                             (1,2,17,1000,10**9),
                             (F(1,4), F(1,2), F(1), F(2), F(4))):
            co,si=(1-r*r)/(1+r*r), 2*r/(1+r*r)
            assert co*co+si*si==1
            Pmax,Qmax=tau/2,tau+3*r*R
            for P,Q in ((Pmax,Qmax),(Pmax,-h*Pmax),(-Qmax/h,Qmax)):
                assert h*P+Q>=0 and P<=Pmax and Q<=Qmax
                dx,dy=P,(Q-co*P)/si
                assert co*dx+si*dy==Q
                assert dx*dx+dy*dy<=(10000*R)**2
                checked+=1
    return checked


def costs():
    # Choose n*tau=(200R)^2, testing the exact scale identities in (5).
    count=0
    for R in (1,2,7,100,10**6):
        for n in ((200*R)**2, (200*R)**2//2, (200*R)**2*10**8):
            tau=F((200*R)**2,n)
            assert 0<tau<=3 and 3*tau/100<tau/16
            assert (F(n,R)+R/tau)**2==(200+F(1,200))**2*n/tau
            assert F(n,R)**2==200**2*n/tau
            count+=1
    return count


def rings():
    # Symbolic parameters for the two-ring formulas, not a test of
    # existence for arbitrary angles. m, r and p are linked exactly.
    count=0
    for q in range(4,404):
        m=F(1,q)
        r=(1-m*m)/2
        p=4*(1-(r+F(1,2))**2)
        assert m*m==p/(2*(r+F(3,2)))
        assert p/m==m*(4-m*m)
        assert (p/m)**2/p==4-m*m
        count+=1
    return count

if __name__=='__main__':
    if not __debug__: raise RuntimeError('enable assertions')
    print('projection-triangle corner checks:',corners())
    print('tile-cost and tilt identities:',costs())
    print('two-ring algebraic identities:',rings())
    print('Finite rational diagnostics only: PASS')
