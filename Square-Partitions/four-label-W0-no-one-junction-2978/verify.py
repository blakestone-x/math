#!/usr/bin/env python3
"""The one-junction four-cell endpoint margins, exact rational comparisons."""
from fractions import Fraction as Q
def abox(x):
    s=sum((-1)**i*x**(2*i+1)/(2*i+1) for i in range(12))
    return s,s+x**25/25
l,h=abox(Q(1,5))
u,v=abox(Q(1,239))
p,P=Q('3.141592'),Q('3.141593')
assert p<16*l-4*v<16*h-4*u<P
s,S=Q('1.73205'),Q('1.73206')
b,B=Q('1.41421'),Q('1.41422')
assert s*s<3<S*S and b*b<2<B*B

glo,ghi=p/6+s/4,P/6+S/4
alo,ahi=Q(3,2)-ghi,Q(3,2)-glo
assert 4*alo>2 and ghi<1
assert alo>1/p and ahi<p/4 and 2*ahi<p/2 and 2*alo>P/4
c=(1+2*b)/4
assert (1+2*B)/4<1 and c*c*p*alo>1
assert p*alo>Q('1.3')**2 and 4*alo+Q('1.3')>3
print('W0, mass, corner-shell and individual cap margins: exact')

assert 4*P/9-1/S<Q('.83')
assert 4*p/(3*S)-1>Q(7,5)
Fmax=2*P/9-s/6  # upper bound on F(pi/3)/2
assert Q(3,2)-P/4>Q('.7')
assert p/(2*B)-Fmax>Q('.7')
assert 2*alo-1/p-Fmax>Q('.35')
assert 2*ahi+1/p<s
print('Geometric Y price and fixed-area chart domain: exact')

assert Q(7,5)**2*alo/Q('.83')>1
assert alo-1/p>0
assert 2*alo+Q('.7')+Q('1.3')>3
assert 3*alo-4/p+Q('.7')+2>3
assert alo/Q('.83')>Q('.8')**2
assert (2*alo-P/4)/Q('.83')>Q('.6')**2
assert 1+Q(7,5)*Q('.8')+Q('1.3')>3
assert 1+Q(7,5)*Q('.6')+p/2>3
assert p*(2*alo-P/4)>Q('.95')**2
assert 1+p/2+Q('.95')>3
print('Span and no-span lower-bound endpoints: exact')
