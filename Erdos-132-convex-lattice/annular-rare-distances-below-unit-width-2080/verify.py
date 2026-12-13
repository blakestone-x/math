"""Scalar rectangle certificate. Arithmetic: exact fractions, integer square roots."""
from fractions import Fraction as F
from math import isqrt
def sq(x): return x*x
def rt(x):
    b=10**10
    return F(isqrt(x.numerator*b*b//x.denominator),b)
def f(s): return F(70,100)-F(34,100)*s
def g(s): return F(140,100)+F(90,100)*s
c=F(128,100)
k=F(1732,1000)/(8*F(22,7))
m=100
for i in range(m):
    l=F(i,4*m); h=F(i+1,4*m)
    w=rt(1-h); W=rt(1-l)+F(1,10**10)
    U=1/(k*(18-h)-h*W)
    assert U< F(101,100)
    # upper span and near guard at worst radius
    assert sq(c)*(1+W*h*U)**2+W*W*h*U*U < sq(g(l))
    assert sq(g(h))*h<1
    assert sq(2*f(l)*(1+W*h*U)) < F(18,10)**2*F(3,4)*(1-f(l)**2*h*U*U/4)
    assert f(l)*U<g(l)
    for j in range(m):
        a=U*j/m; A=U*(j+1)/m
        Q=1-W**3*A-W**4*h*A*A/4
        assert Q>0
        z=w+w*w*l*a/2; Z=W+W*W*h*A/2
        assert max(sq(z-f(l)**2*A),sq(Z-f(h)**2*a)) < Q*(4*f(h)**2-h)
        assert max(sq(g(l)**2-Z*A),sq(g(h)**2-z*a)) < Q*(4*g(l)**2-h*A*A)
print(m*m, 'rectangles, all scalar inequalities certified')
