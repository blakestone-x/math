"""Rational quadrature lower bound for the entropy comparison. Python 3.9+."""
from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

S=10**12
def down(x):
    return F((x*S)//1,S)
def up(x):
    return -down(-x)

def atan(x,n=20):
    # First n terms by Horner. An even number of terms is a lower bound.
    z=F(0)
    for k in range(n-1,-1,-1):
        z=F(1,2*k+1)-x*x*z
    return x*z

pl=F('3.14159265358')
pu=F('3.14159265360')
assert pl<16*atan(F(1,5),12)-4*atan(F(1,239),13)
assert pu>16*atan(F(1,5),13)-4*atan(F(1,239),12)
A=F('1.45')
b=F('.55')
a=F('.35')
lam=F('.1568')
c=F(12,37)
s=F(35,37)
assert c*c+s*s==1 and b<A<pl/2
assert 3-F(4,5)*b*b-(b/A)**2>F(5,2)

def g(t):
    assert 0<t<=A
    if t<a:
        x=t/b
        y=atan(x)
        err=x**41/41
        return down((pl/2-y-err)/t),up((pu/2-y)/t)
    x=abs(b-t)/(b+t)
    y=atan(x)
    err=x**41/41
    if b<t:return down((pl/4-y-err)/t),up((pu/4-y)/t)
    return down((pl/4+y)/t),up((pu/4+y+err)/t)

def trig(t):
    # Alternating sums for sin(t-b), cos(t-b), giving f and alpha.
    x=t-b
    assert 0<=x<1
    sv=sum((-1)**j*x**(2*j+1)/factorial(2*j+1) for j in range(6))
    cv=sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(6))
    sh=sv+x**13/factorial(13)
    ch=cv+x**12/factorial(12)
    return down(c*cv+s*sv),up(c*ch+s*sh),down(cv-c*sh/s),up(ch-c*sv/s)

def poly(x):
    return sum(x**(2*j)/(2*j-1) for j in range(1,7))
def diff(x):
    return sum(2*j*x**(2*j-1)/(2*j-1) for j in range(1,7))

assert 2*lam*g(a)[1]<1
assert trig(A)[2]>0
N=4000
# First two integrals. Include the polynomial pieces exactly.
inner=b*b/2-(b**3-a**3)/3
h=a/N
inner-=h*sum(up(t*t/(4*lam*g(t)[0])) for t in (h*k for k in range(1,N+1)))
h=(b-a)/N
inner+=h*sum(down(lam*t*t*g(t+h)[0]) for t in (a+h*k for k in range(N)))

# Last integral, affine in z. Evaluate the lower bound at z=-b and z=b.
mid=[F(0),F(0)]
h=(A-b)/N
fl,_,_,mh=trig(b)
_,gh=g(b)
for k in range(N):
    l=b+h*k
    r=l+h
    fn,fh,ml,mn=trig(r)
    gl,gn=g(r)
    assert fl>0 and fh<1 and ml>0 and gl>0
    lo=ml*(l-lam*gh*diff(fh))
    hi=mh*(r-lam*gl*diff(fl))
    assert 0<=lo<=hi
    base=l*(1-fh)+lam*gl*poly(fl)
    mid[0]+=down(base+(b+c)*lo)
    mid[1]+=down(base-(b-c)*hi)
    fl,mh,gh=fn,mn,gn

# Upper bounds on the log factors of the negative constant term via
# log((1+x)/(1-x)) = 2 atanh x.
def logratio(x):
    assert 0<x<1
    return 2*(sum(x**(2*j+1)/(2*j+1) for j in range(18))
              +x**37/(37*(1-x*x)))
penalty=logratio(b/A)*logratio(F(1,3))
L=lam*(b-2*b**3/15)/A
z=F('4.299')
assert sum(z**j/factorial(j) for j in range(31))+2*z**31/factorial(31)<2*A*A/L
tail=L*(4+z)
for j in range(2):
    angle=-(3 if j==0 else 1)*pu*b # pi*(z-2b) at z = -b,+b
    total=3*(inner+h*mid[j]+tail+lam*(angle-penalty))
    print('endpoint',2*j-1,'lower estimate',float(total))
    assert total>F('1.226')
print('Scaled loss constant exceeds 1.226')
