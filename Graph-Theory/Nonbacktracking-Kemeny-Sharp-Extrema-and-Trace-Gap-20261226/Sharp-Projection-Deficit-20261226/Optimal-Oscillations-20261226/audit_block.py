from fractions import Fraction as Q
from sympy import Rational as F, symbols, cancel, expand, fraction

# Small-degree caps.
assert 4*Q(65,10000)*Q(3,4) > Q(138,1000)**2
assert 4*Q(6,1000)*(Q(1,4)+Q(6,13)) > (Q(6,13)*(Q(1,3)+Q(39,1000))-Q(1,24))**2
assert 4*Q(11,8)*Q(13,1000)>Q(267,1000)**2
def diff(D):
    y = Q(3, 2*D+1)
    return Q(267-13*D,1000)-(Q(5,6)-Q(3,4)*y)*y
print("D=3 through 10 endpoint differences", [diff(D) for D in range(3,11)])
print('min',min(diff(D) for D in range(3,11)))
assert min(diff(D) for D in range(3,11)) == Q(211,24500)
P,v = symbols("P v")
u = (1-v)*P**2/(2-P)**2
s = P+(2-P)*u
L = F(5,6)*(s*s-2*u)-F(3,4)*(s**3-3*s*u)-(2-P)*u/3-P**2/4
rhs = P*(3*P**2-22*P+14)+(4-5*P)*(14-25*P)*v+P**2*(47-64*P)*v**2+9*P**4*v**3
assert cancel(12*(2-P)**3*L/P**2-rhs)==0
print("symmetric polynomial identity OK")
for r in range(3):
    m = v + (8 if r==0 else 7)
    t = 3*m+r
    k = m+r
    gap = (t-3)/6 - F(13,1000)*t - (k-2)*(k-3)/(6*k)-m/12-6*m*(t-3)/t**2
    print(r, fraction(cancel(gap)))
