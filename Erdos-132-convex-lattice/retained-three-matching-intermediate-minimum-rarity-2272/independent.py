from fractions import Fraction as F
from math import isqrt
from itertools import product

def box(x,n=10**9):
    a=isqrt(x.numerator*n*n//x.denominator)
    return F(a,n),F(a+1,n)

s3lo,s3hi=box(F(3));s7lo,s7hi=box(F(7));s13lo,s13hi=box(F(13))
assert (3*s7lo-s3hi)/16>F(1,3)
assert (3*s13lo+4*s3lo)/20>F(4,5)
assert s3lo-F(1,5)>F(6,5)
# Bounding s and c independently avoids using the proposed residual identity as its own check.
for j in range(1,2001):
    m=F(j,10000)
    slo,shi=1-s3hi*m+m*m,1-s3lo*m+m*m
    clo,chi=box(1-shi/4)[0],box(1-slo/4)[1]
    Llo,Lhi=1-2*m*chi+m*m,1-2*m*clo+m*m
    assert Llo>0
    assert (m*m*shi/Llo)<(F(5,4)*m)**2
    assert (1-m)**2+m*m+2*m*(1-m)/3>shi
    assert 1-2*m*shi*(chi-m)/Llo>shi
    assert 1-m*F(51,100)>box(shi)[1]
# Independent matching shape: compare against bitmask optimum in retained P6 with leaf fans.
P6=[(i,i+1) for i in range(5)]
tests=0
for fan in product(range(4),repeat=4):
    T=P6[:]
    n=6
    for p,c in enumerate(fan,1):
        for _ in range(c):
            T.append((p,n));n+=1
    N=[set() for _ in range(n)]
    for a,b in T:
        N[a].add(b);N[b].add(a)
    L=sum(max(0,sum(len(N[j])==1 for j in N[i])-1) for i in range(n))
    u=sum(fan)
    assert L<=u
    for v in range(7):
        for z in range(5):
            if z+1<=v-1-u:
                assert L-6-v+2+z+z*(z-1)//2<=0
    for i in range(6):
        for j in range(i+1,6):
            E=[(a,b) for a,b in P6 if not {a,b}&{i,j}]
            assert E
            mates=lambda x:{b if a==x else a for a,b in P6 if x in (a,b)}
            forced=all((a in mates(i) and b in mates(j)) or (a in mates(j) and b in mates(i)) for a,b in E)
            assert forced==((i,j)==(1,4))
            tests+=1
print('Outward rational scalar probes: 2000; lifted P6 support-pair ledgers:',tests)
