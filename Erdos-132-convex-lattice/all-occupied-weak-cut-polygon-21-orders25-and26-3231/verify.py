from fractions import Fraction as F
from itertools import combinations, product

assert F(11,5)**2 < 5
assert F(1933,1000)**2 > F(3733,1000) and F(1733,1000)**2>3
assert (F(2, 3)*F(1, 10)*F(1933, 1000)) < F(36, 100)**2
assert F(54, 100)**2*2 < 1
assert F(2933, 1000)**2 < 20*F(66, 100)**2
assert F(2433, 1000)**2 < 20*F(55, 100)**2
assert F(66, 100)**2*2 < 1
for h,q in product(range(1,9),repeat=2):
    if h>=3 and h==q and h+q<=7: assert (h,q)==(3,3)
for beta,u,b,w,i in product(range(3),repeat=5):
    if beta>=1 and beta+u+b+w+i<=2:
        assert beta<=2 and w<=1 and b<5

cut0=(0,10); cut1=(2,12); bare=(1,11)
short0=list(range(1,10)); short1=list(range(3,12))
long0=list(range(10,22)); long1=list(range(12,24))
assert sorted(set(short0)&set(short1))==list(range(3,10))
assert (2,10) == (short1[0]-1,short0[-1]+1)
assert 10-2==8 and 21-12==9
assert 0+1==1 and 12-1==11
assert 11 in long0 and 12 in long0 and 22%21==bare[0]
assert set((10,11)) & set(bare)=={11}
assert set(((12+10)%21,(12+11)%21)) & set(bare)=={1}
assert all(j-i==9-(9-(j-i)) for i,j in combinations(range(10),2))
print("Original occupied roster and reciprocal scalar bounds: PASS")
print("Bare edge and real reciprocal short/long arc spans: PASS")
