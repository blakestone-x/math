#!/usr/bin/env python3
"""Exact physical cut labels, rank tapes and scalar gates for h4 q2/q3."""
from fractions import Fraction as F
from itertools import combinations, product, permutations
x=F(67,1000)
assert F(433,250)**2<3 and x<F(13,50)**2
assert 1/(1-x)<F(27,25)
assert min(F(1,2)-F(1,2)**3,F(97,100)-F(97,100)**3)>3*x/4
assert 3<F(7,4)**2 and F(15,4)<F(97,50)**2
assert 2*F(15,4)*2==15
assert 15<F(31,8)**2 and F(1,2)<F(5,7)**2
assert (F(31,8)+F(5,7))*F(13,50)/2<F(3,5)
assert (1+F(15,4)*F(5,7))*F(13,50)/2<F(3,5)
assert F(15,4)*x/(2*F(97,100))<F(19,50)**2
assert x/2<F(23,125)**2
assert x*F(100,97)**2/2<F(19,100)**2
assert x/(2*F(97,100))<F(19,100)**2
assert F(3,2)*F(19,50)==F(57,100)
assert F(3,5)**2+F(57,100)**2<1
assert (F(97,50)+2)*F(19,100)<F(3,4)
assert F(19,200)+F(19,50)==F(19,40)
assert F(3,4)**2+F(19,40)**2<1
assert (F(97,50)+1)*F(19,100)<F(14,25)
assert F(14,25)**2+F(19,50)**2<1
assert F(57,100)**2+F(19,25)**2<1
assert (F(100,97)/2)**2+F(3,10)**2<1
assert 1/(1-(F(100,97)*F(23,125)/2)**2)<F(101,100)**2
assert F(101,100)*(1+F(100,97))/2==F(19897,19400)
assert F(147,50)**2/4>2*F(19897,19400)**2
print("Six-heading marked scales, strict exit rays and m/ell chord gates: PASS")

rows={}
for q in (2,3):
 for c in range(2*q,7):
    s=set()
    for beta in range(1,5):
       for orders in product(range(3,13),repeat=beta):
          R=max(orders)
          if R<8:continue
          u=20-c-2*(4-beta)-sum(orders)
          if not 0<=u<= (3-beta if q==2 else 2-beta):continue
          s.add((tuple(sorted(orders,reverse=True)),u,4-beta))
    if s:rows[q,c]=s
assert rows[3,6]=={((8,),0,3)} and all(k[1]==6 for k in rows if k[0]==3)
assert rows[2,6]=={((8,),0,3)}
assert rows[2,5]=={((9,),0,3),((8,),1,3),((8,3),0,2)}
assert {r for r in rows[2,4] if r[2]<=1}=={((8,3,3),0,1)}
for k in sorted(rows):
    print("Original population q/c",*k,"rows", len(rows[k]))

# Physical occupied-band transitions in the pure P8+3-bare rows.
bands=0
for order in set(permutations("PBBB")):
 for vacant in range(4):
    other=(vacant+1)%4
    assert any(order[i]=="B" for i in range(4) if i not in (vacant,other))
    bands+=1
transitions=0
for occ in combinations(range(4),2):
    transition={i for i in range(4) if (((i-1)%4) in occ)!=(i in occ)}
    assert len(transition)>=2
    for order in set(permutations("PBBB")):
        assert any(order[k]=="B" for k in transition)
        transitions+=1
print("Three-cut singleton bare bands",bands,"two-shared bare transitions",transitions)

def arc(a,b):
    return [(a+j)%20 for j in range(1,(b-a)%20)]
def on_side(a,b,i,j):
    z=arc(a,b)
    return any({x,y}=={i,j} for x,y in zip(z,z[1:]))
def half(a,b,i,j):
    return (i in arc(a,b))==(j in arc(a,b))
assert len(arc(9,0))==10 and len(arc(11,2))==10
assert on_side(9,0,10,11) and on_side(11,2,0,1) and half(1,10,0,11)
assert len(arc(0,10))==9 and len(arc(2,12))==9
assert half(1,11,2,10) and (10-2)==8
# c5 shared strip plus a singleton at either bare terminal.
assert len(arc(12,3))==10 and arc(12,3)[-1]==2
assert on_side(12,3,1,2) and on_side(10,1,11,12) and half(2,11,1,12)
assert len(arc(18,8))==9 and arc(18,8)[0]==19 and half(9,19,0,8)
assert set(range(2,8))<=set(arc(18,8))
# c6 2+4 shared group plus singleton at either bare terminal.
assert len(arc(3,13))==9 and arc(3,13)[-1]==12
assert set(range(4,10))<=set(arc(3,13))
assert half(2,12,11,3) and on_side(10,1,11,12)
assert on_side(10,1,19,0)
# Every two true tau anchor positions force both indicated shared-strip boundary lengths.
count=0
for a,b in combinations(range(2,9),2):
    assert any(0<=t<t+1<=8 for t in (a,b))
    assert any(3<=t<t+1<=11 for t in (a,b))
    count+=1
extra=tuple(arc(10,1))
assert extra==(11,12,13,14,15,16,17,18,19,0)
assert len(extra[1:])==9 and (1-12)%20==9 and (1-11)%20==10
print("Five/six-end boundary shifts and two-vacancy anchor pairs:",count)
print("Exact four-component H20 multiple-occupied tau attachment checks: PASS")
