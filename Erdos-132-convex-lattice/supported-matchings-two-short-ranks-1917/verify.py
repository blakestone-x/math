"""Rational checks for the two short ranks; no geometric enumeration."""
from fractions import Fraction as Q
from itertools import product
f=lambda x: Q(str(x))
sqrt2,sqrt3 = f(1.4142), f(1.732)
s2,s3=f(1.4143),f(1.7321)
assert sqrt2**2<2<s2**2 and sqrt3**2<3<s3**2
r0,r=f(1.931),f(1.932)
assert r0**2<2+sqrt3<2+s3<r**2
assert 3-2*sqrt2<f(.172)<sqrt3/10
assert 1+f(.172)<f(1.084)**2
assert Q(22,7)*f(1.084)<4
assert 4*r*r/10<sqrt3
assert (1+2*r/10)/(2*(1+f(.84)/10))<f(.64)
assert sqrt3/2/(Q(5,4))>f(.64)
assert f(.89)**2<1-3/(4*r0**2)
assert sqrt3/4+f(.89)/(2*r)>f(.64)
assert r0/2>f(.9)
# The excluded normal in the two-contact configuration.
assert r0/2-(1+s3/2)/10>f(.77)
assert f(1.084)/(2*r0)<f(.29)
assert 2*f(.29)<f(.77)**2
assert f(1.77)**2<2+sqrt2-Q(1,4)
assert f(1.867)**2>2+s3-Q(1,4)
assert s2/2<f(.708) and Q(1,2)+s3/2<f(1.367)
assert (f(1.77)-f(.708))*sqrt3>f(1.367)
assert f(1.77)+Q(1,2)>r
assert (f(1.867)+f(.708))/(Q(1,2)+sqrt2/2)<3
assert 1+sqrt2>r
def upper(k):
    x=Q(22,7*k)
    return x-x**3/6+x**5/120
assert upper(14)<f(.223)<sqrt3/(4*r)
assert upper(7)<f(.435)<sqrt3/(2*r)
assert upper(11)<f(.283)<sqrt3/(2*(1+r))
assert upper(10)<f(.310)<sqrt3/(2*(1+s3))
print("rational angular and projection margins: pass")
# Strict turn-cost LP, units of pi. Each labeled type has weight 1,2,3.
for T in range(12):
    types=[(1,Q(1,7)),(2,Q(2,7))]
    if T<=7:
        types+=[(2,Q(2,11)),(3,Q(2,7))]
    else:
        types+=[(2,Q(1,3)), (2,max(Q(1,5),Q(2,3)-Q(4,T)))]
    W=0
    for mult in product(range(9),repeat=len(types)):
        if sum(k*lo for k,(_,lo) in zip(mult,types))<1:
            W=max(W,sum(k*w for k,(w,_) in zip(mult,types)))
    assert W+T<=17
    print("skips=%d max side weight in strict ledger=%d"%(T,W))
print("PASS; scalar checks and finite budget only")
