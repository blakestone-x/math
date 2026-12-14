# Exact rational Python 3 diagnostics; the geometric reductions are proved in theorem.md.
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
pi_lo,pi_hi=F(157,50),F(22,7)
s3lo,s3hi=F(1732,1000),F(1733,1000)
assert s3lo**2<3<s3hi**2
def cos_lo(x): return 1-x*x/2
def cos_hi(x): return 1-x*x/2+x**4/24
def sin_lo(x): return x-x**3/6
def sin_hi(x): return x-x**3/6+x**5/120
assert 2*cos_lo(pi_hi/18)/s3hi>F("1.136")
assert 2*cos_hi(pi_lo/18)/s3lo<F("1.139")
Rhi=F(".578")
assert 1/s3lo<Rhi
assert sin_hi(pi_hi/9)<F(".35") and cos_hi(pi_lo/9)<F(".95")
assert sin_hi(2*pi_hi/9)<F(".65") and cos_hi(2*pi_lo/9)<F(".77")
assert sin_lo(pi_lo/9)>F(1,3) and sin_lo(2*pi_lo/9)>F(".64")
for S,C,K,rho in [(".35",".95",".9792",".43"),(".65",".77",".9267",".48")]:
    S,C,K,rho=map(F,(S,C,K,rho))
    assert 1-Rhi**2*S*S>K*K
    assert K-Rhi*C>rho
rho=F(".43")
assert 2*rho/3>F(".24")
assert rho+F(".48")==F(".91")
assert 2*rho*F(".64")>F(".55")
assert 2*rho*rho>F(".55")**2
# Angular indices doubled, in 20-degree units.
shorts=tuple(range(4,17,2))
long=1
def gap(i,j): return min(abs(i-j),18-abs(i-j))
assert gap(long,10)==9
for T in combinations(shorts+(long,),3):
    if long not in T:
        assert max(gap(a,b) for a,b in combinations(T,2))>=4
    else:
        a,b=[x for x in T if x!=long]
        assert max(gap(a,long),gap(b,long))>=5 or gap(a,b)>=6
Q,m=F(".146"),F(".104")
assert Q*Q<2*m*m and F("1.136")-2*Q>8*m
assert 5*m==F(".52") and 2*m==F(".208") and 13*m/2==F(".676")
def parts(n,lo=1):
    if n==0:
        yield ()
    for j in range(lo,n+1):
        for tail in parts(n-j,j): yield (j,)+tail
def c(n):
    x=12*n-3; j=isqrt(x)
    return 3*n-j-int(j*j!=x)
seen={}
for P in parts(14):
    if len(P)<2 or sum(map(c,P))<23: continue
    fl=[23-sum(c(s) for j,s in enumerate(P) if j!=i) for i in range(len(P))]
    cap=max(3*s-3-e for s,e in zip(P,fl) if s>1)
    seen[P]=(fl[-1],cap)
assert seen=={
    (1,13):(23,13),(2,12):(22,11),(1,1,12):(23,10),
    (3,11):(20,10),(4,10):(18,9),(5,9):(16,8),
    (6,8):(14,7),(7,7):(11,7),
}
assert all(any(b==a+1 for a,b in zip(p,p[1:])) for p in combinations(range(1,7),4))
for P,(floor,cap) in sorted(seen.items(),key=lambda p:(-p[0][-1],len(p[0]))):
    print(P,"main edge floor",floor,"largest walk cap",cap)
print("all rational and finite role checks passed")
