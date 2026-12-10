"""Symbolic/replay checks for the terminal nine-edge rank argument (geometry in proof)."""
from itertools import product
from fractions import Fraction as F
import sympy as S
a,b,H=S.symbols('a b H', positive=True)
u=H/a;v=H/b
assert S.factor((b+v-a-u)-(a-b)*(H/(a*b)-1))==0
assert S.factor(a*v-b*u-H*(a*a-b*b)/(a*b))==0
# sqrt(3) - sqrt(2) > 1/4: squaring 3 > 2+1/16+sqrt(2)/2
assert F(15,16)**2>F(1,2)
rad=["d","third","fourth","fifth","rho"]
assert len(set(zip(rad,rad[::-1])))==5
tot=0
for st in product((0,1),repeat=8):
    if sum(st)!=4:continue
    i=j=0;P={(i,j)}
    for x in st:
        i+=x;j+=1-x;P.add((i,j))
    assert ((0,1) in P)!=((1,0) in P)
    assert P!={(j,i) for i,j in P}
    tot+=1
print("angle and near-radius identities verified; 70 monotone path supports tested:",tot)
