#!/usr/bin/env python3
"""Exact scalar/Fourier floors and integer convex allocation in the quarter-pocket q=2 case."""
from fractions import Fraction as F
from itertools import combinations_with_replacement as multi
from math import isqrt

def atan(x,n):
    return sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
PI0=F("3.141592653589");PI1=F("3.141592653590")
assert PI0 < 16*atan(F(1,5),12)-4*atan(F(1,239),11)
assert PI1 > 16*atan(F(1,5),11)-4*atan(F(1,239),12)
D=10**9
def rootlow(x):
    z=x*D*D
    return isqrt(z.numerator//z.denominator)
def rootupper(x):return rootlow(x)+1
p0,p1=rootlow(PI0/10),rootupper(PI1/10)
o0,o1=rootlow(PI0/5),rootupper(PI1/5)
s3=rootlow(F(3))
# U is twice the exact rational competitor ceiling, on the same scale.
U=8459412000
gap=F(U-9*p0-4*o0,D)
assert gap>0
J=2*PI0/3-2
K=F(433,50)
C=1400000
caps=[]
for title,ncopy,a,b in [('owner',4,p0,p1),('one wall',2,o0,o1),
                        ('filled exterior',4,o0,o1),('interior',1,2*p0,2*p1)]:
    t=ncopy*J/(K*ncopy*(F(b,D)+gap)+2*PI1)
    c=F(a,D)*(t/4-t*t/2)
    assert 0<8*t<2 and c>F(C,D)
    caps.append((title,(c*D).numerator//(c*D).denominator))
print("Fourier slope floors over 10^9:",caps)
peak=-1;hit=None;words=0;feasible=0
for inn in multi(range(9),2):
    if sum(inn)>11:continue
    for own in multi(range(1,8),3):
      for ordinary in multi(range(1,8),3):
        b=27-sum(inn)-sum(own)-sum(ordinary)
        if not 1<=b<=7:continue
        words+=1
        V=[p0+C*j for j in own]+[o0+C*j for j in ordinary]
        V+=[p0+o0+C*b]+[2*p0+C*j for j in inn]
        slack=U-p0-sum(V)
        if slack<0:continue
        feasible+=1
        for j in range(len(V)):
            Y=V.copy();Y[j]+=slack
            z=2*(p1*p1+sum(y*y for y in Y))-(Y[6]+p0)**2
            if z>peak:
                peak=z;hit=(own,ordinary,b,inn,j)
print("degree profiles",words,"nonempty",feasible)
print("maximizing profiles and slack vertex:",hit)
print("maximum of doubled upper numerator",peak,"over",D*D)
print("strict contradicted virial floor",F(18,5)*F(s3,D))
assert words==55320 and feasible==words and hit is not None
assert F(peak,2*D*D)<F("6.2323")<F("6.2353")<F(18*s3,5*D)
print("PASS quarter-pocket q=2")
