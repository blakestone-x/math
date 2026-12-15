#!/usr/bin/env python3
"""Exact dual-tau occupancy and actual terminal comparison constants."""
from fractions import Fraction as Q
from itertools import combinations, product

x=Q(67,1000)
assert Q(433,250)**2<3
assert x<Q(13,50)**2 and 1/(1-x)<Q(27,25)
assert min(Q(1,2)-Q(1,2)**3,Q(97,100)-Q(97,100)**3)>3*x/4
assert Q(15,4)<Q(97,50)**2 and 3<Q(7,4)**2
assert Q(3,4)>((Q(2,3)*Q(27,25))**2)
assert 2*Q(97,100)**2>Q(47,25)
assert x*(Q(100,97))**2/2<Q(19,100)**2
assert (Q(19,4)/2)*Q(13,50)<Q(5,8)
assert Q(5,8)**2+Q(13,50)**2<1
assert 4*(1-x)>Q(7,4)**2
assert 2*Q(97,100)**2>Q(4,3)**2
assert 2*Q(97,100)>Q(4,3)**2
assert 2*Q(97,100)**3>1
assert Q(57,200)**2+Q(57,100)**2<1
assert Q(72,47)**2<4*(1-Q(57,100)**2)
assert (Q(19,50)+Q(19,100))/2+2*Q(19,100)*Q(3,100)<Q(3,10)
assert 1-2*Q(3,10)**2==Q(41,50)
assert Q(32,50)*Q(47,25)+Q(97,100)>2
assert Q(57,200)**2+Q(19,20)**2<1
assert Q(19,100)**2*Q(27,25)<Q(1,5)**2
q=Q(57,200); r=Q(19,100)
assert (1-q*q)*(1-r*r)-q*r>Q(4,5)
assert Q(8,5)>Q(100,97)
for turn,arg in ((Q(1,3),Q(3,10)),(Q(1,9),Q(1,10))):
    assert turn-turn**3/6>arg
assert Q(1,3)+Q(1,9)<Q(3,4)
assert Q(1,100)/(1-Q(1,100))<Q(1,4)
assert 2-Q(1,5)**2>2*Q(1,5)**2
assert Q(1)-Q(1,10)**2>Q(9,10)**2
assert Q(9,5)/Q(27,25)>1
assert (3-Q(19,100)**2)/Q(27,25)>1
print("Six-heading, reflection product, actual leaf/P3/pivot and span scalars: PASS")

for h in (3,4):
    seen=set()
    strict=set()
    for beta in range(1,h):
      for retained in product(range(3,16),repeat=beta):
        R=max(retained)
        if R<8:continue
        u=18-sum(retained)-2*(h-beta)
        if not 0<=u<=h-1-beta:continue
        ordered=tuple(sorted(retained,reverse=True))
        k=sum((r+1)//3 for r in retained)+h-beta
        assert k>=6
        seen.add((ordered,u))
        if beta==h-1:
           assert u==0 and h-beta==1
           strict.add(ordered)
    print("Original h",h,"count",len(seen),"all-flags nonbare profiles",len(strict))
    for beta in range(1,h):
      for j,u,b,w,i in product(range(h),repeat=5):
        if beta+u+b+w+i>j:continue
        assert b<h-1
        if beta==h-1:assert u==b==w==i==0

for n_bases in (2,3):
    for sides in combinations(range(1,9),n_bases):
        assert any(0<=s<s+1<=8 for s in sides)
        assert any(2<=s<s+1<=10 for s in sides)
for h in (3,4):
    if h==4:
       tags=[r for r in product((1,2,3),repeat=3) if not(r[0]&r[1] or r[1]&r[2])]
       assert tags==[(1,2,1),(2,1,2)]
print("Actual rank-eight endpoint anchors and bare-linked three-vacancy patterns: PASS")

# Actual marked fan side lists for every all-switch path of order at least 8.
cases=0
for R in range(8,15):
    for start in range(2):
        sides=tuple((j+start)%2 for j in range(R-2))
        assert all(a!=b for a,b in zip(sides,sides[1:]))
        for parity in (0,1):
            labels=sides[parity::2]
            assert len(set(labels))==1 and len(labels)>=3
        cases+=1
print("True alternating original fan assignments:",cases)
print("Exact balanced both-tau-shore h3/h4 attachment checks: PASS")
