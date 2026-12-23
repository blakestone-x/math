from fractions import Fraction as F
from math import factorial
S = 10**20
assert 2*9*S < 41*8*3**41
def unit(p,q):
    assert q <= p <= 2*q
    a,b = p-q,p+q
    s = sum(S*a**(2*j+1)//((2*j+1)*b**(2*j+1))
            for j in range(20))
    return 2*s, 2*s+41
L2 = unit(2,1)
def ln(p,q):
    assert p>0 and q>0
    e=0
    while p<q:
        p*=2; e-=1
    while p>=2*q:
        q*=2; e+=1
    lo,hi=unit(p,q)
    if e>=0:
        return lo+e*L2[0],hi+e*L2[1]
    return lo+e*L2[1],hi+e*L2[0]
for k in range(33,100):
    d=k//2; A=k+d; B=k*(k+1)
    Z=(k+8)**k-(k+7)**k
    upper=(
      (d-1)*A*ln(A,B)[1]
      +(d-1)*(B-A)*ln(B-A,B)[1]
      +d*(k+1)*ln(Z,(k+7)**k)[1]
      +d*A*ln(k+7,1)[1]
    )
    assert upper<0

# Constants for the analytic range k>=100:
def partial_exp(x,n):
    return sum(x**j/F(factorial(j)) for j in range(n+1))
assert partial_exp(F(465,1000),6)>F(159,100)
assert partial_exp(F(47,10),15)>107
# e upper bound: after term 1/10!, each subsequent ratio <=1/11.
assert partial_exp(F(1),10)+F(1,10*factorial(10))<F(2719,1000)
assert partial_exp(F(542,1000),6)>F(1719,1000)
assert F(3,2)*F(107,101)<F(159,100)
assert F(3,2)*F(47,10)/101<F(7,100)
assert (F(495,1000)*100-1)*F(1495,1000)/101>F(717,1000)
assert 1-F(3,202)>F(985,1000)
