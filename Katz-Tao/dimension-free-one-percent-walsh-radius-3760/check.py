from fractions import Fraction as Q
from math import factorial

a,e=Q(201,200),Q(1,100)
y=Q(10201,20000)
assert Q(1,6)+y/(15*(1-y))<Q(1,4)
assert (1+Q(17,360))*(1+e)<1+Q(9,150)
assert Q(11,10)+((1+e)*Q(9,25)-Q(1,4))/3<Q(7,6)
assert sum(Q(11,10)**k/factorial(k) for k in range(6))>3
assert Q(7,6)*Q(9,25)+Q(3,2)*(1+e)*Q(7,6)**2<Q(5,2)
assert (a*Q(29,100)+e)**2<Q(1,10) and Q(29,100)**2>Q(1,12)
assert Q(1,3)-(1+e)/40-4*e>Q(67,250)
for t in (Q(1,4),Q(1)):
    assert Q(41,40)*t+Q(41,40)**2*(1+e)/(Q(67,250)+t/5)<Q(18,5)
assert Q(36,125)**2<Q(1,12) and (a+e/Q(36,125))**2<Q(4,3)
for x in (Q(36,125),Q(66,67)):
    assert (a+e/x)**2*(1+(a*x+e)**2/16)<Q(263,240)
assert Q(18,5)*(1+e)<Q(37,10)<4
print("Exact rational guards passed.")
