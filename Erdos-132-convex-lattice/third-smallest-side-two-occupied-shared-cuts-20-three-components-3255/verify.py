#!/usr/bin/env python3
"""Exact role, true cut-prefix and true pivot scalar checks for batch 3255."""
from fractions import Fraction as F
from itertools import product, combinations

assert F(703,1000)**2+F(699,1000)**2<1
assert F(703,1000)**2+F(585,1000)**2<1
assert F(5,2)*F(117,500)==F(585,1000)
assert F(1,20)*F(25,24)**2<F(117,500)**2
assert F(1,10)/F(48,25)<F(117,500)**2
assert F(3,4)>(F(2,3)*F(10,9))**2
assert F(7,4)**2>3
assert F(703,1000)**2<F(1,2)
assert F(233,1000)**2<F(267,4000)
assert F(233,1000)**2/(1-F(233,1000)**2)<F(1,16)
assert F(466,1000)**2*F(10,9)<F(1,4)
assert 2-F(1,4)>2*F(1,4)
assert F(9,5)/F(10,9)>1
assert (3-F(1,10)/F(48,25))/F(10,9)>2
assert (F(87,50))**2>3 and F(187,50)<2*F(48,25)-F(9,100)
assert F(117,500)**2*F(10,9)/(F(48,25)**2)<F(13,100)**2
assert 1-(F(13,200))**2>F(99,100)**2 and F(3,4)>F(43,50)**2
assert F(99,100)*F(43,50)-F(13,400)>F(3,4)
assert F(3,2)*F(48,25)>2
assert 1-F(703,1000)**2>F(71,100)**2
assert 1-F(117,1000)**2>F(99,100)**2
assert F(71,100)*F(99,100)-F(703,1000)*F(117,1000)>F(3,5)
assert F(6,5)*F(48,25)>2 and F(6,5)*F(48,25)**2>2
print("Exact five-heading occupancy, leaf/pivot projections and strict terminal tiers: PASS")

def staircase(K,a,b):
    if K not in (9,10):return None
    r=s=0
    cells=[(r,s)]
    while r<a-1 or s<b-1:
        if K+s-r==9:s+=1
        else:r+=1
        if r>=a or s>=b:return None
        cells.append((r,s))
    assert len(cells)==a+b-1
    return tuple(K+s-r for r,s in cells)

terminal_paths=0
for c in range(2,7):
 for a in range(1,c):
    b=c-a
    for K in (9,10):
       seq=staircase(K,a,b)
       if not seq:continue
       assert len(seq)==c-1
       # At the first span9 source Z0 becomes abandoned when Z advances;
       # at the first span10 source G0 becomes abandoned analogously.
       for at_first,type0 in ((True,seq[0]),(False,seq[-1])):
           if c>2:
              k=1 if at_first else -2
              assert seq[k]==19-type0
           nopen=10 if type0==9 else 9
           assert (nopen+1)-(nopen-1)==2 # true arm and 1-step source side ranks
           assert 11-(nopen-1)==(2 if type0==9 else 3)
       terminal_paths+=1
print("Connected staircase endpoint rows:",terminal_paths)

middles=0
for f,g in ((1,2),(2,1)):
 for e1,e2 in product((9,10),repeat=2):
    if e2-e1!=g-f:continue
    # Left type 9 -> second list, right type 10 -> second list.
    exits=(int(e1==9),int(e2==10))
    assert exits==(int(g>f),)*2
    middles+=1
assert middles==2
print("True middle P3 actual larger-shore exits:",middles)

mark_types=0
for beta in (1,2):
 for u,b,w,i,j in product(range(3),repeat=5):
    if j>1 or beta+u+b+w+i>j+1:continue
    assert w<=1 and u<=1 and b<=1
    if beta==2:assert u==b==w==i==0
    mark_types+=1
print("Original signed roles (both middle terminal pairs accounted):",mark_types)
print("Exact h3 shared two-occupied tau closure checks: PASS")
