"""Exact rational diagnostics for the critical short-rank bound."""
from fractions import Fraction as F
from itertools import product
Q = lambda v: F(str(v))
s,t=F(173205,100000),F(173206,100000)  # sqrt(3)
z,Z=F(81649,100000),F(81650,100000)   # sqrt(2/3)
assert s*s<3<t*t and z*z<F(2,3)<Z*Z
M=1-z
assert M<Q(.184)
assert Q(.99)**2<1-M*M/4
assert M/(4*(1+Q(.99)))<Q(.024)
assert s/2-Q(.024)>Q(.84) and Q(.84)*s>1
assert 2/s+2*M<Q(1.524)
assert 1-Q(1.524)**2/2>-F(1,5)
assert F(21,5)>4
assert (1+4*Q(.09))/(2+Q(1.68)*Q(.09))<Q(.633)
assert (1-Q(.633)**2)*s>1
for x in [Q(.09),Q(.184)]:
    assert (1+4*x)**2<12*s*x
assert 2-Q(1.184)*t/2>t/2
assert (F(7,3)-(1+2*M)**2)*s/4>Q(.2)
assert t/8+15*M/8<1/t
assert z-F(1,3)>Q(.48)
assert F(1,2)+3*(Q(.48)*(t/4-2)+t/4)<0
assert 1+z>Q(1.816) and 1/t>Q(.577)
assert Q(.816)**2<1-Q(.577)**2
assert Q(.979)**2<1-Q(.2)**2
delta = Q(1.816)+3*(Q(.2)*Q(.816)+Q(.577)*Q(.979))-4
assert delta>0 and s>8*M
print('Strict scaled projection residual >',delta)
count=0
for labels in product(range(3), repeat=2):   # 0: ≤2m, 1: ≤4m only, 2: >4m
    if 0 in labels and 2 not in labels: continue
    for shared in product(range(4), repeat=2):
        if any(l==2 and c for l,c in zip(labels,shared)): continue
        assert sum(shared)+labels.count(0)<=6
        count+=1
print('Admissible opposite-side charge rows:',count)
print('PASS; numerical and local charge diagnostics only')
