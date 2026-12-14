from fractions import Fraction as F
from math import isqrt

assert __debug__
D=10**12
def I(a,b=None): return F(a),F(a if b is None else b)
def add(*args): return sum(x[0] for x in args),sum(x[1] for x in args)
def sub(a,b): return a[0]-b[1],a[1]-b[0]
def mul(a,b):
    xs=[x*y for x in a for y in b]
    return min(xs),max(xs)
def div(a,b):
    assert b[0]>0
    return mul(a,(1/b[1],1/b[0]))
def sq(a):
    assert a[0]>=0
    return a[0]**2,a[1]**2
def rt(a):
    assert a[0]>=0
    def m(x):
        n=x*D*D
        return isqrt(n.numerator//n.denominator)
    return F(m(a[0]),D),F(m(a[1])+1,D)
def atan(x,n=8):
    s=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    t=s+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(s,t),max(s,t)
def high(x,threshold=3):
    assert x[0]>threshold,(x,threshold)

pi=sub(mul(I(16),atan(F(1,5))),mul(I(4),atan(F(1,239))))
s3=rt(I(3))
g=add(div(pi,I(6)),div(s3,I(4)))
W=sub(I(6),mul(I(4),g))
a=div(W,I(4))
area0=div(I(1),pi)
high(W,2); high(a,area0[1])
high(sub(I(4),g)); assert pi[0]>3 and pi[1]<4
qcoef=div(I(F(7,5)),rt(I(".83")))
high(qcoef,F(3,2))
cap=lambda z:rt(mul(pi,z))
cap2=lambda z:add(div(pi,I(2)),cap(sub(z,div(pi,I(4)))))
debit=lambda z:mul(I(".9"),mul(rt(div(pi,a)),z))
for k in (1,2,3):
    c=div(add(I(1),mul(I(k-1),rt(I(2))),rt(I(k))),I(2*k))
    high(c,F(9,10))
high(mul(I(".9"),cap(a)),1)
print("corner reflection, mass debit and one-/two-span guards PASS")

for z in (I(0),area0):
    high(add(I(2),mul(qcoef,rt(sub(a,z))),cap(z)))
high(add(W,cap(a)))
for z in (a,div(I(4),pi)):
    high(add(sub(mul(I(3),a),z),I(".7"),cap(z)))
for z in (a,mul(I(2),a)):
    high(add(I(1),mul(qcoef,rt(sub(mul(I(2),a),z) if z==a else I(0))),debit(z)))
print("one spanning Y endpoint bounds PASS")

high(add(I(2),mul(I("1.5"),rt(a))))
high(add(mul(I(3),a),I("1.4")))
z=I(F(1,4))
high(add(I("1.7"),sub(mul(I(2),a),z),mul(I("1.5"),rt(z))))
high(add(I("1.7"),mul(I("1.5"),rt(mul(I(2),a)))))
assert z[1]<area0[0]<a[0]
print("two spanning Ys endpoint bounds PASS")

beta=sub(div(mul(I(2),pi),I(9)),div(I(1),mul(I(2),s3)))
gamma=sub(div(mul(I(4),pi),mul(I(3),s3)),I(1))
assert beta[0]>0 and gamma[0]>0 and a[0]>beta[1]
for z in (I(0),I(1)):
    high(add(I(2),mul(gamma,z),cap(sub(a,mul(beta,sq(z))))))
high(sub(mul(I(2),a),mul(beta,I(F(1,16)))),1)
assert pi[1]/4<1<pi[0]/2
high(cap2(I(1)),2)
for z in (I(F(1,4)),I(1)):
    high(add(I(1),mul(gamma,z),cap(sub(mul(I(2),a),mul(beta,sq(z))))))
print("spanning lens endpoint bounds PASS")
