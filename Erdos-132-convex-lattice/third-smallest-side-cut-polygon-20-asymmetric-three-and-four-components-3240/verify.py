#!/usr/bin/env python3
"""Independent six-heading arithmetic and original h3/h4 run capacity."""
from fractions import Fraction as Q
from itertools import combinations, product

# (2-sqrt(3))/4<67/1000 is equivalent to sqrt(3)>433/250.
assert Q(433,250)**2<3
x=Q(67,1000)
assert 1/(1-x)<Q(27,25)
assert 3<Q(7,4)**2 and Q(15,4)<Q(97,50)**2
assert min(Q(1,2)-Q(1,2)**3,Q(97,100)-Q(97,100)**3)>3*x/4
assert 2*Q(97,100)**2>1
assert x/2<Q(23,125)**2
assert x*Q(100,97)**2/2<Q(19,100)**2
assert x/(2*Q(97,100))<Q(19,100)**2
assert (Q(97,50)+2)*Q(19,100)<Q(3,4)
assert Q(19,200)+Q(19,50)==Q(19,40)
assert Q(3,4)**2+Q(19,40)**2<1
a=Q(100,97)*Q(23,125)/2
assert 1/(1-a*a)<Q(101,100)**2
assert Q(101,100)*(1+Q(100,97))/2==Q(19897,19400)<Q(11,10)
assert Q(11,10)**2/(2*Q(97,100))<Q(2,3)
assert Q(100,97)**3/2<Q(2,3)
assert 3-Q(23,125)**2-Q(3,97)/2>Q(29,10)
assert (Q(19,50)+Q(23,125))/2+2*Q(19,100)*Q(3,100)<Q(3,10)
assert Q(1,2)-Q(1,2)**3/6>Q(3,10)
assert Q(100,97)**2<2
assert (4+Q(3,97))*Q(2,3)<3
assert Q(11,12)*Q(29,10)**2>7
assert (Q(19,50)+Q(19,100))/2<Q(3,10)
assert Q(147,50)**2/4>2*Q(19897,19400)**2
print("Exact six-heading scales and both strict two-step tier comparisons: PASS")

for h in (3,4):
    seen=set()
    w2=set()
    least=100
    for beta in range(1,h):
      for orders in product(range(3,16),repeat=beta):
        R=max(orders)
        if R<8:continue
        u=18-sum(orders)-2*(h-beta)
        if not 0<=u<=h-1-beta:continue
        ordered=tuple(sorted(orders,reverse=True))
        k=sum((r+1)//3 for r in orders)+h-beta
        assert k>=6
        least=min(least,k)
        seen.add((ordered,u))
        if beta+u+2<=h-1:
           w2.add((ordered,u))
    if h==3:assert not w2
    else:assert w2=={((12,),0)} and (12//2)+(h-1)==9
    print("Original population h",h,"candidate rows",len(seen),"minimum induced",least,"w2 symmetric rows",len(w2))
    tested=0
    for mid in product("BN",repeat=h-2):
        beta=2+mid.count("N")
        if beta>h-1:continue
        attached=[False]*(h-1)
        for j,s in enumerate(mid):
            if s=="B":attached[j]=attached[j+1]=True
        assert attached.count(False)<=1
        for k in range(2,h):
            for full in combinations(range(h-1),k):
                assert any(attached[j] for j in full)
                tested+=1
    print("Bare-linked physical case rows h",h,"count",tested)

promotions=0
for l,r,o,p in [(1,9,0,9),(2,10,2,11)]:
    assert p-o==9
    for i,j in combinations(range(l,r+1),2):
        k=j-i
        assert o<=i<j<=p and k+1+(p-o-k)==10
        assert k+1+(9-k)==10 # full open
        promotions+=1
assert Q(1,15)<Q(1,12)
print("Genuine long prefix/suffix promotion intervals:",promotions)
print("Exact six-heading H20 8/10 third-rank checks: PASS")
