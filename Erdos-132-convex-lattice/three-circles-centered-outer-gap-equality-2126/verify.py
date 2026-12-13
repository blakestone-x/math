"""Exact supplementary checks for the selected-center square-root-three gap.
No randomization or external packages; does not enumerate arbitrary real placements.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial
from collections import Counter

def atan_bound(x,n):
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
def sine_bound(x,n):
    assert F(0)<=x<=F(3,2)
    return sum((-1)**j*x**(2*j+1)/factorial(2*j+1) for j in range(n))

# Machin formula with alternating rational bounds; even partial sums are lower.
pi0=F(314159,100000)
pi1=F(314160,100000)
assert pi0 < 16*atan_bound(F(1,5),8)-4*atan_bound(F(1,239),7)
assert pi1 > 16*atan_bound(F(1,5),7)-4*atan_bound(F(1,239),8)
def s0(d): return sine_bound(pi0*d/180,8)
def s1(d): return sine_bound(pi1*d/180,9)
def c0(d): return s0(90-d)
def c1(d): return s1(90-d)
h,H=F(173205,100000),F(173206,100000)
u,U=F(161803,100000),F(161804,100000)
p,P=F(193185,100000),F(193186,100000)
assert h*h<3<H*H and u*u-u-1<0<U*U-U-1 and p*p<2+h<2+H<P*P
checks=[
    # uniform sector, step, growth and endpoint gates
    2*s0(F(101,2))>1+2/(2+h),
    9*pi1/180<F(1,6),11*pi1/180<1/(3*H),
    (pi0/3)**2*(1-F(77,100)**2)>F(54,100)**2,
    sine_bound(F(73,100),8)>F(2,3),
    F(438,100)*H<8,F(438,100)*F(159,100)<7,
    2*(1+h)*s0(F(37,2))>H, 8*s0(18)>H,
    sine_bound(F(7,8),8)>F(3,4),
    2*c0(36)>F(159,100)>2*c1(38),
    2*F(159,100)*s1(18)<1, 2*s1(38)<F(159,100),
    F(3,2)+2*s1(38)<3,
    2*H*s1(F(33,2))<1<2*h*s0(17),
    2*(u+h)*s0(9)>1,
    2*(1+H)*s1(10)<1<4*s0(15),
    4*s1(14)<1, (2*s1(F(75,2)))**2<F(3,2),
    (4*s1(15))**2<5-2*H,
    2*(p+h)*s0(8)>1, 4-1/(p+h)**2>2+H,
    2*p*s0(45)>2, 2-(2-h)*3*H>0,
    (2+H)*pi1*101/180+2<9,
]
assert all(checks),[j for j,t in enumerate(checks) if not t]
print('rational angle and endpoint comparisons',len(checks))

def subsets(n,k):
    for x in combinations(range(n),k):
        yield frozenset(x)
def dist(i,j,n):
    return min((i-j)%n,(j-i)%n)
def gaps(S,n):
    L=sorted(S)
    return [(x,y,(y-x)%n or n) for x,y in zip(L,L[1:]+L[:1])]

# Necessity of a BAA (or reverse) consecutive unit word in the low-v branch.
words=0
for b in range(3,6):
    for a in range(6,12-b):
        N=a+b
        for B in subsets(N,b):
            if N*30+30*sum(g==1 for x,y,g in gaps(B,N))>=360: continue
            for missing in range(b-2):
                for holes in subsets(N,missing):
                    words+=1
                    # An A between two consecutive unit steps cannot see a B
                    # on either side unless BAA/AAB or BAB occurs.
                    assert any(i not in B and i not in holes and (i-1)%N not in holes
                               and ((i-1)%N in B or (i+1)%N in B) for i in range(N))
pent=0
for b in (3,4):
    for a in range(6,11-b):
        N=a+b
        for B in subsets(N,b):
            if b==3:
                if 36*N+24*sum(g==1 for x,y,g in gaps(B,N))!=360:continue
            if any(g<3 for x,y,g in gaps(B,N)):continue
            assert (a,b)==(7,3)
            A=set(range(10))-B
            assert max(g for x,y,g in gaps(A,10))<=2
            pent+=1
assert pent==10
print('merged cyclic words with missing gaps',words,'golden decagon supports',pent)

# Saturated five-site B budget at gamma=15 degrees.
# Units of 15 degrees. Count all positions of A at the two allowed mixed
# distances before using any A-A separation or C count.
fives=0; maxI=0
for B in subsets(24,5):
    if any(g not in (4,6,8) for x,y,g in gaps(B,24)):continue
    fives+=1
    X={x for x in range(24) if min(dist(x,y,24) for y in B)>=1
       and any(dist(x,y,24) in (1,3) for y in B)}
    assert len({x%2 for x in X})==1
    assert sum(g==6 for x,y,g in gaps(B,24))<=2
    assert sum(dist(x,y,24)==6 for x,y in combinations(B,2))<=2
    maxI=max(maxI,sum(dist(x,y,24) in (1,3) for x in X for y in B))
print('five-site resonance templates',fives,'maximum two-label incidences',maxI)

# Grid count at gamma=15, independent enumeration of isolated pairs.
stats=Counter();regular=0
for b in range(3,7):
    for B in subsets(6,b):
        e=sum(dist(i,j,6)==1 for i,j in combinations(B,2))
        w=sum(dist(i,j,6)==2 for i,j in combinations(B,2))
        if e>=2: assert w>=1
        if b<6:assert e+w<=b+3
        regular+=1
        grid={4*i for i in B}
        possible={x for x in range(1,24,2) if all(dist(x,y,24)!=3 for y in grid)
                  and min(dist(x,y,24) for y in grid)==1}
        for a in range(8-b,len(possible)+1):
            for A in combinations(sorted(possible),a):
                k=sum((y-1)%24 in A and (y+1)%24 in A for y in grid)
                eA=sum(dist(x,y,24)==2 for x,y in combinations(A,2))
                assert eA==k
                if e+k>=3:
                    assert e+k==3 and a<b+4
                    stats[(a,b)]+=1
assert set(stats)=={(4,4),(6,3)}
print('hexagon subgrids',regular,'paired survivors',sorted(stats.items()))

# Endpoints after the geometric restrictions; no real placement asserted.
survivors=[]
counts=Counter()
for b in range(3,7):
    for B in subsets(6,b):
        e=sum(dist(i,j,6)==1 for i,j in combinations(B,2))
        w=sum(dist(i,j,6)==2 for i,j in combinations(B,2))
        for a in range(1,7):
            for A in subsets(6,a):
                steps=sum(dist(i,j,6)==1 for i,j in combinations(A,2))
                for c in range(max(1,18-a-b),11):
                    need=a+b+c+2
                    if e>=3 and (b>=5 or A<=B): # v=2
                        counts[2]+=1
                        if a>=5:continue # far-distance contradiction
                        cross=sum(dist(i,j,6)==1 for i in A for j in B)
                        align=0 if a==4 and c>=8 else min(a,c)
                        if need<=w+(e-2)+cross+align:survivors.append((2,A,B,c))
                    if c<=9 and e>=2 and b>=4: # v=sqrt(3), midpoint grid
                        counts[3]+=1
                        if a>=5:continue # far-distance contradiction
                        if a==4 and c>=9:continue # arc length
                        assert c>=8 and a>=3
                        if need<=a+w+steps+(4 if a==4 else 6):survivors.append((3,A,B,c))
assert not survivors
print('endpoint grid cases (2, sqrt3)',counts[2],counts[3],'survivors',len(survivors))
