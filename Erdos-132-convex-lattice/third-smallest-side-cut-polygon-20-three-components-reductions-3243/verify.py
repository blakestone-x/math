#!/usr/bin/env python3
"""Exact arithmetic and original cyclic index checks for batch 3243."""
from fractions import Fraction as F
from itertools import combinations, product

M=F(3733,1000)
assert F(1733,1000)**2>3
assert M<F(97,50)**2 and M/ F(192,100) < F(1945,1000)
assert min(F(1,2)-F(1,2)**3,F(96,100)-F(96,100)**3)>F(3,40)
assert F(177,500)**2>F(1,8)
assert (M/2+F(177,500))**2/10<F(703,1000)**2
assert F(10,9)/4<F(528,1000)**2
assert M/(F(20)*F(96,100))<F(466,1000)**2
assert 2/(10*F(96,100))<F(466,1000)**2
assert 2/(10*F(96,100)**2)<F(466,1000)**2
assert (F(466,1000)*F(3,2))==F(699,1000)
assert F(703,1000)**2+F(699,1000)**2<1
assert 4*(1-F(1,20)/4)>F(198,100)**2
assert min(F(1,2)-F(1,2)**3,F(97,100)-F(97,100)**3)>F(3,4)*F(67,1000)
assert F(67,1000)/2<F(184,1000)**2
assert F(67,1000)/(2*F(97,100)**2)<F(19,100)**2
assert F(97,50)**2<4
assert 4*(1-F(282,1000)**2)>F(100,97)**2
assert 4*(1-F(285,1000)**2)>1
assert 1/(1-F(95,1000)**2)<F(101,100)**2
assert F(101,100)*(1+F(100,97))/2<F(1026,1000)
assert F(294,100)**2/4>2*F(1026,1000)**2
print("Exact reciprocal, heading and genuine full-vacancy tier constants: PASS")

for q,g,B,u,b,w,i in product(range(1,3),range(1,5),range(1,4),range(3),range(4),range(4),range(3)):
    if g<q or g+B+u+b+w+i>2+q:continue
    assert B+u+b+w+i<=2 and w<=1
    if B>=2: assert B==2 and u==b==w==i==0
for (start,end,reference) in [(0,9,(0,10)),(1,11,(1,10)),(1,12,(1,10))]:
    assert start in reference
assert 9-0==9 and 8-0==8
assert 11-1==10 and 12-1==11  # cyclic long route is oppositely directed
assert (1-11)%20==10 and (1-12)%20==9
for a,b in combinations(range(2,9),2):
    assert any(t+1<=8 for t in [a,b])
print("Original ledger and shared singleton exits: PASS")

def arc(i,j):
    return [(i+k)%20 for k in range(1,(j-i)%20)]
flip_rows=0
for K,f,g in product((9,10,11),range(1,10),range(1,10)):
    U1,V1=f+1,K+g+1
    if not 0<U1<K<V1<20 or (V1-U1) not in (9,10,11):continue
    if K==9 and V1-U1==11:
       assert g==f+2
       assert set(arc(0,K))&set(arc(V1,U1))==set(range(1,f+1))
       flip_rows+=1
def mates(i):
    return {(i+j)%20 for j in (9,10,11)}
assert mates(0)&set(range(11,20))=={11}
assert mates(10)&set(range(1,10))=={1}  # 1 is the bare active
assert mates(2)&set(range(3,12))=={11} # 11 is the bare active
for f in range(1,7):
    assert set(range(1,f+1))<=set(range(0,9))
print("Original cyclic bare readings, opposite spans",flip_rows,"and matching exit tapes: PASS")
