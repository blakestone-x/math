"""Exact checks of temperature maps, exponential envelopes and constants."""
from fractions import Fraction as Q
from math import factorial
import sympy as S

d,y=S.symbols('d y',positive=True)
z=-1/d+S.I/(d*d*y)
assert S.cancel(z/(d*z+1)-1/d-S.I*y)==0
assert S.simplify(S.Abs(d*z+1)-1/(d*y))==0
# Half cusp: twice the signed vacuum coefficient times 1-cos(pi) times s.
assert S.cancel(2*(1-S.cos(S.pi))/(4*y)-1/y)==0
print("PASS: exact large-denominator and half-cusp maps and vacuum loss.")

def exp_lo(x):
    assert 0<=x<=2
    return sum(x**i/factorial(i) for i in range(19))
def exp_hi(x):
    return exp_lo(x)+x**19/factorial(19)/(1-x/20)
lo,hi=Q(314,100),Q(22,7)
gmax=Q(1,10**6)
amax=gmax/4
assert exp_lo(Q(1))>Q(27,10)
assert 4/(lo*Q(27,10))**2 < Q(1,16)
assert 2*exp_hi(6*hi*amax)*(1+Q(10,9)) < 5
assert 2*hi**2*5/16<8
# sqrt(.1)<.31623; sqrt(.101)<.318
root=Q(31623,100000)
assert root**2>Q(1,10)
assert (root+Q(1,1000))**2<Q(101,1000)
assert Q(318,1000)**2>Q(101,1000)
Y=10**5
assert exp_hi(hi*Q(101,1000))<Q(138,100)
assert (Q(138,100)+4*hi**2/Y**2)/(1-Q(8,Y))<Q(139,100)
assert exp_hi(hi*Q(303,1000))<Q(26,10)
assert 2/exp_lo(lo*Q(3,10))<Q(8,10)
assert 2*lo*(Y-1)>2*Y # q<=1/Y^2 uniformly since (Y-1)/Y increases
assert 2*Q(139,100)/Y<Q(1,10000)
assert Q(42002,1999)<Q(211,10)
assert Q(139,100)*Q(318,1000)*Q(221,10)<10
assert exp_hi(hi*Q(404,1000))<Q(36,10)
assert 2*Q(318,1000)*Q(36,10)*Q(221,10)+Q(40,Y)+Q(8,10)<52
print("PASS: signed losses, contraction, W and full temperature envelope.")

r=1/exp_lo(3*lo/5)
assert 2*r<1 and root*(1+1/(1-2*r))<Q(771,1000)
assert sum(i*j==0 and i*i+j*j==4 for i in range(-2,3) for j in range(-2,3))==4
print("PASS: asymptotic coefficient <0.771 and radius-one scalar subtraction.")
