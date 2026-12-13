"""Uniform elementary estimates for (1)--(7), 2082. No search over points."""
from fractions import Fraction as F
from math import factorial

def require(*xs):
    assert all(xs)

zero=F(0)
one=F(1)
z=F(1,600)  # upper bound for 1/r
f,Fmax=F("1.618"),F("1.619")
# f is strictly between the two endpoints by its golden quadratic.
require(f*f-f-1<0<Fmax*Fmax-Fmax-1)
s,Smax=(f-1)/2,(Fmax-1)/2
Qmax=1+Smax
h,Hmax=F(".951"),F(".9511")
require(s>F(".309")-F(1,10**5))
require(8*h*h<4+2*f,4+2*F("1.6181")<8*Hmax*Hmax)
require(F("1.6181")**2-F("1.6181")-1>0)
# 8 sin^2(72 deg)=5+sqrt(5)=4+2 phi.
PILO,PIHI=F("3.14159"),F("3.14160")
def trig(x,parity,k):
    return sum((-1)**j*x**(2*j+parity)/factorial(2*j+parity)
               for j in range(k+1))
def sine(lo):return trig(lo*PILO/180,1,3)
def cosine(lo):return trig(lo*PIHI/180,0,3)
def upper_sin(lo):return lo*PIHI/180
# Alternating series on [0,pi/2] with correctly directed arguments.
require(Hmax+F(11,5)*z<F(".955"),f*sine(37)>F(".955"),
        2*f*sine(23)>F(".955"),cosine(17)>F(".955"),
        (1+z)*upper_sin(1)<F(".019"),cosine(1)>F(".999"),
        Fmax*z<2*sine(F(1,2)),f*sine(35)>F(".92"),
        Fmax*upper_sin(1)+Fmax*Fmax*z/2<F(".04"))
print("angular projection, doublet rigidity, role separation PASS")
require(F(".999")-Hmax*z>F(".997"), F(".019")+Fmax*z<F(".025"),
        F(".019")+Qmax*z<F(".025"), F(".019")+Qmax*z<F(".999"),
        (F(".025")+z/2)/F(".997")<F(".03")<2*s)
def floor(x):return x.numerator//x.denominator
forced=f/4-z/(4*F(".997"))
allowed=F(2,5)*(1+Hmax*z)+z*z/25
require(forced>F(".403"),allowed<F(".401"))
print("bracket margins in millionths: forced >",floor(10**6*forced),
      "allowed <",-floor(-10**6*allowed))
require(4*F(".999")*h-Fmax*(2*F(".019")+(2*Qmax+Fmax)*z)>3,
        2*F(".955")+z<3, Hmax+z/5-F(".92")+F(".04")<F(".08"))
print("negative successor and role disjointness PASS")
print("PASS")
