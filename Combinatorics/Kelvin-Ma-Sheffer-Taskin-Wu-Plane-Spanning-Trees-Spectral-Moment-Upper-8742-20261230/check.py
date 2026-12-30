from fractions import Fraction as F
from math import factorial

def exp_pos(t, terms=60):
    assert t>=0 and t < terms+2
    lo=sum(t**j/F(factorial(j)) for j in range(terms+1))
    first=t**(terms+1)/F(factorial(terms+1))
    hi=lo+first/(1-t/F(terms+2))
    return lo,hi

def exp_bounds(t):
    if t>=0:return exp_pos(t)
    lo,hi=exp_pos(-t)
    return 1/hi,1/lo

def root_bounds(t,k,bits=100):
    assert t>=0 and k>=1
    lo=F(0);hi=max(F(1),t)
    for _ in range(bits):
        mid=(lo+hi)/2
        if mid**k<=t:lo=mid
        else:hi=mid
    return lo,hi

D=F(37,4)
mu=F(53793,10000)
T=F(300,11)
alpha=F(17,4)
elo,ehi=exp_bounds(F(2)/D-1-F(335,16416))
slo,shi=root_bounds(F(5,6),2)
Llo,Lhi=D*elo*slo,D*ehi*shi
# sqrt of 5/6 and exp enclosed; take 8th root of the 17th power.
p_lo,_=root_bounds(Llo**17,8,bits=160)
assert p_lo>mu
_,ehi2=exp_bounds(F(68)/D)
upper17=ehi2*Lhi**17*T**13/(1-mu/p_lo)**8
assert upper17 < F(8742,100)**17
print('lambda enclosure',float(Llo),float(Lhi))
print('lambda^(17/8) lower',float(p_lo))
print('B^17/(87.42^17) upper',float(upper17/F(8742,100)**17))
print('PASS: B < 87.42 by exact rational inequality')

