"""Exact rational enclosures for the six-degree resonance and auxiliary guards."""
from fractions import Fraction as F
from math import factorial

# Machin's identity, with alternating arctangent bounds.
def atan(q,n):
    return sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(n))
lo=16*atan(5,6)-4*atan(239,3)
hi=16*atan(5,7)-4*atan(239,2)
assert F('3.14159') < lo < hi < F('3.14160')
s0,s1=F('1.73205'),F('1.73206')
assert s0*s0 < 3 < s1*s1
assert F('.516')**2 < 2-s1 < 2-s0 < F('.52')**2
assert F('.516')*F('.66') > F('.34')
assert F('.65')**2*(1+s0)**2 > 3
assert 1/F('.65') < s0
assert 1-(hi/12)**2/6 > F('.98')

def trig(k,parity):
    a,b=lo*k/30,hi*k/30
    assert 0<a<b<1
    def partial(x,n):
        return sum((-1)**j*x**(2*j+parity)/factorial(2*j+parity)
                   for j in range(n))
    # Sine increases and cosine decreases on (0,1).
    l=partial(a if parity else b,4)
    u=partial(b if parity else a,5)
    assert 0<l<u<1
    return l,u

def chord(k):
    a,b=trig(k*F(1,2),1)
    return 2*a,2*b

s,S=trig(1,1)
c,C=trig(1,0)
t,T=c-s1*S,C-s0*s
assert F('.8')<t<T<1
z,Z=chord(4)
assert F('.415')<z<Z<F('.416')
assert (1-t)**2+T*chord(F('3.95'))[1]**2 < F('.415')**2
assert (1-T)**2+t*chord(4)[0]**2 > F('.416')**2
assert t*chord(F('4.95'))[0] > F('.416')
print('Rational trig guards and radius: PASS')
print('L(3.95g) < .415 < C(4g) < .416 < min(L(4g),T(4.95g)): PASS')
