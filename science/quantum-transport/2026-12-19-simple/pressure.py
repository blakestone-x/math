"""Finish temperature and logit pressure comparisons with integer lower sums."""
from fractions import Fraction as F
from math import isqrt, factorial


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def variance(d):
    values=[F(0)]
    for lo, hi, a, b in [(125,500,4000,3240),(500,980,4000,3180),
                          (980,2000,4000,3130),(2000,5000,3700,2750)]:
        if 1000*d>=lo:
            z=min(d,F(hi,1000))
            values.append(a*z/(b+1000*z))
    return max(values)


def temperature(b):
    n=8192
    # Left endpoint lower bound on s, right endpoint for denominator beta.
    total=0
    for k in range(n,2*n):
        w=variance(b*F(k,2*n))
        total+=isqrt(4*10**24*w.numerator//w.denominator)//(k+1)
    return F(total,10**12)


def logit(v,a,l):
    # log(1+x) by twice the atanh series, truncated from below.
    x=v*l/a
    t=x/(2+x)
    return F(2000,l)*sum(t**(2*j+1)/(2*j+1) for j in range(10))


for linewidth,bias in [(250,440),(500,610),(1000,830),(1500,980),
                       (1960,1089),(2000,1095),(3000,1240),(4000,1340),
                       (5000,1410),(8000,1500),(10000,1510)]:
    b=F(linewidth,1000)
    v=F(bias,1000)
    ratio=temperature(b)/v
    assert ratio>F("1.41")
    print("b >=",b,"v <=",v,"Delta/v >",int(ratio*10**7)/10**7)
for r,V,A,L in [(203,110,580,242),(250,35,663,250),(225,70,622,245),(175,160,530,242)]:
    v=F(V,100)
    ratio=logit(v,A,L)/v
    assert ratio>F("1.41")
    print("|a|/b <=",F(r,100),"v <=",v,"Delta/v >",int(ratio*10**7)/10**7)

# pi bounds from Machin's formula.
atan=lambda a,n:sum(F((-1)**k,(2*k+1)*a**(2*k+1)) for k in range(n))
assert F(3.141592653589792)<16*atan(5,12)-4*atan(239,5)
assert F(3.141592653589794)>16*atan(5,13)-4*atan(239,6)
# 2 exp(1.6) < 10 and e^32 > 10^13.
x=F("1.6")
assert sum(x**j/factorial(j) for j in range(18))+2*x**18/factorial(18)<5
assert sum(F(32)**j/factorial(j) for j in range(40))>10**13
assert F(3617,510)/12**17<F(4e-18)
# Far centers, |nu|>=64.
tail=F(130*64**2,10**13)*(1+F(32**2+64+2,3))
assert tail<F("0.0001")
ratio=F("3.15")/((1+F(8,64)+F(64,64**2))*(1+F(4,64)+F(128,64**2)+tail))
assert ratio>F("2.5")
print("Auxiliary constants verified.")
