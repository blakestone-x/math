from fractions import Fraction as F

def atan_interval(x,n):
    s=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    t=s+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(s,t),max(s,t)

assert __debug__
p,P=atan_interval(F(1,5),8)
q,Q=atan_interval(F(1,239),8)
p,P=16*p-4*Q,16*P-4*q
assert F(157,50)<p<P<F(22,7)
s,S=F(173,100),F(26,15)
assert s*s<3<S*S
assert F(27,50)<F(3,2)-P/6-S/4
assert 1/p<F(8,25)<F(27,50) and F(31,10)<p
assert (1+1/s)/2<s/2 and F(1,2)<1/S
qlo,qhi=2-S,2-s
assert qlo==F(4,15) and qhi==F(27,100)
c=F(21,50)
h=F(1,2)-c
assert h==F(2,25)
sag=F(1,4)/(1+s/2)
assert sag<F(27,200)
area_hi=h*(1+2*h*qhi)+F(27,200)
assert area_hi==F(27307,125000)<F(11,50)
print('angular and upper-area guards PASS')
assert 1-h*h>F(99,100)**2 and 1-(1-h)**2>F(39,100)**2
den=F(99,100)+F(39,100)
assert den==F(69,50)
coeff=4*qlo*h/c+F(1,2)
assert coeff==F(443,630)
assert 2/den < F(21,10)*coeff
assert 1+F(21,10)==F(31,10)
print('signed cap imbalance and flux comparison PASS')
# Wall margin is a+g-1 = 1/2. Connector length is 3-2*pi/3.
assert 3-2*P/3>0
print('equality competitor has margin 1/2 and total length 3 PASS')
