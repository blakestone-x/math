"""Independent endpoint proof diagnostic: integer relaxation for BOTH
floor and ceiling of A angles in degrees. The B grid is integral; a distance
of exactly 30 remains 30, and a distance >=sigma>73 maps to one >=73.
Each own A separation is exactly alpha in (33,34) or >=60, so the rounded
separations are 33,34 or >=60. Distinct rays remain distinct. If all rounded
configurations consist of midpoint residues, then both roundings of each
real ray do, and hence every original angle is that exact midpoint.
"""
from itertools import combinations
from collections import Counter
def gap(x,y): return min((x-y)%360,(y-x)%360)
def compatible(x,y):
    k=gap(x,y)
    return k in (33,34) or k>=60
masks=Counter()
def search(B,chosen,left):
    if len(chosen)+len(left)+len(B)<10: return
    if len(chosen)+len(B)>=10:
        assert all(x%60==30 for x in chosen)
        masks[(len(B),len(chosen))]+=1
    for idx,x in enumerate(left):
        search(B,chosen+[x],[y for y in left[idx+1:] if compatible(x,y)])
for b in (3,4,5,6):
    for B in combinations(range(0,360,60),b):
        if sum(gap(x,y)==60 for x,y in combinations(B,2))<2:continue
        G=[i for i in range(360) if all(gap(i,j)==30 or gap(i,j)>=73 for j in B)]
        search(B,[],G)
print('surviving rounded B,A patterns',sorted(masks.items()))
# Sample every angular cell boundary and its interior by half-degrees:
# far incidence changes only at an offset +/-120 of a midpoint.
for a in (4,5,6):
    for A in combinations(range(30,360,60),a):
        void=[i for i in range(720)
              if all(min((i-2*x)%720,(2*x-i)%720)<240 for x in A)]
        if a>=5:assert not void
        if void:
            assert len(void)==119 and sum((i+1)%720 not in void for i in void)==1
print('far-arc open cells PASS')
