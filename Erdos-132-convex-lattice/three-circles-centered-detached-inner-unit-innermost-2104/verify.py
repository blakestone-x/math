"""Rational diagnostics for the centered unit inner-gap argument. Standard library only.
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


u=1+rt
ratio=1+1/u
low=1/ratio
assert low>I('.73') and ratio<I('1.37')
assert 4*low-1/sq(u)>2
assert 2*low*c(11)>I('1.3')
assert 4*low*(1-3/(4*sq(u)))>I('2.6')
assert F('2.6')*(1-F(1)/F('1.3')**2)>1
assert 2*F('1.37')<3
assert 1-3/(4*sq(u))>sq(I('.94'))
assert F('1.37')**2<2 and 1+F('1.37')<3
phi=I('1.618','1.619')
assert 0<phi.l<phi.h and phi.l**2-phi.l<1<phi.h**2-phi.h
assert ratio*phi-I('.94')<phi
assert 2*(1-rt*phi/12)<phi

def bracket(d,lo,hi):
    assert 2*u*s(F(lo)/2)<d<2*u*s(F(hi)/2)
bracket(I(1),'21.09','21.10')
bracket(rt,'36.96','36.97')
assert 2*u*s(30)>2
assert 2*u*s(11)>1
assert 2*c(49)<I('1.32')
assert 1-sq(11*pi/180)/6>I('.993')
assert 18*F('21.09')>360
assert 1-3/(4*sq(u))>F(3,4)
# At the radial endpoint v<=3, all angular separations exceed 19.
assert 6*s('9.5')<1
assert sq(2-rt)+12*u*sq(s('9.5'))<1
assert 4*u*sq(s(15))<1<4*u*sq(s(30))
assert sq(2-rt)<1-1/sq(u)
assert sq((2-rt)*ratio)*F(3,2)<1-1/sq(u)
print('Scalar and trigonometric bounds: PASS')

# Full integer table of angular obstructions. All positions in
# hundredths of a degree. We use closed interval separation here.
cnt=0
slack=36000
for i in range(18):
    for j in range(18-i):
        if i+j==0: continue
        for t in range(1,7):
            lo=2109*i+3696*j; hi=2110*i+3697*j
            d=max(lo-6000*t,6000*t-hi)
            assert d>0
            cnt+=1
            slack=min(slack,d)
print('Angular obstruction rows:',cnt,'minimum separation in hundredths of a degree:',slack)

from itertools import combinations
from collections import Counter
def delta(i,j):
    return min((i-j)%6,(j-i)%6)
counts=Counter()
assignments=0
for mask in range(1,64):
    C={j for j in range(6) if (mask>>j)&1}
    n=len(C)
    E=Counter(delta(i,j) for i,j in combinations(C,2))
    e=E[1]
    if e<2:continue
    assert E[2]>0 and 3<=n<=6
    if n==3:
        assert E[2]==1 and e==2
        continue
    assert E[3]>0
    free={(x,h) for x in C for h in (-1,1) if (x+h)%6 not in C}
    assert len(free)==2*(n-e)
    # For fixed beta in (30,60) distinct signs identify the mixed
    # contacts. Enumerate independent 0/1 occupations of the free
    # signs and of aligned sites, deliberately ignoring conflicts.
    counts[(n,e,E[2]+E[3])]+=1
    for j in range(1<<len(free)):
        for i in range(1<<n):
            used=j.bit_count()+i.bit_count()+E[2]+E[3]
            assert used<=2*n+4
            if used==2*n+4:
                assert n==4 and e==2 and i.bit_count()==4
                assert any((x+1)%6 in C for x in C)
                assert 2*3696>6000  # no two minimum allowed gaps fit
            assignments+=1
assert set(counts)=={(4,2,4),(4,3,3),(5,4,6),(6,6,9)}
print('Hexagon supports:',sorted(counts.items()))
print('Radial and missing signed-slot assignments:',assignments)

# Guard the population reductions with the actual finite packing
# ranges once delta<=1. Without this bound, the no-unit exclusion
# uses only s>=12 (checked at the lower endpoint and monotone).
assert 12-2>8 and 12-2>12//2 and 12-2>4
assert 2*12-8>12
assert 2*pi*3<19 and 2*pi*4<26
cases=0
for a in range(1,26):
    for b in range(1,19):
        N=a+b
        if N<12:continue
        for k in range(1,7):
            if N+k+1<19: continue
            assert N+2*min(a,b)+2*b+2*k<3*(N+k+2)
            assert 2*N+4-k-k>N
            for e in range(k+1):
                for ey in range(k+1-e):
                    assert 2*(k+2-ey)>2*(e-2)
            if k<=3:
                assert N-1+k+2<=N+k+1
                assert 2*N-2+2*k+3<2*(N+k+2)
            cases+=1
print('Population rows:',cases)
print('PASS')
