"""Exact constant bounds and an independent counting check of cusp moments."""
from fractions import Fraction as F
from math import gcd, prod
from collections import Counter
lo,hi=F(314,100),F(22,7)
u=F(1,100)
Q=2 # worst case after using Q^2 s <= 1/1000
s=F(1,1000*Q**2)
Qs=F(1,1000*Q)
Q2rho=u/1000
C=4*hi*u
Bmin=F(3,4)
assert C<F(13,100) and 4*lo*(1-s*s)>12
assert 12>2*s*(1+12*u)
assert C*(1+s*s/2)<F(1,4)
assert 1-2*u*s>=F(3,4) and 2*F(4,3)**2<=4
assert 2*(1+s)<=3 and 8*Q2rho<1
assert 6+F(4,Q)<=8
assert 2*(8+F(2,Q**2))+F(6,Q)<=20
assert C*2<=1
assert 4*hi*Qs*s*(1+F(1,Q))<=F(1,1000)
lower=4*lo-F(21,1000)/Bmin
assert lower>=F(124,10)
assert 4/(1-u*s)**2<=8
assert 2*hi/(1-2*hi*u)<=7
assert 7+2*hi*s<=8 and 2*8+7==23
assert 8*(1+7*u)*(1+u)<=9
upper=(8+7*u)*F(3,2)+(9+23)*Qs/Bmin
assert upper<=F(122,10)
print("PASS: lower and upper coefficients on u B:",lower,upper)
assert F(1,8)+F(1,8)==1-Bmin
# Product and dot-product distributions on Z/QZ. A single xy has
# Fourier transform gcd(j,Q)/Q at j; 2k+1 independent summands give
# M_k/Q as the probability mass function at r.
total=0
for q in range(2,65):
    V=range(q)
    raw=Counter((x*y)%q for x in V for y in V)
    divs=[d for d in range(1,q+1) if q%d==0]
    primes=[d for d in divs if d>1 and all(d%j for j in range(2,d))]
    def M(k,r):
        return sum(F(1,h**(2*k))*prod(1-F(1,p**(2*k+1)) for p in primes if (q//h)%p==0)
                   for h in divs if r%h==0)
    dist=raw
    for n in range(1,6):
        if n>1:
            dist={r:sum(dist[(r-i)%q]*raw[i] for i in V) for r in V}
        if n%2:
            for r in V:
                assert F(dist[r],q**(2*n))==M(n//2,r)/q
                total+=1
    for r in V:
        A,B=M(0,r),M(1,r)
        assert 0<A<=q and Bmin<=B<=2
        w=min(1,3*B/(2*A))
        assert w>=F(1,q)
        if q==2 or gcd(r,q)==1:assert w==1
print("PASS: independent dot-product counts through Q=64;",total,"moment checks.")
