"""Rational checks for the heptagonal threshold. Standard library only."""
from fractions import Fraction
from collections import Counter
from itertools import combinations

def t(x): return Fraction(x,1000)
r0,r1 = t(618),Fraction(6181,10000)
assert r0**2+r0<1<r1**2+r1
assert t(447)**2*5<1 and 1+r0==t(1618)  # 2-r^2=1+r
assert t(1618)*t(619)>1 and 2-t(619)**2/t(1447)>t(1735)
assert (t(1735)*t(447))**2 > t(619)**2*t(1447)
f=lambda p:p**3-2*p*p-p+1
L,H=Fraction(5549,10000),t(555)
assert f(L)>0>f(H)
u0,u1=1/H,1/L
assert t(639)**2 < L**2/(4-u0*u0)
assert H**2/(4-u1*u1)<t(640)**2
assert t(398)<t(639)*(u0*u0/2-1) and t(640)*(u1*u1/2-1)<t(400)
assert t(220)<(u0**3-3*u0)/2 and (u1**3-3*u1)/2<t(225)
assert 1-H>t(667)**2 and t(1247)**2>1+H and r1*t(1247)<t(771)
assert t(866)**2<t(750)<t(867)**2
assert t(771)**2-t(250)<t(588)**2
assert t(639)**2+t(360)**2+2*t(639)*t(360)*t(220)>t(771)**2
assert t(639)**2+t(466)**2-2*t(640)*t(470)*t(225)>t(490)
assert t(640)**2+t(470)**2-2*t(639)*t(466)*t(220)<t(500)
assert t(500)<r0*r0*(1+L) and 1-t(490)<L
j=1/t(1261)
assert (1+j)**2*(1-(1+j)**2/4)>j*j
assert t(1261)**2<t(1591) and t(1591)*r1<1
assert 2*r0**2/(1+r0**2)>t(552)
assert (t(1591)+1)/4<t(805)**2
assert (4*r0**2-1)*(4*t(552)-1)>t(797)**2
assert 2*t(805)*t(203)/t(1797)<t(182)<1-t(805)
print('rational thresholds and interval checks passed')
cyc=[(i*(-3))%7 for i in range(6)]
arc=lambda x,y:min((x-y)%7,(y-x)%7)
assert sorted(range(6),key=lambda j:cyc[j])==[0,2,4,1,3,5]
assert Counter(arc(x,y) for x,y in combinations(cyc,2))=={1:5,2:5,3:5}
for hole in range(7):
    retained=set(range(7))-{hole}
    counts=Counter(arc(x,hole) for x in retained)
    assert counts=={1:2,2:2,3:2}
    for mid in range(14):
        distance=lambda x:min((2*x-mid)%14,(mid-2*x)%14)
        hits=[distance(x) for x in retained if distance(x)<=3]
        assert len(hits)>=2
        if len(hits)==2 and hits[0]==hits[1]:
            assert mid==2*hole and hits==[2,2]
print('heptagonal angular and chord checks passed')
