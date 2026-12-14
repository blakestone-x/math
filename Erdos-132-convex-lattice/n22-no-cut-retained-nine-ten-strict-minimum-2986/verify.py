from fractions import Fraction as Q
from math import isqrt

def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720

def atan8(x):
    return sum((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(8))

a,b=Q(1,5),Q(1,239)
assert 16*(atan8(a)+a**17/17)-4*atan8(b)<Q(22,7)
r3=Q(433,250)
assert r3*r3<3<Q(1733,1000)**2
for r,D,w,t,j,k in [(9,Q(223,200),Q(131,1000),Q(322,1000),Q(458,1000),4*r3),
                      (10,Q(273,250),Q(105,1000),Q(291,1000),Q(413,1000),Q(8))]:
    assert coslo(t)>(D+1)/(2*D)
    assert coslo(j)>1/D
    assert k*t+2*j>Q(22,7)
    assert D*D-1 < w*w+r3*w
    assert D+3*(D-1)<r3
    assert 23>(r-1)+2*(22-r-6)
D,w=Q(223,200),Q(131,1000)
assert D+(2+Q(1733,1000))*(D-1)<r3
assert 2*(D-2*w)==Q(1706,1000)
assert 13*(D-1)==Q(1495,1000)<2*(D-2*w)
assert 10*(D-1)/2<Q(92,100)
assert D*D-1<Q(1,3)
assert 1-(D*D-1)/(2*r3)>Q(92,100)
assert 10*Q(92,1000)<2*(1-2*Q(105,1000))

def contacts(n):
    if n==0:return 0
    x=12*n-3;q=isqrt(x)
    return 3*n-q-(q*q!=x)

def partitions(n,c=1):
    if n==0:
        yield ()
    else:
        for k in range(c,n+1):
            for tail in partitions(n-k,k):
                yield (k,)+tail

def cap(partition):
    return sum(map(contacts,partition))

assert max(cap(t) for t in partitions(12) if len(t)>1)==21
assert [t for t in partitions(13) if len(t)>1 and cap(t)>=23]==[(1,12)]
assert contacts(11)+1==22
assert all(u+contacts(12-u)<=22 for u in range(1,13))
for u in [0,1]:
    B=9-u
    assert u+(3*B+12)//2+3<=22
    assert u+(3*B+10)//2+4<=22
    assert [C for C in range(11) if u+(3*B+C)//2+5>=23]==([9,10] if u==0 else [10])
assert (24+10)//2+5==22
print("original angle ceilings, strict perimeter gaps, and pin-count parity exact")
print("contact partitions: 12 proper maximum 21; 13 at threshold 23 only 12+1")
