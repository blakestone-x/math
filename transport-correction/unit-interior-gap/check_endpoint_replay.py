#!/usr/bin/env python3
"""Independent reverse/binary-search replay of the unit-gap endpoint."""
from fractions import Fraction
from decimal import Decimal,getcontext
R=Fraction; getcontext().prec=50
ncell,grid=512,1_000_000; lbda=R(1)
b=R(77_984_921,50_000_000); a=(2-b)/8; d=1+R(5,2)*b
def strict_upper_sqrt(x):
    lo,hi=0,4*grid
    while lo+1<hi:
        mid=(lo+hi)//2
        if R(mid*mid,grid*grid)>x: hi=mid
        else: lo=mid
    assert R((hi-1)**2,grid*grid)<=x<R(hi*hi,grid*grid)
    return R(hi,grid)
pieces=[]; last=None
for index in range(ncell,0,-1):
    delta=R(index,6*ncell); zz=delta*delta
    envelope=(a+d*zz)/(R(1,4)-zz)**2
    if last is not None: assert envelope<last
    last=envelope
    q=strict_upper_sqrt(envelope); s=strict_upper_sqrt(q*q+lbda)
    pieces.append(lbda/(q+s))
answer=sum(pieces,R(0))/(12*ncell)
final=-R(2_581_853,1_000_000)+answer
assert answer>R(29_170_513,10**9)
assert final>-R(2_552_682_487,10**9)
print("PASS replay: reverse traversal and binary-search square roots")
print("gain:",Decimal(answer.numerator)/Decimal(answer.denominator))
print("endpoint:",Decimal(final.numerator)/Decimal(final.denominator))
