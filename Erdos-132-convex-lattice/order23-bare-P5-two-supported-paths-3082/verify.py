from fractions import Fraction as F
from itertools import combinations, permutations
dmax=F(13,12); wmax=F(12,125)
assert (2+F(141,100))/4>1/dmax**2 and F(141,100)**2<2
assert wmax**2+F(12,7)*wmax>F(25,144)
assert 120*wmax**2<1+F(12,7)*wmax and F(12,7)**2<3
assert 8*wmax<F(12,7)
G=[(0,1),(1,2),(2,3),(3,4),(5,6),(7,8)]
for k in range(3):
    for missing in combinations(range(9),k):
        E=[e for e in G if all(v not in missing for v in e)]
        ends=set().union(*(set(e) for e in E))
        if len(ends)<=4:
            assert (5,6) in E and (7,8) in E and len(ends)==4
assert [p for p in permutations((10,11)) if all(y-x>=10 for x,y in enumerate(p))]==[(10,11)]
print("scale: D<13/12, w<12/125, D/w>11 and 6w<2sqrt(p)")
print("two bare edges are the sole possible matched diameter edges on four seats")
print("forced partner seats: 0 to 10, 1 to 11")
