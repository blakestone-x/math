"""Exact scalar comparisons for the three-label and two-label obstructions."""
from fractions import Fraction as F
def v(x):return F(str(x))
def sq(x):return x*x
def cos(x):return 1-x*x/2
def sinc(x):return 1-x*x/6
def arc(x,max_angle):
    assert 0<x<1 and sq(x)<sq(max_angle)*(1-sq(x))
z=F(1,5_000_000)
# Bounds on cone derivatives, radial span, and tangent projection.
assert 3*F(1,120)+v(.09)/2==v(.07)
assert 9*z/2+v(.09)*v(.70)<v(.064)
for u,dH,dP in [(.07,1.003,.071),(.013,1.001,.014),(.002,1.001,.0021)]:
    u=v(u)
    assert sq(v(dH))*(1-u*u)>1 and sq(v(dP))*(1-u*u)>u*u
assert v(1.003)*v(.70)+3*v(.071)<v(.92)
assert 3*(1-sq(v(.92)))/2>v(.064)
print('broad degree and cone guards PASS')
assert 1-F(9,300**2)>sq(v(.999)*(1+3*z))
assert sq(v(1.01))*(1-sq(v(.006)/2))>1
for k,lo,hi,delta,tau,p,q,M,N,ang,s,c,lo1,hi1 in [
(2,300,.006,.065,.014,250,.075,249,.076,.051,.13,.32,120,.09),
(1,2000,.001,0,.0021,1200,.0058,1199,.0059,.0056,.011,.032,300,.006)]:
    hi,delta,tau,q,N,ang,s,c,hi1=map(v,(hi,delta,tau,q,N,ang,s,c,hi1))
    arc(F(3,lo)+hi/2,tau)
    t=v(1.001)*delta+tau*3
    assert 9+t*t<sq(v(3.01)) and t+hi*v(1.01)*v(3.01)<s
    arc(s,v(.14))
    assert p*sinc(p*z/2)>M and 3*z+(1+3*z)*q<N
    assert M<lo and hi<N and M-v(3.01)>lo1 and N+v(3.01)*z<hi1
    arc(F(3,M)+N/2,ang)
    assert s+v(3.01)*ang+sq(v(3.01))/(2*M)<c
    assert v(.999)*lo>p
    assert v(.9)*lo>delta+v(3.01)
    assert cos(tau+ang)>v(.9)
    print('siblings, common neighbors, sector bounds PASS k =',k)
assert cos(v(.028))>v(.9)
assert cos(v(.14))>v(.9) and v(.9)>v(3.01)/(2/z)
assert cos(2*v(.14)+v(.075))>0
# Line-segment thresholds in the two stages.
assert 4*(6+9*z)<sq(v(4.90))
assert 250*z<v(.002)
assert v(.011)-v(.00606)>v(.0049) and v(.068)+v(.00606)<v(.075)
assert 1200*z<v(.0023)-v(.00101)
assert v(.0046)+v(1.021)*v(.001)<v(.0057)<v(.0058)
for step in [v(.0049),v(.0023)]:
    assert sq(step*sinc(step/2))>sq(v(4.90))*z
print('array signs and line segments PASS')
q=199_999_999/(8*F(22,7))
assert v(.66)**2+F(9,16)<1
assert q*v(.66)>5_000_003 and q*v(.00094)>7000
assert 3*z+v(.00094)*(1+3*z)<v(.001)
assert 3400*v(.66)*sinc(3400*v(.66)*z/2)>2000*(1+3*z)
print('population lift PASS')
