"""Rational diagnostics for the centerless small inner radius outer-gap argument. Standard library only.
"""
from fractions import Fraction as F
from math import factorial

def rat(x): return F(str(x))
class I:
    def __init__(self,l,h=None):
        self.l=rat(l)
        self.h=rat(l if h is None else h)
        assert self.l<=self.h
    def __add__(self,z):
        z=interval(z)
        return I(self.l+z.l,self.h+z.h)
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,z): return self+(-interval(z))
    def __rsub__(self,z): return (-self)+z
    def __mul__(self,z):
        z=interval(z)
        p=[x*y for x in (self.l,self.h) for y in (z.l,z.h)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def inv(self):
        assert self.l>0
        return I(1/self.h,1/self.l)
    def __truediv__(self,z): return self*interval(z).inv()
    def __rtruediv__(self,z): return interval(z)*self.inv()
    def __lt__(self,z): return self.h<interval(z).l
    def __gt__(self,z): return self.l>interval(z).h
    def __repr__(self):
        # Display only; not used for tests.
        return '[%.7f,%.7f]'%(float(self.l),float(self.h))
def interval(x): return x if isinstance(x,I) else I(x)
def sq(x): return x*x

# Machin, alternating truncations
def atan_r(q,k):
    return sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(k+1))
pi=I('3.1415926535','3.1415926536')
assert pi.l<16*atan_r(5,9)-4*atan_r(239,4)
assert pi.h>16*atan_r(5,10)-4*atan_r(239,3)
rt=I('1.7320508075','1.7320508076')
assert rt.l**2<3<rt.h**2
def trig(x,a,k):
    return sum((-1)**j*x**(2*j+a)/factorial(2*j+a) for j in range(k+1))
def s(deg):
    deg=interval(deg)
    assert 0<=deg.l<=deg.h<=90
    x=deg*pi/180
    return I(trig(x.l,1,7),trig(x.h,1,8))
def c(deg): return s(90-interval(deg))



from itertools import combinations,product
from math import comb
from collections import Counter

# Rational scalar facts used in the sector split and the angle tests.
assert 2/(2+rt)<I('.54')
assert (1+2/(2+rt))/2<s('50.5')
assert (1+1/(1+rt))/2<s(45)
assert 6*9*pi/180<1
assert sq(pi/3)*(1-sq(I('.77')))>sq(I('.54'))
assert I(trig(F('.73'),1,7))>F(2,3)
assert (2+rt)*101*pi/180+2<9
assert I('4.38')*rt<8 and F('4.38')*F('1.59')<7
assert 2*(1+rt)*s('18.5')>rt and 8*s(18)>rt
assert 4*101*pi/180<8
assert 8*sq(s(18))+1<sq(2*c(36))
assert I('.85')<1/(2*s(36))<I('.86')
assert 4*s(14)<1 and s(29)<I('.5')
assert 1+I('1.86')*I('.86')<sq(2*c(36))
assert 4*s(15)>1 and 16*sq(s(15))<5-2*rt
assert 1+1/rt<I('1.59')
assert 4*pi/rt<8
assert 4*F(7,3)*sq(s(19))<1 and 4*F(7,3)*sq(s(34))<3
assert 2*rt*s('16.5')<1<2*rt*s(17)
assert 2-(2-rt)*3*rt>0
assert 3*33>240-2*(90-17) and 60<2*33 and 90-17-30>34
print('Sector, angle and far-label scalar inequalities: PASS')

def gap(i,j,n):
    return min((i-j)%n,(j-i)%n)
runs=0
for theta in range(60,102):
    for beta in range(theta+1,181):
        old={0,beta}
        X={(2*beta)%360,(-beta)%360}-old
        T={w for w in range(360) if w not in X|old and
           all(gap(w,a,360)<=theta for a in old)}
        J={w for w in T if 360-theta<=w<=beta+theta}
        H={w for w in T if beta-theta<=w<=theta}
        assert H|J==T
        assert all(gap(x,y,360)>theta for x in H for y in J)
        if X:
            P=(2*beta)%360
            left={x for x in H if gap(P,x,360)<=theta or gap(P,x,360)==beta}
            assert all(x==3*beta-360 or x<=2*beta+theta-360 for x in left)
        runs+=1
print('Discrete diameter brackets:',runs)

rows=0
for a,b,c0 in product(range(1,13),range(1,7),range(1,11)):
    n=a+b+c0
    if n<19: continue
    rows+=1
    if b<=4:
        assert 2*(n+1)>a+c0-1+comb(b,2)+4*b
    else:
        assert 3*(n+1)>a+c0-1+comb(b,2)+2*a
        if b==5:
            assert 2*(n+1)-(a+c0-1)-4*b>=7
            if 2*(n+1)<=a+c0-1+10+2*a:assert a>=9
        else:
            if 2*(n+1)<=a+c0-1+6+2*a:assert a>=11
    if c0<=8 and b==3:assert a>=8
    if c0<=9 and a<=6:
        assert b>=4 and a>=4 and c0>=7
        if b==4:assert a==6
        if a==4:assert (b,c0)==(6,9)
print('Population rows:',rows)

tests=0
for h in (5,6):
    # In the two-class grid, omission of one position still leaves
    # both alternating types of adjacent pairs.
    for missing in range(-1,2*h):
        P=set(range(2*h))-{missing}
        assert {i%2 for i in P if (i+1)%(2*h) in P}=={0,1}
        tests+=1
print('Near-full alternating position sets:',tests)

rows=Counter()
for b in range(3,7):
    for B in combinations(range(6),b):
        steps=[(B[(i+1)%b]-B[i])%6 for i in range(b)]
        if steps.count(1)<2: continue
        rows[(b,max(steps))]+=1
        if b==3:assert sorted(steps)==[1,1,4]
        if b==4:assert max(steps)<=3
        if b>=5:assert max(steps)<=2
        if b>=4:assert any(gap(i,j,6)==3 for i,j in combinations(B,2))
        if b>=5:
            assert any(gap(i,j,6)==2 for i,j in combinations(B,2))
print('Hexagonal unit-gap patterns:',sorted(rows.items()))

checks=0
# All boundary directions and one open cell per angular interval.
for a in (4,5,6):
    for A in combinations(range(0,12,2),a):
        near=[t for t in range(12) if all(gap(t,u,12)<4 for u in A)]
        if a>=5: assert not near
        if near:
            assert a==4 and len(near)==1
        checks+=1
print('Far-angle masks:',checks)
print('PASS')
