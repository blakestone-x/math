#!/usr/bin/env python3
"""Exact scale, original integer ledger and Harborth partitions for 2965."""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt

def cos_lo(x):
    return 1 - x*x/2 + x**4/24 - x**6/720

def lower_turn_data(D, psi, c):
    assert cos_lo(psi) > 1/D
    assert c*c < 1-1/D

assert 2 + 10*23 > 22*21//2
assert Q(34641,20000)**2 < 3
assert 1+Q(34641,20000)/13+Q(1,169) > Q(106731,100000)**2
assert Q(141,100)**2 < 2 and Q(489,100)**2 < 24
lower_turn_data(Q(7,6),Q(54,100),Q(377,1000))
assert 4*Q(54,100)+Q(282,100)*Q(377,1000) > Q(22,7)
lower_turn_data(Q(28,25),Q(46,100),Q(327,1000))
assert 4*Q(46,100)+4*Q(327,1000) > Q(22,7)
lower_turn_data(Q(11,10),Q(42,100),Q(3,10))
assert 4*Q(42,100)+Q(489,100)*Q(3,10) > Q(22,7)
assert Q(5,3)**2 < 3 and Q(43,25)**2 < 3
assert Q(3,25)**2+Q(17,10)*Q(3,25)>Q(21,100)
assert Q(13,10)<2*(1-2*Q(3,25))
assert Q(22,21)-Q(1,4)<Q(4,5)
assert Q(17,25)>Q(5,8)
assert Q(1,25)+Q(17,10)/5 > Q(13,36)
print("original palette, sole-nonstar turn ceilings, and short-cone margins: exact")

D=Q(8,7)
psi,tau=Q(505,1000),Q(355,1000)
assert cos_lo(psi)>1/D and cos_lo(tau)>(D+1)/(2*D)
assert Q(14142,10000)**2<2
assert 4*psi+2*Q(14142,10000)*tau+Q(1,8)>Q(22,7)
x,m=Q(81,500),Q(29,200)
assert Q(173,100)**2<3
assert x*x+Q(173,100)*x>D*D-1
assert Q(249,250)**2<1-x*x/4
assert m*m+2*m*Q(249,250)>Q(15,49)==D*D-1
assert (D+3*m)**2<3 and (D+m)**2<2
assert Q(707,500)**2<2
assert 14*m+Q(22,7)*D < 4*Q(707,500)
print("star-only angular scale, radial and supported-cycle gaps: exact")

five=[]
for r in range(3):
    for beta in (1,2):
        for t in range(5,9-r):
            for u in range(8):
                for i in range(8):
                    a=t+beta+1+u
                    if u+i>t-2 or 3*(u+i)>18-2*beta-r:
                        continue
                    if a+u+2*i+beta+r>21:
                        continue
                    assert u+i+beta-1<=5
                    if t==5:
                        assert i<=3
                    if i>=5:
                        assert i==5 and u==0 and beta==1 and t in (7,8)
                        assert t==7 or r==0
                        five.append((r,t))
assert five==[(0,7),(0,8),(1,7)]
for i in range(4):
    choices=tuple(combinations(range(i),2))
    for bits in range(1<<len(choices)):
        e=[p for j,p in enumerate(choices) if (bits>>j)&1]
        v=min(s.bit_count() for s in range(1<<i)
              if all((s>>a)&1 or (s>>b)&1 for a,b in e))
        assert len(e)-v<=1
for f in (5,6):
    for q in combinations(range(f),4):
        assert any(v==u+1 for u,v in zip(q,q[1:]))
print("five-pin original retained rosters (occupied jumps, retained order):", five)

def cap(v):
    root=isqrt(12*v-3)
    return 3*v-root-(root*root!=12*v-3)

def partitions(n, lo=1):
    if not n:
        yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k):
            yield (k,)+p

def permissible(n):
    return [p for p in partitions(n) if len(p)>1 and sum(map(cap,p))>=23]

assert permissible(12)==[]
assert permissible(13)==[(1,12)]
assert all(3*v-3-23<=13 for v in (12,13))
print("original isolate contact components: 12 connected; 13 connected or 12+1")
