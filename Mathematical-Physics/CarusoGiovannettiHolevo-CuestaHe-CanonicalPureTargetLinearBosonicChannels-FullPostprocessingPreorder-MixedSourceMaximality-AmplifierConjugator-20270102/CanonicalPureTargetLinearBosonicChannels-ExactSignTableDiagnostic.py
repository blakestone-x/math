#!/usr/bin/env python3
"""Exact signed-defect and canonical comparison table checks (rational intensity)."""
from fractions import Fraction as F
from itertools import product
kinds={
'L':[(0,F(1,7)),(0,F(1,3)),(0,F(1,2)),(0,F(3,5)),(0,F(9,10))],
'A':[(0,F(11,10)),(0,F(3,2)),(0,F(2)),(0,F(8,3)),(0,F(9))],
'C':[(1,F(1,7)),(1,F(1,2)),(1,F(2)),(1,F(4))],
}
def sig(x):return 1 if x>0 else -1 if x<0 else 0
def gains(src,dst):
    p1,c1=src;p2,c2=dst
    ep1=(-1)**p1;ep2=(-1)**p2; epK=ep1*ep2
    k2=c2/c1
    d1=1-ep1*c1;d2=1-ep2*c2;dK=1-epK*k2
    assert d1*epK*k2+dK==d2
    if not dK:
        assert ep1==ep2 and c1==c2 and d1==d2
        return 'same',F(1),F(0)
    a2=abs(d1)*k2/abs(d2); b2=abs(dK)/abs(d2)
    sA=sig(d1)*epK*sig(d2); sB=sig(dK)*sig(d2)
    assert sA*a2+sB*b2==1
    assert a2>0 and b2>0
    if sA==sB==1:
        assert 0<a2<1 and 0<b2<1
        return 'passive',a2,b2
    assert (sA,sB) in [(1,-1),(-1,1)]
    return 'active',a2,b2
def expected(s,t,src,dst):
    if src==dst:return 'same'
    c1=src[1];c2=dst[1]
    yes=(s==t=='L' and c2<c1) or (s==t=='A' and c2>c1) or (s==t=='C' and c2<c1) or s=='A' and t=='C'
    return 'passive' if yes else 'active'
count=0
for s,t in product(kinds,repeat=2):
    for x,y in product(kinds[s],kinds[t]):
        res,a,b=gains(x,y)
        assert res==expected(s,t,x,y)
        count+=1
def complement(s,x):
    p,c=x
    if s=='L':return 'L',(0,1-c)
    if s=='A':return 'C',(1,c-1)
    return 'A',(0,1+c)
checks=0
for s in kinds:
    for x in kinds[s]:
        t,y=complement(s,x)
        assert complement(t,y)==(s,x)
        res,a,b=gains(x,y)
        rev,ar,br=gains(y,x)
        if s=='L':
            c=x[1]
            assert res==('same' if c==F(1,2) else 'passive' if c>F(1,2) else 'active')
            assert rev==('same' if c==F(1,2) else 'passive' if c<F(1,2) else 'active')
            if c>F(1,2):assert a==((1-c)/c)**2
            if c<F(1,2):assert ar==(c/(1-c))**2
        elif s=='A':
            assert res=='passive' and rev=='active'
            assert a==((x[1]-1)/x[1])**2
        else:
            assert res=='active' and rev=='passive'
            assert ar==(x[1]/(1+x[1]))**2
        checks+=1
print("PASS",count,"signed canonical comparison cases and",checks,"complement cases")
