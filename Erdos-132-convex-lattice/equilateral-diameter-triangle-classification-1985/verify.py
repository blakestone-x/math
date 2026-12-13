"""Exact scalar and contact-count checks; the argument is analytic."""
from fractions import Fraction as F
from math import isqrt

M = 10**8
def root(n):
    k = isqrt(n*M*M)
    return F(k, M), F(k+1, M)

t0, t1 = root(3)
g0, g1 = root(5)
q0, q1 = (g0-1)/2, (g1-1)/2
r = F(2,25)
assert q0 > 1/t0 and (1+q0)/2 > F(4,5)
assert F(1,3)+r*r+r/t1 > (3-g0)/2
assert 4*F(22,7)/12 < t0  # 4 sin(15 degrees) < sqrt(3)
assert F(4,15)>2*r and 2*F(22,7)/15 < F(1,2)
print("rational separation checks passed")

# Arithmetic modulo q^2+q-1, using values a+bq.
def add(P,Q):
    return (P[0]+Q[0], P[1]+Q[1])

def mul(P,Q):
    a,b = P
    c,d = Q
    return (a*c+b*d, a*d+b*c-b*d)

o,q = (1,0),(0,1)
v = add(o,q)
assert mul(q,v)==o
# y=2 cos(6 deg)=sqrt(3)(1+q)/2 + sin(36 deg).
# In 1-sqrt(3)y+qy^2 the mixed radical coefficient and
# constant are q(1+q)-1, 1-3(1+q)/2+q(1+(1+q)^2/2).
half = (F(1,2),0)
value = add(add(o,mul((F(-3,2),0),v)),mul(q,add(o,mul(half,mul(v,v)))))
assert value==(0,0)
print("lambda quadratic identity passed")

for b in range(3,10001):
    n=b+5
    assert 3+b+3==n+1
    assert 5+(n+1)+5+(2*b-6)+(2*b-2)+2+b*(b-1)//2==n*(n-1)//2
    assert 6<=n
print("all pair classes sum correctly for 3 <= b <= 10000")
