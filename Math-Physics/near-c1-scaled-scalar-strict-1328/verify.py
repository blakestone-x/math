"""Exact algebra checks of spinning mode arguments and inequalities. Requires SymPy."""
from fractions import Fraction as F
from math import factorial
import sympy as S
a,h,e,y,z,d,j,E,N,M=S.symbols("a h e y z d J E N M",positive=True)
pi=S.pi
for spin in (-1,1):
    assert S.cancel(-2*pi*(e*y+S.I*spin*z)/(d*d*(z*z+y*y))+
                    pi*(e+spin)/(d*d*(y-S.I*z))+pi*(e-spin)/(d*d*(y+S.I*z)))==0
    for dh in (0,h):
        seed=1-2*a+2*a*dh
        for t in (-1,1):
            arg2=4*pi**2*(seed+spin*t)*(E+t*j)/d**2
            scale2=8*pi**2*a*(E+t*j)/d**2
            ratio=(1/a-1+dh) if spin*t==1 else -(1-dh)
            assert S.cancel(arg2-ratio*scale2)==0
for m in range(13):
    assert S.simplify((-pi)**m*(pi*E)**m*S.sqrt(pi) /
                      (factorial(m)*S.gamma(m+S.S.Half)) -
                      (-4*pi**2*E)**m/factorial(2*m))==0
print("PASS: unfolded exponent, both orientations and gamma normalization.")

x,r,b,c,w=S.symbols("x r b c w")
assert S.expand((x-r)*(b-c)+r*(b+w-c)-(x*b+r*w-x*c))==0
assert S.expand(2*M-((1-a)*2*M+a*(M-1))-a*M)==a
assert F(2,100)<F(1,8) and F(9,10)**2<1-F(1,100)
assert F(1,2)*(1-F(1,100))>F(49,100)
# For A>=100, (3 + MN + N)/A^3 <= 3/100^3 + 2/100 + 2/100.
assert F(3,100**3)+F(4,100)<1
assert F(49,100)*F(2,5)**8*100**5/factorial(8)>1
print("PASS: twist-edge regrouping, clipping slack and argument split at D=100M.")
