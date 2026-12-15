from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Use assertions")
P = F(22,7)
G = 10000
W = F(707,250)
assert W*W<8 and (6+W)*F(9,25)>P

def check(c,n,floor,extra=0,cuts=0):
    k=n-2
    w = F(k) if k%2==0 else F(isqrt((k*k-1)*10000**2),10000)
    assert w*w<=k*k-(k%2)
    angular=sector=0
    for i in range(3600):
        a,b=F(i,G),F(i+1,G)
        tau=a*(1+a*a/24)
        closing=(c-cuts)*W*a*(1+a*a/12)+4*cuts*a*(1+a*a/6)
        C=P-closing-(2*(k//2-1)+extra)*tau
        if (w+extra)*tau+closing>P or C<2*tau:
            angular+=1
            continue
        lo,hi=C/2,C
        for _ in range(18):
            m=(lo+hi)/2
            if m*m-C*m+tau*tau>=0:
                hi=m
            else:
                lo=m
        t=min(F(22,21),hi)
        D=1/(1-b*b)
        x=min(F(1) if c==1 else 2-1/(1-a*a),D*(t-t**3/24+t**5/1920))
        assert 0<=x<=1
        q=1/floor
        K=D*D-1-q*q
        if K>0:
            assert K*K<4*q*q*(1-x*x/4),(n,floor,i)
        sector+=1
    assert angular+sector==3600
    print(c,n,extra,cuts,str(floor),angular,sector)

for n,g in ((8,F(34,5)),(9,F(79,10)),(10,F(54,5)),(11,F(12)),(12,F(15)),(13,F(17))):
    check(1,n,g)
for c,n,g in ((2,8,F(25,2)),(2,9,F(14)),(2,10,F(17)),(3,8,F(20))):
    check(c,n,g)
check(2,8,F(17),extra=2)
check(2,8,F(15),cuts=1)
