"""Exact rational bounds for the effective near-marginal scalar exclusion."""
from fractions import Fraction as F
from decimal import Decimal
from math import factorial
lo,hi=3,F(22,7)
a=F(1,10**100)
d=F(2,10**50)
eta=F(1,10**24)
delta=F(1,10**15)
t=F(1,20000)
E=700
g=F(1,100)
assert d*d==4*a
assert hi*d*d/t<1 and 4*hi*d+hi*t*d*d<1
assert 2*hi*t*18<1
def M(s):
    assert 2*lo*(1/s-s)*(g-2*a)>30
    assert (1/s)/2**30<F(1,2)
    assert 4*hi*a*(1/s-s)<1
    return 6/s # D<1/2 and exp(4 pi a (1/s-s))<3
def eminus(X,n):
    assert sum(F(12,5)**j/factorial(j) for j in range(8))>10
    assert n*F(12,5)<X
    return F(1,10**n)
m=M(t/4)
budget=1000*d/t**2*(m+4)+hi*eta**2/(2*t**2)+(m+3)/t*eminus(2*lo*g*(1/t-t/4),400)
assert 2*hi*t*E<1
assert 3*budget<delta**2
assert 2*delta**2*E<1 and delta**2<2*g
print("Localization budget: 3*budget/delta^2 <",F(1,10) if 3*budget<delta**2/10 else 1)
k=5
R=2*k
q=delta+2*d
Q=q/(1-q)
s=F(1,1000)
m=M(s)
assert hi*(2*d**2+2*R*d)<1 and 2*hi*s*E<5
assert 2-4*a/E>F(14,10)**2 and R**2<F(4,10)**2*E
lhs=a/(5*(6*R)**5)
low=15*(3**5*m+3)*Q**(2*k)
tail=120*m*eminus(2*lo*(F(1,4)-s)*E,400)
assert lhs>10**20*(low+tail)
print("PASS: origin beats nonvacuum plus null terms by >10^20.")
print("Display only, 3*budget, lhs, low, tail:",
      *(f"{Decimal(x.numerator)/Decimal(x.denominator):.10E}"
        for x in (3*budget, lhs, low, tail)))
