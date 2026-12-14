# Python 3 standard library; exact arithmetic for all finite/numerical filters.
from fractions import Fraction as F
from math import isqrt
from itertools import combinations
def parts(n,lo=1):
    if not n: yield ()
    for k in range(lo,n+1):
        for rest in parts(n-k,k): yield (k,)+rest
def c(n):
    r=12*n-3
    k=isqrt(r)
    return 3*n-k-int(k*k!=r)
def e_floor(P,i):
    return 23-sum(c(s) for j,s in enumerate(P) if i!=j)
assert [(i,e,J) for i in range(5,15) for e in range(7) for J in range(9)
        if e+J>=9+i]==[(5,6,8)]
Dmax,mmax=F("1.143"),F(".115")
assert Dmax+3*mmax<F("1.732") and F("1.732")**2<3
assert 13*mmax/2<F(".748")<F(".91")
seen={}
for P in parts(14):
    if len(P)<2 or sum(map(c,P))<23: continue
    cap=max(3*s-3-e_floor(P,i) for i,s in enumerate(P) if s>1)
    seen[P]=cap
assert seen=={
    (1,13):13,(2,12):11,(1,1,12):10,(3,11):10,
    (4,10):9,(5,9):8,(6,8):7,(7,7):7,
}
roles_max=lambda P:sum(min(s,4) for s in P)
remain={p for p in seen if roles_max(p)>=8}
assert remain=={(4,10),(5,9),(6,8),(7,7)}
# Three nonadjacent internal positions are possible, four never are.
assert all(any(b==a+1 for a,b in zip(p,p[1:])) for p in combinations(range(1,7),4))
assert e_floor((4,10),0)==4>3
assert e_floor((5,9),0)==7>max(4,3+3)
assert e_floor((7,7),0)==11>4+6
assert e_floor((6,8),0)==9==c(6)>4+3
assert c(2)+c(5)==c(3)+c(4)==8
pi_lo=F(157,50); s3lo=F(1732,1000)
assert F(16,4)/pi_lo<s3lo
assert F(25,4)/pi_lo<F(5,4)*s3lo
for P in sorted(seen,key=lambda q:(-q[-1],len(q))):
    print(P,"cap",seen[P],"role capacity",roles_max(P))
print("unique residual roster: pins 5, marks 6, doubles 8; six-site floor 9")
print("all exact roster, partition and area checks passed")
