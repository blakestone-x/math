"""Independent rational endpoints for the connected short-rank transfer."""
from fractions import Fraction as F
from math import factorial

def cos6(x):
    return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
def sin3(x):
    return x-x**3/6
def endpoints(D,tau,psi):
    assert cos6(tau)>(D+1)/(2*D)
    assert cos6(psi)>1/D

a=F(10673,10000)
g=F(106731,100000)
b=F(5381,5000)
z=F(107,100)
root3=F(173205,100000)
assert root3**2<3
assert 1+F(1,169)+root3/13>g**2>a**2
endpoints(a,F(".2517"),F(".3570"))
assert 10*F(".2517")+2*F(".3570")>F(22,7)
q8=F("8.9442")
assert q8**2<80
endpoints(b,F(".26688"),F(".37856"))
assert q8*F(".26688")+2*F(".37856")>F(22,7)
assert (b*b-1+F(1,169))/(2*b/13)<1-F(".13")**2/2
assert sin3(F(".488"))>1/(2*a)
assert sin3(F(".487"))>1/(2*z)
assert F(".255")**2<F(7,107)
assert 2*F(".488")-F(".26")<F(".719")
assert 2*F(".487")-F(".255")==F(".719")
assert cos6(F(".719"))>F(3,4)
assert F(22,7)/3<2*F(".719")
print("rational lower diameter, both connected angular ceilings and short-pair cone guards: pass")

for r in range(6,11):
    s=r-2
    R=s//2
    assert s-R<=4
h=4
weights=[v for j in range(1,h+1) for v in [F(h-j+1,h*(h+1)),F(j,h*(h+1))]]
load=[sum(w for k,w in enumerate(weights) if k==j or k==j-1) for j in range(2*h+1)]
assert load==[F(1,5) if j%2==0 else F(1,4) for j in range(9)]
print("original finite order/debit rows and nine-turn weighted ledger: pass")
