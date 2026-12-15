#!/usr/bin/env python3
"""Exact standard-library arithmetic for the 3210 proof."""
from fractions import Fraction as F
from itertools import product

D0=F(13,12)
assert F(407,288)**2<2   # sec(pi/8) < 13/12 by squaring
assert D0**2-1<F(1,3)
assert (D0-1)*D0<1
assert D0**2<2*F(7,9)
assert 2*(D0+1)/3<3-D0
assert (D0+1)*(1-2*D0/3)>F(49,100)
assert F(49,100)>F(2,9)
assert F(7,9)>F(25,36)
assert F(5,4)**2*(1-F(3,5)**2)==1
assert (F(49,125)+F(2,9)/F(49,125))/2<F(3,5)
assert 4*F(49,125)*F(4,5)**2>1
assert F(5,4)*(1-F(49,100))<1
assert F(433,500)**2<F(3,4)
assert F(18,25)**2<F(7,9)-F(1,4)
assert F(7,3)/(4*(1+F(433,500))*(F(433,500)+F(18,25)))<F(1,5)
assert 5*D0<3*F(17,10)+1
assert F(17,10)**2<3
assert F(2,9)<F(7,10)
assert 2*(D0-1)<F(2,3)
assert F(1,3)<F(4,9)
print("Exact rational geometry: angular savings, hidden owner, support cap and witness gates PASS")

for j1,j2,path,bare,double in ((2,0,2,2,1),(1,1,2,2,1),(2,1,1,1,2),(2,2,0,0,3)):
    assert path+bare+double==7-j1-j2
low=[]
for j,u,b,i in product(range(2,5),range(3),range(3),range(3)):
    if u+b+i>j-2: continue
    net=3-2*j+b+2*u+i+i*(i-1)//2
    assert net<=-1
    low.append((j,u,b,i,net))
print("Original low-deficit budgets:",len(low),"rows, largest relative bound",max(x[-1] for x in low))

assert 8+12*26>25*24//2
assert 8+12*27>26*25//2
assert len(range(2,23,2))==11
assert 23-1==22 and 24-1==23
assert 2*2*2*3**8==52488
print("Finite palette: at most ten actual lows; 23 edges give eleven even chords; terminal masks PASS")
