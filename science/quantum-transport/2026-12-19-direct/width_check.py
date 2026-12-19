"""Rational checks for the three scalar comparisons. Standard library only."""
from fractions import Fraction as R
from math import factorial
from functools import lru_cache

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

def checks(lo, hi, a, b):
    assert R(a) < lo <= hi < R(b)

@lru_cache(None)
def fermi(v):
    assert 1 <= v <= 5
    # Alternating exp(-v) tail. Round both bounds outwards at scale 10**16.
    up=sum((-v)**k/factorial(k) for k in range(41))
    lo=up-v**41/factorial(41)
    S=10**16
    a=R(lo*S//1,S)
    b=R(-((-up*S)//1),S)
    assert 0<a<=b<1
    def pair(p):
        def alt(z,n):return sum((-1)**(k-1)*z**k/k**p for k in range(1,n+1))
        return alt(a,24),alt(b,25)
    # Each function here increases with z=exp(-v).
    return (a,b),(a/(1+a),b/(1+b)),pair(1),pair(2)

def step(v,m):
    _,(fl,fh),(Ll,Lh),(Dl,Dh)=fermi(v)
    return (m*v*Ll-Dh,m*v*Lh-Dl),((1+m)*Ll-m*v*fh,(1+m)*Lh-m*v*fl)

def box0(v,m):
    (a,b),(c,d)=step(v,m)
    _,_,(Ll,Lh),(Dl,Dh)=fermi((1+m)*v)
    return (a+Dl,b+Dh),(c-(1+m)*Lh,d-(1+m)*Ll)

checks(*fermi(R(3))[0],0,'0.05')
checks(*fermi(R('2.14'))[0],R(1,9),'0.12')
assert R(97,47)*R(20,19)>R('2.14')
assert (1-R('0.05')/4)/R('1.48')>R(2,3)
assert (1-R('0.12')/4)/R('1.94')==R(1,2)
print('Step mean bounds verified')

m=R('0.36')
v=R('2.5')
_,_,(L,_),(D,_)=fermi((1+2*m)*v)
assert step(v,m)[0][0]+D+m*v*L>R('.01619')
g,dg=step(R('3.81'),m)
checks(*dg,0,'.00008')
assert g[1]<R('.008021') and step(R('3.82'),m)[1][1]<0
assert R('.008021')+R('.01')*R('.00008')<R('.008022')
assert 2*R('.008022')<R('.01619')
print('At m=0.36 the boxcar wins')

m=R('.48')
assert box0(R('1.9'),m)[1][0]>0
h,dh=box0(R('1.95'),m)
checks(*h,'.042','.04204')
checks(*dh,'-.00008',0)
# exp(x) <= 1/(1-x) for 0<=x<1.
assert R('.04204')/(1-R('.05')*R('.00008')/R('.042'))<R('.04205')
assert 2*step(R('3.15'),m)[0][0]>R('.04208')
print('At m=0.48 the step wins')

m=R('.94')
v=R('1.14')
_,(_,f),(L,_),_=fermi(v)
assert L>v*f
assert fermi((1+m)*v)[3][1]<R('.107')<step(R(2),m)[0][0]
print('For m>=0.94 the step wins')

# Uniform heat-gap bound
v=R('1.7')
(_,z),(_,f),(L,_),_=fermi(v)
assert R('2.1')*(L-fermi(R('3.57'))[2][1])-R('1.87')*f>0
assert (1-z)/(1+z)>R('.69')
assert v*R('.69')>R('1.17')
def uppermean(l):
    # Direct alternating bounds on exp(-l).
    up=sum((-l)**k/factorial(k) for k in range(31))
    lo=up-l**31/factorial(31)
    den=l*(1-(1+l)*up)
    assert den>0
    return (2-(2+2*l+l*l)*lo)/den
assert 2*R('1.17')*R('.36')>R('.84')
assert 2*R('1.17')*R('.44')>R('1.02')
assert uppermean(R('.84'))<R('.618') and uppermean(R('1.02'))<R('.607')
assert R('.9875')/R('1.44')>R('.685')
assert R('.382')/R('.315')>R('1.2')
assert 3*R('.393')*(1+R('.44')*2/3)/(1+R('.44')*R('.607'))>R('1.2')
print('Uniform heat ratio >1.2 verified')
