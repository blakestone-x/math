"""Exact algebraic and analytic constant certificate for p=q^6 rank-order proof."""
from fractions import Fraction as F
from math import comb,lcm
import sympy as sp
# Irreducible mod 2: x^6+x^5+1 has no irreducible factor of degree <=3.
def rem(a,b):
 while a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
 return a
for b in (0b10,0b11,0b111,0b1011,0b1101):assert rem(0b1100001,b)
# Rouché linear term dominates remainder in six rational Gaussian discs.
def add(a,b):return(a[0]+b[0],a[1]+b[1])
def mul(a,b):return(a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def sc(a,u):return(a[0]*u,a[1]*u)
def pow(a,k):
 z=(F(1),F(0))
 for _ in range(k):z=mul(z,a)
 return z
def ma(a):return abs(a[0])+abs(a[1])
def mq(a):return a[0]**2+a[1]**2
def sub(a,b):return(a[0]-b[0],a[1]-b[1])
centers=[(F("1.285199033"),F(0)),(F("-.881271462"),F(0)),
 (F("-.373332706"),F(".829644603")),(F("-.373332706"),F("-.829644603")),
 (F(".671368920"),F(".784851159")),(F(".671368920"),F("-.784851159"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(7):
  a=sc(pow(c0,6-j),comb(6,j))
  if j<=5:a=add(a,sc(pow(c0,5-j),-comb(5,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,7))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F(1285,1000);bh=F(128521,100000);rr=F(882,1000);eta=F(911,1000);gamma=F(1034,1000);gl=F(1032,1000)
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
assert mq(centers[1])<(rr-rad)**2
for i in (2,3):assert mq(centers[i])<(eta-rad)**2
for i in (4,5):assert mq(centers[i])<(gamma-rad)**2 and mq(centers[i])>(gl+rad)**2
assert gamma**7<bl
# Real root q bound and mean/deficit constants.
q=F(779,1000);E=F(451,100);c=F(5,4);Dr=F(351,100)
assert 1/bl<q and bh**6<E
assert c<bl and 1-c/bl>F(1,40)
assert c*q**7<F(1,4)
assert c*q**7*(7-5+2)<2 and q*F(5,4)<1
assert F(1,5)*(11-5+Dr)<2
r12=E*q**12
assert r12/(1+r12)*(12-5+Dr)<2
assert q*(1+r12)/(1+q*r12)*(13-5+Dr)/(12-5+Dr)<1
assert c*bh**3<3 and bh**3<3
assert max(rr,rr**6/(1-rr**6))+rr**7/(1-rr**7)<2
assert 2*eta/(1-eta)<21
assert 2*gamma/(gamma-1)<62
# Rank filter constants at scale 45, monotone thereafter.
s=45; lam=bl**s;t=F(s,1)/lam
assert F(s+1,s)<bl
assert (1-c/bl)*lam-E>E+4*c*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c)
G=(1-E/lam)*x0-2*E*t
assert G>F(38,100)
assert (2+4*c*2/s)*c/F(38,100)<8
assert (2+4*E*Dr/s)*c*E**2/F(38,100)<230
assert (1/(1-E/lam))*(1+230*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 10*c/(1-E/lam)+1/(1-E/lam)<20
assert 232*c/(1-E/lam)+1/(1-E/lam)<350
assert 10*t<F(1,100)
# Equal-mean pure-run comparisons outside finite base.
assert (1-c/bl)*bl**19>bh
assert bl**13*(bl-1)>E-bl
assert bh**7*(bh-1)<bl**6-bh
assert bl**7*(bl**2-1)>E-bl
assert (1-c/bl**2)*bl**18>E
# Common period and tail constants.
for s in (111,112):
 assert (1-c/bl)*bl**((s+6)//2)>s
 assert 350*s*s/bl**s<bl-1
 assert F(5,6)*s-6-Dr-E+bl+F(1,6)>1
assert bl**13-1>13
# Exact divisibility exclusions for all 13 <= d <= 119.
X=sp.Symbol('X');P=sp.Poly(X**6-X**5-1,X,domain=sp.QQ)
cnt=0
for d in range(13,120):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=5*((d-1)//6-1)
 assert den>Dmax,(d,den,Dmax)
 cnt+=1
d=120
assert (bl**d-1)*(1-rr**d)*(1-eta**d)**2*(gl**d-1)**2>d**6
assert bl>F(d+1,d)**6
# High tail norm and period split.
s=1000
assert 62**7*40*(s+5)<s**7
assert (s+4)*(s+21)**2*(2*s)**2<5*s**5
for j in range(s,s+24):assert bl**(j//24)>j
assert 60<s*s
assert 6*s**5*(3*s*q**(s//2)+20*s*s*q**s)<1
assert 3125*23*s**25*q**s<1
assert F(s+1,s)**25<bl
assert 31**7*s<s**7
assert 35200*s**7*q**s<1
print("PASS six exact isolated roots, irreducibility, mixed/run and kernel constants, divisibility",cnt,"and asymptotic norm tails")

