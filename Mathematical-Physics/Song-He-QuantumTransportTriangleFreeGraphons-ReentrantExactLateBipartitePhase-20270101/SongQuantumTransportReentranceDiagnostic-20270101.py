from fractions import Fraction as F
from math import factorial

def cos_series(x,n):
    return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(n+1))

def sin_series(x,n):
    return sum((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(n+1))

q=F(21,25)
x=F(21,10)
bup=F(25,2)*q*(1-q)+4*(1-cos_series(x,5))
dlo=F(25,2)*(1-2*q)+10*sin_series(x,5)
dup=F(25,2)*(1-2*q)+10*sin_series(x,6)
cp=2*(1-cos_series(F(2),4))+4*(1-cos_series(F(309,500),4))+4*(1-cos_series(F(809,500),4))
assert F(2236,1000)**2<5
assert bup<F(77,10)
assert dlo>0 and dup<F(133,1000)
bound=F(77,10)+F(133,1000)*(1-q)
assert bound==F(193032,25000)<F(7722,1000)<F(775,100)<cp
print("PASS: rational tangent and pentagon strict separation")
print("bipartite upper bound =",bound)
print("pentagon rational lower bound > 31/4")

# Exact constants in the effective late-time threshold.
assert 2*(F(1,8)+F(1,8))*6>=3
t=F(1,10000)
assert F(3,2)*t<F(13,1000)**2
assert F(1,4)-F(13,1000)>=F(1,5)
assert F(1,4)+F(13,1000)+6*t<F(3,8)
assert F(1,4)-F(13,1000)-10*t>F(1,8)
assert 5*F(1,100)<F(1,16)
assert 48*F(1,121)<F(1,2)
C=2*12**2*5**4
assert C==180000
assert F(1,12)-F(1,360)>F(1,20)>F(1,200)
assert F(1,20)/9>F(1,200)
assert F(1)-F(4,9)>F(1,200)
assert F(10**9,5000)==200000>C
print("PASS: explicit sufficient reentry threshold 10^18")
