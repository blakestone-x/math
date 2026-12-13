"""Finite rational checks for 2241; not a test of geometric realizability."""
from fractions import Fraction as F
from itertools import combinations
if not __debug__: raise RuntimeError("enable checks")
r=g=F('.924')
K=F('.88')
c=F('.9707')
assert 2*F('1.048')**2 < F('1.868')**2
assert 1+r+2*g*K>3 and F('1.048')<2*c
assert min(4*g*(1+c),8*r*c*(1+c),4*g*(1+c)*(4*c*c-1))>F('6.21')
words=0
for H in range(13,44,2):
    # Coordinates in units of a=pi/H; traverse by H-1 units.
    angle=lambda u: (u*(H-1))%(2*H)
    for h in (2,3):
        for gaps in combinations(range(1,H),h-1):
            T=[0,*gaps]
            if min(v-u for u,v in zip(T,T[1:]+[H]))<3:continue
            words+=1
            A={angle(i) for i in range(H) if i not in T}
            ranges=set()
            for t in T:
                theta=angle(t)
                for mid,b in [(theta,2),(theta+H,1)]:
                    P=(mid-b)%(2*H)
                    R=(mid+b)%(2*H)
                    assert {P,R}<=A and (P,R) not in ranges
                    ranges.add((P,R))
                    assert all((mid+x)%(2*H) not in A for x in range(1-b,b))
                    assert not any((u-P)%(2*H) in (H-1,H+1)
                                   and (u-R)%(2*H) in (H-1,H+1) for u in A)
                    assert all((mid+x)%(2*H) not in {angle(v) for v in T}
                               for x in (-b,b))
            assert len(ranges)==2*h
            assert H-3*h-h+1>0
cases=0
for h in (2,3):
    A=13-h # worst allowed H for the final difference
    for q in range(1,h+1):
        for i in range(q):
            for l in range(q-i):
                for b in range(q-i-l):
                    tau=int(q==3 and i==0 and b==2)
                    assert b<2 or tau
                    j=A-3*q+i+1+b+l
                    assert j<=A-2*q
                    cost=-q+b+2*q+3*(h-q)+2*q+tau+3*i+int(i==2)
                    assert A+j+i-cost==2*A-3*q-3*h-i+1+l-tau-int(i==2)>=0
                    cases+=1
print("scalar guards OK; anchored deletion sets",words,"; endpoint budgets",cases)
