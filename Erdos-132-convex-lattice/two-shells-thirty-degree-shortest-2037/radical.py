"""Exact six-degree resonance: no pi or use of the original trig series."""
from fractions import Fraction as F
from math import isqrt

u=10**14
def sq(x):
    j=isqrt(x.numerator*u*u//x.denominator)
    assert F(j,u)**2<=x<F(j+1,u)**2
    return F(j,u),F(j+1,u)
def root(a):
    return sq(a[0])[0],sq(a[1])[1]
def plus(a,b):return a[0]+b[0],a[1]+b[1]
def minus(a,b):return a[0]-b[1],a[1]-b[0]
def dot(a,b):
    terms=[x*y for x in a for y in b]
    return min(terms),max(terms)
def div(a,b):
    assert b[0]>0
    return dot(a,(1/b[1],1/b[0]))
def con(a):return F(a),F(a)
def square(a):return dot(a,a)
def double(a):return minus(dot(two,square(a)),one)
one,two,four=map(con,[1,2,4])
r3,r5=sq(F(3)),sq(F(5))
# c=cos(6)=cos(36-30) and s=sin(6).
C=div(plus(one,r5),four)
S=root(minus(one,square(C)))
c=div(plus(dot(C,r3),S),two)
s=div(minus(dot(S,r3),C),two)
assert 0<s[0]<s[1]<1 and 0<c[0]<c[1]<1
t=minus(c,dot(r3,s))
assert F(4,5)<t[0]<t[1]<1
# z is the outer chord at four gamma. Compare cosines to avoid inverting angles.
A=double(double(c))
Z=dot(two,minus(one,A))
assert 0<Z[0]<Z[1]<t[0]**2
B=minus(one,div(Z,dot(two,square(t))))
W=div(minus(plus(one,square(t)),Z),dot(two,t))
assert 0<B[0]<B[1]<A[0]<A[1]<W[0]<W[1]<1
sinB=root(minus(one,square(B)))
test=plus(dot(B,c),dot(sinB,s))
assert test[0]>W[1]
print("six-degree resonance via radicals: 0<omega<4g<inner<omega+g")
print("strict lower cosine margin in millionths",int(10**6*(test[0]-W[1])))
# Numerical algebra for all other estimates, with pi < 22/7 and pi>3.
assert F(2*22,7*19)<F(1,3)
assert F(1,2)**2< F('.516')**2<2-r3[1]<2-r3[0]<F('.52')**2<F(1,2)
assert F('.516')*F('.66')>F('.34')
assert F('.65')*(1+F('.52'))<1
assert F('.65')**2*(1+r3[0])**2>3
assert 2+1/F('.65')<2+r3[0]
assert F('.65')*(1-F(22,7*12)**2/6)>F(1,2)
print('short and lift guards: PASS')
