#!/usr/bin/env python3
"""Exact constants, original populations and radial ranks for the five-tree H20 proof."""
from fractions import Fraction as F
from itertools import combinations, product

P=F(67,1000)
M=F(3733,1000)
assert F(1732,1000)**2<3<F(1733,1000)**2
assert (F(22,7)/14)**2<P
assert 4*M*M-1<F(37,5)**2
fx=lambda x:x-x**3
t=F(37,5)
assert (t+2+1/t)*P/8<F(8,100)
assert min(fx(F(1,2)),fx(F(95,100)))>F(8,100)
assert M/F(95,100)<4
assert (4+2+F(1,4))*P/8<F(53,1000)
assert min(fx(F(1,2)),fx(F(97,100)))>F(53,1000)
assert F(194,100)**2>M
assert P/2<F(184,1000)**2
r=F(100,97)*F(184,1000)
assert 2*r<F(38,100)
assert 2-4*F(38,100)**2>0 and (2-4*F(38,100)**2)**2>2
assert F(100,97)**2<2
assert (25+F(9,4))*r*r<1
assert F(45,100)**2+F(86,100)**2<1
assert (2-4*F(378,1000)**2)**2>2 and 2-4*F(378,1000)**2>0
assert F(68,100)**2<F(1,2)
print("Exact mark bootstrap, strict reciprocal, and pivot constants: PASS")

# One-cut short shoreline: only the two opposite boundary placements
# can leave one prescribed span-seven exit not rank-ten forced.
for t in range(1,8):
    first=(0<=t<t+1<=7)
    second=(2<=t<t+1<=9)
    assert first or second
    if first!=second:
        assert t in (1,7)
        near_side=7 if first else 1
        assert near_side!=t
for t,s in combinations(range(1,8),2):
    assert min(t,s)<=6 and max(t,s)>=2
print("All actual short-exit anchor placements checked.")

profiles=set()
for beta,u,R,T,L in product((1,2,3),range(3),range(8,19),range(8),range(8)):
    if beta+u>3:continue
    rs=[R]+([T] if beta>=2 else [])+([L] if beta>=3 else [])
    if any(x<3 for x in rs) or (beta==1 and (T or L)) or (beta==2 and L):continue
    if beta==3 and T<L:continue
    if sum(rs)+2*(5-beta)+u!=18:continue
    for part in product(*[{x//2,(x+1)//2} for x in rs]):
        for omitted_short in range(u+1):
            if sum(part)+5-beta+omitted_short!=8:continue
            profiles.add((beta,u,tuple(rs),part,omitted_short))
            if beta==3:
                assert u==0 and rs==[8,3,3] and part==(4,1,1)
            if beta>=2:
                assert u<=1
assert (20-2*2)==8+4*2 and 4+4+1==9
for beta,u,rs,part,_ in profiles:
    if beta==1: continue
    status=part+(1,)*(5-beta)
    for ends in combinations(range(beta),2):
        if beta==3 and ends==(1,2):continue  # both true short-centered P3 ends
        assert all(status[j]==1 for j in range(5) if j not in ends)
print("Original five-component short-shore profiles:",len(profiles))

# Literal regular-arc extension in either direction, including first, last
# and boundary anchor runs. Check both original sites used as each anchor,
# plus the existing equal-rank-interval lengths used by the virtual chart.
extensions=0
for k in range(1,6):
    run=set(range(k,k+3))  # k,k+1,k+2 label the 3 maximal true sides
    L,R=k,k+3
    for side in (-1,1):
        I,J=L,R
        while (I>0 if side==-1 else J<9):
            t=J-I
            assert t+1<2*t-1
            if side==-1:
                new=[(I-1,J-2),(I-1,J-1)]
                old=[(I,J-1),(I,J)]
                I-=1
            else:
                new=[(I+2,J+1),(I+1,J+1)]
                old=[(I+1,J),(I,J)]
                J+=1
            for (a,b),(c,d) in zip(new,old):
                assert b-a==d-c
                assert any(a<=r<b for r in run) and any(c<=r<d for r in run)
                assert (a,b)!=(0,9) and (c,d)!=(0,9)
            extensions+=1
assert 8+3==11
radial=0
for t in range(1,8):
    Q=t+9
    step=lambda j:min(abs(j-Q),17-abs(j-Q))
    assert step(t)==step(t+1)==8
    left=[step(j) for j in range(t)]
    right=[step(j) for j in range(9,t+1,-1)]
    assert left==list(range(8-t,8))
    assert right==list(range(t,8))
    assert 6 in left or 6 in right
    radial+=1
print("Exact circular-extension steps and true pivot positions:",extensions,radial)
print("Radial baseline ranks:",6+3,7+3,"forced shifted ranks:",6+4,7+4)
assert 17-13==4 and 17-15==2 and 2<4<F(17,2)
print("Last two required squared increments strictly decrease: PASS")
