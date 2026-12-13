"""Rational arithmetic checks for the small-gap proof."""
from fractions import Fraction as Q
q=lambda s: Q(str(s))
a=q(.04)
D=q(1.002)
d=q(.998)
assert 1/(1-2*a*a)<D**2
assert 1/(1-2*a*a)<q(1.004)
assert 1/(1-2*a*a)-1<q(.0033)<1-d*d
assert 1/(2*D)>q(.499)
assert q(.999)**2<1-D**2*(a/2)**2
assert Q(1,1)/(q(.999)*2)<q(.501)
assert 4*D*q(.501)*(a/2)*(2*a)<q(.005)
assert 1-2*a*a/6>q(.998) and 1-a*a/2>q(.999)
assert 4*D*q(.501)*q(.27)**2<q(.995)
assert q(.995)*q(.999)**2>q(.99)
assert q(.99)*Q(3,2)>1
assert D*a<q(.041)
assert q(.082)**2<d
assert q(1.995)/(2*D)>q(.99)
assert q(.997)**2<d*d-q(.041)**2/4
assert q(.0033)/q(.997)<q(.004)
assert (1-q(.041)**2/2)-a/2>q(.95)
assert q(.99)*(2*q(.95)-q(.004))>1
assert q(1.995)*q(.999)**2>q(1.99)
assert 2/q(.999)**2<q(2.01)
g=q(.499)/q(.501)*q(.998)**2
assert g>q(.99) and 1/g<q(1.01)
F=lambda r,k:r*(2+(1+k)*r)/(2*(1+r))
assert F(q(.8),q(2.01))<q(.99)
assert F(q(.84),q(1.99))>q(1.01)
assert q(.999)**2*q(1.99)**2/(8*q(1.004))>q(.49)
assert (1-q(.49)*q(.80))*(1+q(2.01)*q(.84))/((1+q(.80))*q(.998))<q(.92)
assert Q(22,7)/a<79 and 4+1+79+28==112
print("rational guards: pass")
