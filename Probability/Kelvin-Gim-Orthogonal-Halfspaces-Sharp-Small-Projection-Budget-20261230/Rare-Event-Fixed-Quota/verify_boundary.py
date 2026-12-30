#!/usr/bin/env python3
"""Exact rational checks of scalar boundary optimizer and orthogonal budget collapse."""
from fractions import Fraction as Q
from math import gcd
# Rational points on quarter-circle; exclude endpoint r=1 for denominators.
pts=sorted({(2*Q(i,j)/(1+Q(i,j)**2),(1-Q(i,j)**2)/(1+Q(i,j)**2))
             for j in range(1,17) for i in range(j)})
pairs=gridchecks=tiechecks=onechecks=0
for a,A in pts:
    for b,B in pts:
        pairs+=1
        J= b*b/(2*B*B)
        opt=J if a>=b else (a+b)**2/(2*(A+B)**2)
        def f(l):
            return min((a+l)**2/(2*A*A),max(b-l,0)**2/(2*B*B))
        if a>=b:
            assert f(Q(0))==opt
        else:
            l=(b*A-a*B)/(A+B)
            assert 0<l<=b
            assert (a+l)/A==(b-l)/B
            assert f(l)==opt
            tiechecks+=1
        for k in range(33):
            assert f(Q(k,32))<=opt
            gridchecks+=1
    # b=1: the target is deterministic for any lambda<=1 by appropriate quota choice.
    assert (a+1)**2/(2*A*A)==(1+a)/(2*(1-a))
    onechecks+=1
deriv=degenerate=0
for n in range(1,65):
    for p in range(1,n+1):
        lo=Q(p,n+1); hi=Q(p,n)
        for j in range(33):
            t=lo+(hi-lo)*Q(j,32)
            aa=p-n*t
            f=aa*(1-aa)-n*n*t*(1-t)
            assert f==p*(1-p)+n*t*(2*p-1-n)
            assert f<=0
            deriv+=1
            degenerate+=f==0
print('quarter circle points',len(pts),'ordered pairs',pairs,'grid comparisons',gridchecks,
      'interior ties',tiechecks,'perfect-target formulas',onechecks,
      'orthogonal derivative comparisons',deriv,'zero equalities',degenerate)
