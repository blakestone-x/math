"""Rational diagnostics for the rank comparisons in Section 2."""
from fractions import Fraction as F
from math import comb

def shift(p,x):
    return [sum(F(p[j])*comb(j,i)*x**(j-i) for j in range(i,len(p)))
            for i in range(len(p))]

s=F(22,49)
assert 1-s**2/2+s**4/24-s**6/720>F(9,10)
assert F(19,5)*F(11,20)**2>1
assert F(19,5)*F(4,5)**2>F(4,3)**2
for p in [[3,-2,-8,8],[1,-7,0,32,-24,-32,32]]:
    assert min(shift(p,F(9,10)))>0
assert (F(11,20)**2+2*F(9,10)*F(11,20)
        -(8*F(9,10)**3-6*F(9,10)+1))<0

# All checked polynomial identities have degree at most nine.
for i in range(11):
    c=F(i,10)
    P=4*c*c-2*c-1
    Q=8*c**3-6*c+1
    assert Q+1==(2+2*c)*(2*c-1)**2
    assert P*P+2*c*P-Q==8*c*(c-1)*(2*c*c-1)
    b3,b5=2*c-1,8*c**3-8*c**2-2*c+3
    # Substitute u^2 = Q-2cu in the squared mixed comparison.
    assert 1-(1+2*c)*Q==-4*c*(c+1)*P
    for b,z in [(b3,4*c**3-3*c),(b5,16*c**5-20*c**3+5*c)]:
        assert 2*z+(1+2*c)*2*c==4*c*(c+1)*b
    scaled=lambda b:P*P+2*c*P*b-Q*b*b
    assert scaled(b3)==-16*c*(c-1)**2*(2*c*c-1)
    assert scaled(b5)==8*(1-c)*(2*c*c-1)*(
        32*c**6-32*c**5-24*c**4+32*c**3-7*c+1)
print('PASS exact identities at 11 nodes; shifted signs and rational margins.')
