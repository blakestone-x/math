from fractions import Fraction as F
def coeff(p,q,r,v):
    p,q,r,v=map(F,(p,q,r,v))
    a=(p+r)/2
    b=(2*p*a+q-3*a*a)/2
    c=(p*(2*b+a*a)+q*a-v-6*a*b-a**3)/2
    return a,b,c
assert coeff(2,5,F(5,3),10)==(F(11,6),F(9,8),F(-110,27))
assert coeff(4,0,F(-2,3),0)==(F(5,3),F(5,2),F(20,27))
assert coeff(0,2,F(4,3),0)==(F(2,3),F(1,3),F(-4,27))
assert coeff(1,0,F(-1,3),0)==(F(1,3),F(1,6),F(1,27))
print('4 exact cubic coefficient fixtures passed')
