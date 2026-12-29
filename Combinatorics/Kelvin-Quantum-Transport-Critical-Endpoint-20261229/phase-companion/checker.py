from fractions import Fraction as F
from math import factorial

def C(k,x):
    return sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(k+1))
def S(k,x):
    return sum((-1)**j*x**(2*j+1)/factorial(2*j+1) for j in range(k+1))

L=2*((1-C(4,F(2)))+2*(1-C(4,F(309,500)))+2*(1-C(4,F(809,500))))
q=F(21,25)
x=F(21,10)
U=25*q*(1-q)/2+4*(1-C(5,x))
Dplus=25*(1-2*q)/2+10*S(4,x)
Dminus=25*(1-2*q)/2+10*S(5,x)
margins=[5*250**2-559**2,L-F(31,4),F(31,4)-U-(1-q)*Dplus,Dminus]
expected=[19,F(9564483722317835755699,937500000000000000000000),F(468545825777,16000000000000),F(92976838103437,704000000000000)]
assert margins==expected and all(m>0 for m in margins)
print("PASS: four exact rational comparisons",*margins,sep="\n")

