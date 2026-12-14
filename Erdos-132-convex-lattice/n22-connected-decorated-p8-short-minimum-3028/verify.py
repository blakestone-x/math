# Python 3 exact arithmetic; no geometric interval search.
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
D=F(1143,1000)
p=D*D-1
w=F(162,1000)
m=F(115,1000)
sqrt3lo=F(1732,1000)
def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720
assert coslo(F(711,2000))>(D+1)/(2*D)
assert coslo(F(1011,2000))>1/D
assert 6*F(711,2000)+2*F(1011,2000)>F(22,7)
assert sqrt3lo**2<3 and w*w+sqrt3lo*w>p and p<F(307,1000)
assert 1+F(17,10)*w-48*w*w>0 and F(17,10)**2<3
assert 100>F(14*14,2) and 2*m*m>w*w
assert D+3*m<sqrt3lo
assert 1-p/(2*sqrt3lo)>F(91,100) and 11*m/2<F(633,1000)
def parts(n,minsize=1):
    if n==0:
        yield ()
    for k in range(minsize,n+1):
        for rst in parts(n-k,k):
            yield (k,)+rst
def c(n):
    x=12*n-3
    y=isqrt(x)
    return 3*n-y-int(y*y<x)
assert all(any(b==a+1 for a,b in zip(p,p[1:])) for p in combinations(range(1,7),4))
for i in range(4):
    K=i*(i-1)//2
    T=max(0,i-1)
    assert 14+2*i+K-T<=21
for u,ge,expected in [(1,22,[(13,),(1,12),(2,11),(3,10)]),(2,21,[(12,),(1,11)])]:
    N=14-u
    out=sorted((p for p in parts(N) if sum(c(x) for x in p)>=ge),key=lambda p:-p[-1])
    assert out==expected
    caps=[]
    for P in out:
        e=ge-sum(c(x) for x in P[:-1])
        caps.append((P,e,3*P[-1]-3-e))
        if len(P)>1 and u==1:
            assert c(P[-1])+c(P[0])==ge or P[0]==1
    assert max(j[2] for j in caps)<=14
    print("u =",u,"main edge floors and walk caps:",caps)
print("all scalar and support-mask checks passed")
