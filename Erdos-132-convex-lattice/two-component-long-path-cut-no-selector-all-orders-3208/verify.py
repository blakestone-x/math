#!/usr/bin/env python3
"""Exact supplementary arithmetic, ledger and order diagnostics for 3208."""
from fractions import Fraction as F
from itertools import product

D0, sigma = F(106731, 100000), F(1, 14)
assert 1 < D0 < 1 + sigma
assert D0 + 1 < F(21, 10)
assert D0**2 - 1 < F(1, 3)
assert D0**2 < 2*F(7,9)
assert D0 < F(7,5)
assert (D0-1)*D0 < 1
assert F(1,3) < F(4,9)  # 1/sqrt(3) < 2/3 by squaring
assert F(4,5) > F(2,3)
assert F(1,2)-F(2,36) == F(4,9)
assert F(433,500)**2 < F(3,4)
assert F(18,25)**2 < F(7,9)-F(1,4)
assert F(7,3) / (4*(1+F(433,500))*(F(433,500)+F(18,25))) < F(1,5)
assert (1-F(2,3))/(1+F(2,3)) == F(1,5)
assert F(3,4) > F(1,4)
assert sigma + F(2,3)*F(1,4) < F(1,4)
assert F(2,3)*(F(21,10)/4)**2*sigma < F(1,60)
assert F(2,3)*(F(1,4)+F(1,60)) == F(8,45)
assert F(1,4)+F(8,45) == F(77,180) < F(1,2)
assert D0 < F(100,81)
assert F(81,100)*sigma < F(17,100)
assert F(117,100)**2-F(81,100) < 1
assert D0/2 < F(3,5)
assert 1 - D0**2/4 > F(16,25)
assert F(6,5)*F(117,100)-2*F(9,10)*F(4,5) < 0
assert 2*sigma < F(2,3)
print("Exact scalar comparisons: scale, vacancy, strip, hidden, two-source and adjacent-pivot gates PASS")

rows = set()
for q in (1,2):
    for j in range(2*(2-q)+1):
        # g + beta + u + i + k <= j+2q-1 <= 3, so these are exhaustive.
        for g,beta,u,i,k in product(range(q,4),(1,2),range(4),range(4),range(4)):
            rho = j+2*q-g-beta-u-i-k
            if rho < 1 or (beta == 1 and u == 0):
                continue
            rows.add((q,g,j,beta,u,i,k,rho))
assert rows == {(1,1,2,1,1,0,0,1), (1,1,2,2,0,0,0,1)}
print("Original rich-unit ledger: two exact rows", sorted(rows))

orientations = 0
for R,S in product(range(8,41),range(2,25)):
    for parityL,parityS in product(range(2),repeat=2):
        def walk(r,parity):
            a=b=0
            indices=[(a,b)]
            for j in range(r-2):
                if (j+parity)%2 == 0: a += 1
                else: b += 1
                indices.append((a,b))
            return a+1,b+1,indices
        l1,l2,lc=walk(R,parityL)
        s1,s2,sc=walk(S,parityS)
        L=l1+s1+l2+s2
        act=[(i,l1+s1+j) for i,j in lc]+[(l1+i,l1+s1+l2+j) for i,j in sc]
        assert L == R+S
        assert all(min(b-a,L-(b-a)) >= 4 for a,b in act)
        for i,j in lc:
            if (i+1,j) in lc:
                assert min(l1+s1+j-i, L-(l1+s1+j-i)) >= 4
                assert min(l1+s1+j-i-1, L-(l1+s1+j-i-1)) >= 4
            if (i,j+1) in lc:
                assert min(l1+s1+j-i, L-(l1+s1+j-i)) >= 4
                assert min(l1+s1+j+1-i, L-(l1+s1+j+1-i)) >= 4
        orientations+=1
print("Literal row/wrap diagnostic:",orientations,"retained orientation pairs, all diameter spans >=4")

stairs=0
for length in range(1,11):
    for steps in product((0,1),repeat=length):
        path=[(0,0)]
        for axis in steps:
            i,j=path[-1]
            path.append((i+(axis==0),j+(axis==1)))
        occupied=set(path)
        turn_targets=set()
        for i,j in path:
            for target,side1,side2 in (
                ((i-1,j+1),(i-1,j),(i,j+1)),
                ((i+1,j-1),(i+1,j),(i,j-1)),
            ):
                if side1 in occupied and side2 in occupied and target not in occupied:
                    turn_targets.add(target)
        changes=sum(a!=b for a,b in zip(steps,steps[1:]))
        assert len(turn_targets)<=changes<=length-1
        assert not ((0,1) in occupied and (1,0) in occupied)
        ae,be=path[-1]
        assert not ((ae-1,be) in occupied and (ae,be-1) in occupied)
        c=2+length
        assert len(turn_targets)+2<=c-1
        stairs+=1
print("Connected literal cut-turn diagnostic:",stairs,"staircases, c-1 strip cap")

assert sorted((u,r,r+2*u-2) for u,r in ((0,0),(0,1),(1,0))) == [(0,0,-2),(0,1,-1),(1,0,0)]
print("Disjoint original third-rank budget: relative bounds -2, -1, 0 PASS")
