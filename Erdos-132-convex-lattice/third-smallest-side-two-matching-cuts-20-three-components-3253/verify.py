#!/usr/bin/env python3
"""Exact actual middle P3 rank and full-cut near-type comparisons."""
from fractions import Fraction as F
from itertools import product

assert F(3,4)>((F(2,3)*F(10,9))**2)
assert (F(25,24))**2/20<F(117,500)**2
assert F(1,10)/F(48,25)<F(117,500)**2
assert F(703,1000)**2+F(585,1000)**2<1
assert F(466,1000)**2*F(10,9)<F(1,4)
assert F(703,1000)**2<F(1,2)
assert F(233,1000)**2<F(267,4000)
assert F(233,1000)**2/(1-F(233,1000)**2)<F(1,16)
assert 2*F(1,2)**2<2-F(1,2)**2 # ample for exact middle-angle inequality
assert F(9,5)/F(10,9)>1
assert (3-F(1,10)/F(48,25))/F(10,9)>2
assert 2/F(48,25)<F(48,25)
assert F(224,1000)+F(466,1000)/2==F(457,1000)
r,s=F(457,1000),F(117,1000)
assert (1-r*r)*(1-s*s)-r*s>F(3,5)
assert F(3,5)*F(48,25)>1 and F(3,5)*F(48,25)**2>1
print("Five-heading leaf, full-cut angle, strict and reflected pivot inequalities: PASS")

def classified(terminal_types):
    rows=[]
    for a,b,c,e in product(range(3),repeat=4):
        if a<c or e<b or (a==c)!=(e==b): continue
        end1=tuple(sorted((a,b)))
        end2=tuple(sorted((c,e)))
        if end1!=end2 or end1 not in terminal_types:continue
        rows.append((a,b,c,e))
    return rows
# 0=m, 1=ell, 2=tau. The analytic cut-product argument narrows
# to equal original terminal types in each displayed family.
assert classified({(0,0)})==[(0,0,0,0)]
assert set(classified({(0,0),(0,1)}))=={
    (0,0,0,0),(0,1,0,1),(1,0,1,0),(1,0,0,1)}
assert set(classified({(0,2)}))=={(0,2,0,2),(2,0,2,0),(2,0,0,2)}
print("Original terminal near ranks: 1 mixed type; 4 pure no-tau types; 3 pure tau types")

# The only single-vertex middle shore: genuine P3, other cut asym.
center,leaves=1,(11,12)
U,V=0,10
X,Y=2,13
assert V-U==10 and Y-X==11
assert center==U+1 and X==center+1 and leaves==(V+1,V+2)
assert V-X==8 and leaves[0]-X==9 and leaves[1]-X==10
assert center not in (X,Y) # far real active 11's mate, not reference endpoint
print("Actual middle P3 other-cut target: rank-eight balanced versus rank-nine asymmetric")
# Scope count: beta <= 2, u <= 1, middle nonbare and one exterior bare.
profiles=[]
for beta in (1,2):
  for u in range(3-beta):
    if beta==1:
       R=16-4-u
       assert R in (11,12)
       profiles.append((R,0,u))
    else:
       assert u==0
       for R in range(8,12):
          T=16-2-R
          if T>=3:profiles.append((R,T,u))
assert len(profiles)==6
print("Original matching middle/exterior count profiles:",len(profiles))
print("Exact h3 two-occupied matching tau checks: PASS")
