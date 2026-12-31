from math import comb
from itertools import combinations,product
classes={1:0,145:0,187:6,73:8,7:6}
for n in range(1,12000,6):
    lam=2*comb(n,2)//3
    residue=(comb(n,4)-lam)%5
    assert residue==[0,0,1,3,2][n%5]
    assert (comb(n,2)%24==0)==(n%48==1)
    assert comb(n-1,3)%4==0
    if n%240 in classes:
        d=classes[n%240]
        admissible=[k for k in range(20) if k%5==residue and k not in (1,2,3) and (k!=0 or n%48==1)]
        assert min(admissible)==d
        correction={187:9,73:12,7:-21,1:0,145:0}[n%240]
        assert (comb(n,2)+correction)%24==0
hole=set(range(7))
pack=[hole-{i,i+1} for i in (0,2,4)]
covered=[tuple(x) for b in pack for x in combinations(sorted(b),4)]
assert len(set(covered))==15
L=set(combinations(range(7),4))-set(covered)
assert len(L)==20
for s in (1,2,3):
    for A in combinations(range(7),s):
        assert sum(set(A)<=set(e) for e in L)%(5-s)==comb(7-s,4-s)%(5-s)
cross=set(tuple(sorted(x)) for x in product(*[(2*i,2*i+1) for i in range(4)]))
assert len(cross)==16
for s,expected in ((1,8),(2,4),(3,2)):
    for A in combinations(range(8),s):
        d=sum(set(A)<=set(e) for e in cross)
        assert d==(expected if len({a//2 for a in A})==s else 0)
print("PASS: 2000 orders, 40 mod240 classes, five progressions; hole and cross-polytope direct incidence counts")
