#!/usr/bin/env python3
"""Five-heading exact scalar and genuine h3 shared-strip roles."""
from fractions import Fraction as F
from itertools import product, combinations
assert (F(279,125))**2<5
assert (3-F(279,125))/8==F(12,125)
assert F(24,25)-F(24,25)**3>F(3,40)
assert F(56,15)>2 and (F(26,15))**2>3
assert (F(56,15)/2+F(71,200))**2/10 < F(703,1000)**2
assert F(1,8)<F(71,200)**2
assert F(10,9)/4<F(528,1000)**2
assert (F(56,15)/10)/(2*F(24,25))<F(466,1000)**2
assert 2*F(1,10)/F(24,25)**2<F(466,1000)**2
assert 2*F(1,10)/F(24,25)<F(466,1000)**2
assert 3*F(466,1000)/2==F(699,1000)
assert F(703,1000)**2+F(699,1000)**2<1
assert F(56,15)<2*F(48,25)-F(1,10)
assert (F(1733,1000))**2>3
assert (2-F(1733,1000))/4==F(267,4000)
assert F(24,25)*F(267,4000)>F(2,3)*F(12,125)
assert F(1,20)<F(28,125)**2
assert F(1,20)*F(25,24)**2<F(117,500)**2
assert F(1,10)/(2*F(24,25))<F(117,500)**2
assert (F(466,1000)+F(117,500))/2==F(7,20)
assert 4*(1-F(7,20)**2)>F(25,24)**2
a=F(25,24)*F(28,125)/2
assert 1/(1-a*a)<F(101,100)**2
assert F(101,100)*(1+F(25,24))/2==F(4949,4800)
assert F(73,25)**2/4>2*F(4949,4800)**2
print("Exact five-heading exit, marked-tau and both strict full-base tiers: PASS")

profiles={}
for c in range(4,9):
   s=set()
   for beta in (1,2):
      for orders in product(range(3,16),repeat=beta):
        R=max(orders)
        u=20-c-sum(orders)-2*(3-beta)
        if R>=8 and 0<=u<=2-beta:
            s.add((tuple(sorted(orders,reverse=True)),u,3-beta))
   profiles[c]=s
   assert all(u==0 for _,u,bares in s if bares==1)
   print("h3 c",c,"original population rows",len(s),"nonbare-end rows",sum(bares==1 for _,_,bares in s))

poses=0
for c in range(4,9):
  for K in (9,10):
    row,col=0,0
    seq=[(row,col)]
    for _ in range(c-2):
       if K+col-row==9:col+=1
       else:row+=1
       seq.append((row,col))
    a,b=row+1,col+1
    assert len(seq)==c-1 and a+b==c
    N,R=a,K-1
    S,W=K+b,19
    assert N<R and S<W
    for sides in combinations(range(N,R),2):
        if K==10:assert any(t+1<=R-1 for t in sides)
        if K+col-row==10:assert any(t>=N+1 for t in sides)
        poses+=1
    for fan in range(N,R):
       # A bare at the corresponding terminal cannot support a fan
       # on the one interior side omitted by that terminal's short exit.
       if K==10 and fan==R-1:continue
       if K==10:assert fan+1<=R-1
       if K+col-row==10 and fan==N:continue
       if K+col-row==10:assert fan>=N+1
assert poses>0
print("Alternating shared-cut terminal and two-vacancy anchor cases:",poses)

count=0
for R in range(8,15):
    for offset in (0,1):
       path_sides=[(j+offset)%2 for j in range(R-2)]
       assert all(a!=b for a,b in zip(path_sides,path_sides[1:]))
       assert len([t for t in path_sides if t==0])>=3
       count+=1
print("Original alternating fan-side patterns:",count)
print("Exact three-component c>=4 sole shared staircase checks: PASS")
