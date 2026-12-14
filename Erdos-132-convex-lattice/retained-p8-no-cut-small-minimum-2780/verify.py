from fractions import Fraction as Q
from math import isqrt

def c(n):
    h=12*n-3
    q=isqrt(h)
    return 3*n-q-(q*q<h)

def parts(n,maxn):
    if not n:
        yield ()
    for k in range(min(n,maxn),0,-1):
        for p in parts(n-k,k):
            yield (k,)+p

a=[p for p in parts(12,11) if sum(map(c,p))>=21]
b=[p for p in parts(13,12) if sum(map(c,p))>=22]
assert a==[(11,1)]
assert b==[(12,1),(11,2),(10,3)]
assert [3*p[0]-3-(22-c(p[1])) for p in b]==[11,9,8]
print("minimum graph partitions",a,b)

def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720
D=Q(1143,1000); w=Q(162,1000); t=Q(711,2000); z=Q(1011,2000)
rt3=Q(1732,1000)
assert coslo(t)>(1+1/D)/2 and coslo(z)>1/D
assert 6*t+2*z>Q(22,7)
assert rt3*rt3<3 and w*w+rt3*w>D*D-1
assert 1+rt3*w-48*w*w>0 and (7/ Q(5))**2<2
assert w*w<2*Q(115,1000)**2 and D+3*Q(115,1000)<rt3
assert D*D-1<Q(307,1000)<Q(9,100)*2*rt3
assert 11*Q(115,2000)<Q(64,100)
assert Q(19,20)**2<Q(11,12) and Q(29,50)**2>Q(1,3)
assert Q(37,100)==Q(19,20)-Q(29,50)
assert Q(23,27)**2<Q(3,4)
assert 2*Q(37,100)/3>Q(24,100) and Q(37,100)*rt3/2>Q(24,100)
print("rational angular, contact, and regular-gap bounds verified")
