from fractions import Fraction as Q
from math import isqrt
from itertools import combinations

D=Q('1.11381473') # strict upper bound from the 9-vertex row of public 3055
w=Q('.12926')
r,R=Q('1.73205'),Q('1.733')
assert r*r<3<R*R
assert w*w+r*w>D*D-1
assert D+(2+R)*(D-1)<r
assert Q('3.14')*r>5
assert 2*(D-2*w)>15*(D-1)
assert D*D-1<Q(1,3)
assert 1-(D*D-1)/(2*r)>Q('.92')
assert 6*(D-1)<Q('.92')
print("3064: sharp P9 cap, 15-edge walk against adjacent selectors, pin-normal and ordinary guards")

for i in range(4,15):
    for u in range(12):
        B=14-u-i
        if 8+2*B >=24:
            assert (u,i) in ((0,4),(1,4),(2,4),(0,5),(1,5),(0,6))
def ub(B,C,K):return (3*B+C)//2+K
for u in range(3):
    B=10-u
    assert u+ub(B,12,2)<=23
    assert u+ub(B,11,3)<=23
    if u>=1: assert u+ub(B,10,4)<=23
    assert u+B+9+4<=23
    assert u+B+8+5<=23
    assert u+B+9+5==24
for c,k in ((12,2),(11,3),(10,4),(9,5)):
    assert ub(6,c,k)<19
print("3064: four-pin equality forces full cycle or opposing-apex rhombus; 6+4 contact cap")

def c(n):
    if not n:return 0
    t=isqrt(12*n-3)
    return 3*n-t-int(t*t!=12*n-3)
def parts(n,low=1):
    if not n:yield ();return
    for k in range(low,n+1):
        for p in parts(n-k,k):yield (k,)+p
live13=[P for P in parts(13) if sum(map(c,P))>=23]
assert live13==[(1,12),(13,)]
assert [3*P[-1]-3-(23-sum(map(c,P[:-1]))) for P in live13]==[10,13]
live14=[P for P in parts(14) if sum(map(c,P))>=24]
assert live14==[(1,1,12),(1,13),(2,12),(3,11),(4,10),(7,7),(14,)]
assert [3*P[-1]-3-(24-sum(map(c,P[:-1]))) for P in live14]==[9,12,10,9,8,6,15]
assert [sum(map(c,P)) for P in ((3,11),(4,10),(7,7))]==[24,24,24]
assert max(c(k+1)+c(7-k) for k in range(1,6))<12 # possible vertex cut in the 7-wheel
assert [I for I in combinations(range(1,8),4) if all(b-a>1 for a,b in zip(I,I[1:]))]==[(1,3,5,7)]
print("3064: complete partitions of 13 and 14 isolates with exact walk caps; 7+7 checked")
