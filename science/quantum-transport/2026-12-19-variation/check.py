"""Rational certificate for total-variation support at intermediate budgets.
Standard Python 3, no external libraries. Decimals parsed as exact fractions.
"""
from fractions import Fraction as R
from math import factorial
from functools import lru_cache

if not __debug__:
    raise RuntimeError('Assertions required.')

def expminus(x):
    assert 0<=x<=6
    hi=sum((-x)**i/factorial(i) for i in range(45))
    lo=hi-x**45/factorial(45)
    scale=10**18
    l=R((lo*scale)//1,scale)
    h=R(-((-hi*scale)//1),scale)
    assert 0<l<=h<=1
    return l,h

@lru_cache(None)
def series(z,p):
    assert 0<=z<=R(1,3)
    return sum((-1)**(k-1)*z**k/k**p for k in range(1,25))

def primitive(lo,hi,p):
    return series(lo,p),series(hi,p)+hi**25/25**p

def fermi(x):
    l,h=expminus(x)
    return (l/(1+l),h/(1+h)),primitive(l,h,1),primitive(l,h,2)

def step(v,m):
    (fl,fh),(Ll,Lh),(Dl,Dh)=fermi(v)
    return (m*v*Ll-Dh,m*v*Lh-Dl),((1+m)*Ll-m*v*fh,(1+m)*Lh-m*v*fl)

# Set the crossing strip .36<m<1.2. The large-price endpoint uses the
# exact normalized r=1 limit as a lower bound for the box support.
m=R('.36')
v=R('2.5')
_,(L,_),(D,_)=fermi((1+2*m)*v)
assert step(v,m)[0][0]+D+m*v*L>R('.01619')
g,dg=step(R('3.81'),m)
assert 0<dg[0]<=dg[1]<R('.00008')
assert g[1]<R('.008021') and step(R('3.82'),m)[1][1]<0
assert 2*(R('.008021')+R('.01')*R('.00008'))<R('.01619')
assert expminus(R(3))[1]<R('.05')
assert (1-R('.05')/4)/(1+m)>R(2,3)
v=R('1.14')
(_,f),(L,_),(_,D)=fermi(v)
assert L>v*f
assert R('1.2')*v*L>D+fermi(R('2.2')*v)[2][1]
v=R('1.5')
(_,f),(L,_),_=fermi(v)
assert R('3.4')*(L-fermi(R('5.1'))[1][1])-R('2.4')*v*f>0
assert expminus(v)[1]<R('0.25')
assert v*(1-2*f)>R('.93')
print('Crossing strip and bias bounds verified')

# I>1.25. The truncated exponential mean decreases with the cutoff.
q=expminus(R('4.32'))[1]
assert 1/R('4.32')-q/(1-q)>R('.2')
assert R('1.8')*(1-2*fermi(R('1.8'))[0][1])>R('1.25')
# T-N < 2.5 for d<=3 or 3<d<3.82.
for dmin,dmax in [(R('1.5'),R(3)),(R(3),R('3.82'))]:
    c=1/(1+expminus(R('1.36')*dmin)[1])**2
    assert dmax*(1-R('.36')*c)<R('2.5')
print('Tail and support elasticities separated')

@lru_cache(None)
def bounds(A,z):
    """Lower bounds on t and omega at this normalized tilt and logit."""
    if A==0:
        return R(1,3),R(2)
    l,h=expminus(A)
    if z==0:
        Jlo=(1-(1+A)*h)/A**2
        Jhi=(1-(1+A)*l)/A**2
        Khi=(2-(2+2*A+A*A)*l)/A**3
    else:
        L,H=primitive(z,z,1)
        L1,H1=primitive(z*l,z*h,1)
        _,D=primitive(z,z,2)
        D1,_=primitive(z*l,z*h,2)
        Jlo=(L-H1-A*z*h/(1+z*h))/(z*A**2)
        Jhi=(H-L1-A*z*l/(1+z*l))/(z*A**2)
        Khi=(2*(D-D1-A*L1)-A*A*z*l/(1+z*l))/(z*A**3)
    assert 0<Jlo<=Jhi and Khi>0
    return 1-Khi/Jlo,l/(1+z*h)**2/Jhi

def phi(t):
    assert t>0
    return 1/t-1-R('.93')*t

for i in range(48):
    for j in range(2):
        t,_=bounds(R(i,8),R(j+1,8))
        _,omega=bounds(R(i+1,8),R(j,8))
        assert omega>phi(t),(i,j)
assert phi(bounds(R(6),R(1,4))[0])<0
print('Curvature bound verified on 96 rectangles and the full tail')
