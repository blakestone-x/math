"""Independent exact check of the paired-charge scalar bound."""
from fractions import Fraction as F
from math import isqrt
P=10**10
knots=[(0,0),(245,120),(275,70),(300,40),(325,16),(350,0),(500,0)]
def q(j):
    if j>500: return -q(1000-j)
    for (u,v),(U,V) in zip(knots,knots[1:]):
        if u<=j<=U: return F(v*(U-j)+V*(j-u),1000*(U-u))
Q=[q(j) for j in range(1001)]
X=[F(j,1000) for j in range(1001)]
def rootlo(f):
    assert f>=0
    return isqrt(f.numerator*P*P//f.denominator)
def lower(l,b):
    lam=(1+min(0,Q[b]))/X[b]
    z=0
    for j in range(l+1):
        y=lam*X[j]
        z+=(1 if j in (0,l) else 2)*min(rootlo(1-(y-Q[j])**2),rootlo(4-y*y)-P)
    return F(63,100)*lam+F(z,1000*P)
a,l,b=min((lower(l,b),l,b) for l in range(300,1000) for b in (l,l+1))
assert a>F(10001,5000)
print(f"{l=} {b=} lower={a} > 10001/5000")
