from fractions import Fraction as Q
from math import factorial, isqrt

D=Q('1.092')
ri=Q('1.732')
assert ri*ri < 3
def cos_lower(t):
    return sum((-1)**j*t**(2*j)/factorial(2*j) for j in range(4))
tau,psi=Q('.291'),Q('.413')
assert cos_lower(tau)>(D+1)/(2*D)
assert cos_lower(psi)>1/D
assert 8*tau+2*psi>Q(22,7)
w=Q('.105')
p=D*D-1
assert w*w+ri*w>p
assert D+3*(D-1)<ri
assert p<Q(1,3)
assert 1-p/(2*ri)>Q('.94')
assert 12*(D-1)<2*(1-2*w)
assert 9*(D-1)<Q('.94')
print("3060: original eight-turn and strict support scale, both exterior-walk margins")

for i in range(23):
    for u in range(23):
        B=23-10-u-i
        if i<4 or B<0 or 8+1+2*B<24: continue
        assert (u,i) in ((0,4),(1,4),(0,5))
for u in (0,1):
    B=9-u
    assert u+(3*B+12)//2+3<=23
    assert u+(3*B+10)//2+5<=23
print("3060: original high-pin roster and four-pin contact budgets")

def contact(n):
    if not n:return 0
    t=isqrt(12*n-3)
    return 3*n-t-int(t*t!=12*n-3)
def parts(n,c=1):
    if not n:yield ();return
    for j in range(c,n+1):
        for q in parts(n-j,j):yield (j,)+q
P=list(parts(13))
assert len(P)==101
live=[p for p in P if sum(map(contact,p))>=24]
assert live==[(1,12),(13,)]
assert [3*v-3-24 for v in (12,13)]==[9,12]
from itertools import combinations
assert all(any(b==a+1 for a,b in zip(i,i[1:])) for i in combinations(range(1,9),5))
print("3060: 101 component partitions, only (12,1) or (13); five of eight pivots contain neighbors")
