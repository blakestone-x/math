"""Exact rational endpoint controls for the circular-sector profile."""
from fractions import Fraction as F

def plus(*xs):
    return sum(x[0] for x in xs),sum(x[1] for x in xs)
def scale(x,c):
    p,q=c*x[0],c*x[1]
    return min(p,q),max(p,q)
def point(x):
    return x,x
def sq(x):
    assert x[0]>=0
    return x[0]**2,x[1]**2
def atan_small(x,n=20):
    assert abs(x)<1
    if x<0:
        return scale(atan_small(-x,n),-1)
    base=sum((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n))
    edge=base+(-1)**n*x**(2*n+1)/F(2*n+1)
    return min(base,edge),max(base,edge)

PI=plus(scale(atan_small(F(1,5)),16),
        scale(atan_small(F(1,239)),-4))
assert F(314159,100000)<PI[0]<PI[1]<F(22,7)
def atan(x):
    assert x>0
    return plus(scale(PI,F(1,4)),atan_small((x-1)/(x+1)))
def area_length(r):
    u,v=atan(r),atan(1/r)
    A=scale(plus(u,scale(v,r*r),point(-r)),F(1,2))
    return A,scale(v,r)

# Acute-sector fit threshold: A(tan(pi/6)) - pi/24 =
# 7pi/72 - 1/(2 sqrt(3)); H(tan(pi/6)) = 4pi/(9 sqrt(3)) - 1/3.
assert F(173,100)**2<3<4
assert 7*PI[0]/72>F(50,173)
assert 4*PI[0]/18-F(1,3)>F(1,4)
assert PI[1]**2<12
print("exact fit and ratio comparisons at opening pi/6")

lo,hi=F(1447393,10**6),F(1447396,10**6)
a,l=area_length(lo);b,h=area_length(hi)
assert a[1]<PI[0]/8<PI[1]/8<b[0]
assert F(875080,10**6)<l[0]<h[1]<F(875081,10**6)
print("quarter-disk half split: 0.875080 < length < 0.875081")

lo,hi=F(9583206,10**7),F(9583208,10**7)
a,l=area_length(lo);b,h=area_length(hi)
assert sq(l)[0]>8*sq(a)[1] and sq(h)[1]<8*sq(b)[0]
assert F(109326,10**5)<4*a[0]<4*b[1]<F(109328,10**5)
print("critical opening: 1.09326 < beta_* < 1.09328 radians")
