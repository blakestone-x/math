"""Supplement to 2271: exact rational margins and finite allocation checks."""
from fractions import Fraction as F
from itertools import product

D=F("1.37")
W=F(".411")
q=F("1.732")
assert q*q<3<(2*D-1)**2
assert W*W+q*W>D*D-1
assert 1+(1-W)**2+(1-W)>D*D
assert 1-D*D/4>F(".728")**2 and 1-W*W/4>F(".978")**2
assert 2*F(".728")*F(".978")-D*W/2>1
assert (1-q/2)/q<F(".08")
assert 2*W<1 and D*(D-1)<1
print("rational scale, layer and two-sided clearance: OK")
choices=[]
for a in range(10,20):
    for i in range(20-a):
        for e in range(6):
            for j in range(min(6,19-a-i)+1):
                if e+19-a-i+j>=20:
                    choices.append((a,i,e,j))
assert choices==[(10,0,5,6)]
print("forced (active,unsupported,active units,doubles):",choices)
rows=extreme=0
for t in product(range(5),repeat=4):
    if sum(t)!=4: continue
    rows+=1
    leaves=(1+t[0],t[1],t[2],1+t[3])
    siblings=sum(max(0,x-1) for x in leaves)
    assert siblings+9+3+4<=20
    if siblings==4:
        assert t[1]==t[2]==0 and max(t[0],t[3])>0
        extreme+=1
assert (rows,extreme)==(35,5)
print("fan allocations:",rows,"requiring a split terminal and no interior split:",extreme)
