#!/usr/bin/env python3
"""Exact new order-22 population and boundary guards for 2968."""
from fractions import Fraction as Q
from collections import Counter
from itertools import combinations

assert Q(109,100)/Q(103,1000)>10 and 9*Q(103,1000)<1
assert 14*Q(13,100)<2
assert 4*8+10>5*(12-5)
assert 4*9+10>5*(13-5)
assert 3*9+10>4*(12-4)
assert 4*8+9>5*(12-5)
assert 14*Q(13,100)<2
assert 14-7-2==5 and 13+1-7-2==5 and 2*3>5
print("one-pin original path gaps and possible restored side: exact")

shapes=Counter()
for t in range(5,8):
    for b in range(2):
        for u in range(5):
            for i in range(1,9):
                if t+2*b+2*u+i>9 or b+u+i>t+b-2:
                    continue
                assert b+u<=1 and i<=3
                shapes[t]+=1
                if t==7:
                    assert b==u==0 and i<=2
                if t==6 and i>=2:
                    assert b==u==0
assert dict(shapes)=={5:7,6:5,7:2}
print("original admissible shape counts at retained order 5/6/7:", [shapes[j] for j in (5,6,7)])

for J in range(4):
    s=3-J
    for c in range(2,12):
        for f in range(2,12):
            for h in range(10):
                if h>11-c-J or 23>h+11-f+6:
                    continue
                assert h>=8
                if J:
                    assert (J,s,c,f,h)==(1,2,2,2,8)
assert min(3,3,4)>11-7-2
assert 10*Q(87,1000)<1
print("two-pin retained-seven original J=1 and excess budget: exact")

def induced(omit):
    edges=[(j,j+1) for j in range(5)]+[(6,7)]
    edges=[(a,b) for a,b in edges if omit not in (a,b)]
    S={x for pair in edges for x in pair}; comps=[]
    while S:
        C={min(S)}
        while True:
            N=C|{x for a,b in edges if a in C or b in C for x in (a,b)}
            if N==C: break
            C=N
        comps.append(len(C)); S-=C
    return sum(comps),len(comps),sum((v-2)//2 for v in comps)
table={}
for omit in (-1,0,1,2,3,4,5,6,7):
    k,z,p=induced(omit)
    f=3 if omit==-1 else 2
    W=sorted([3,3]+[4]*(z-1)+[2]*p,reverse=True)
    remain=sum(W[f:]); available=12-k-2
    if omit<6: assert remain>available
    else: assert (remain,available,k,z,p,f)==(4,4,6,1,2,2)
    table[omit]=[k,z,p,remain,available]
assert 2*9+10>3*(12-3)
assert all(sum(v for j,v in enumerate((3,3,2,2)) if j not in b)>4
           for n in range(3) for b in combinations(range(4),n) if b != (0,1))
assert 12-6-2-1<4
print("two-pin retained-six induced rosters:", [table[j] for j in (-1,0,1,2,6)])
print("exterior unmatched: both cut transitions break; one outside partner removes the spare slot")
