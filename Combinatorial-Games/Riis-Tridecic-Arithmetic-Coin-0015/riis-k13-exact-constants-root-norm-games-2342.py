"""Exact k=13 candidate constants with two exterior pairs and D_m<=2.12."""
from fractions import Fraction as F
from math import comb,lcm
import sympy as sp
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





centers=[(F("1.163119791"),F(0)),
 (F("-.916823955"),F(".235671487")),(F("-.916823955"),F("-.235671487")),
 (F("-.693151241"),F(".651939555")),(F("-.693151241"),F("-.651939555")),
 (F("-.296325013"),F(".915480938")),(F("-.296325013"),F("-.915480938")),
 (F(".184686946"),F(".963251266")),(F(".184686946"),F("-.963251266")),
 (F(".644760591"),F(".781101784")),(F(".644760591"),F("-.781101784")),
 (F(".995292776"),F(".411151750")),(F(".995292776"),F("-.411151750"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(14):
  a=sc(pow(c0,13-j),comb(13,j))
  if j<=12:a=add(a,sc(pow(c0,12-j),-comb(12,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,14))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F("1.163118");bh=F("1.163121");rr=F(".947");eta=F(".981");g1=F("1.013");l1=F("1.012");g2=F("1.077");l2=F("1.076")
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
for i in (1,2):assert mq(centers[i])<(rr-rad)**2 and 1-centers[i][0]-rad>F("1.9")
for i in range(1,9):assert mq(centers[i])<(eta-rad)**2
for i in (9,10):assert mq(centers[i])<(g1-rad)**2 and mq(centers[i])>(l1+rad)**2
for i in (11,12):assert mq(centers[i])<(g2-rad)**2 and mq(centers[i])>(l2+rad)**2
assert g1**10<bl and g2**2<bl
X=sp.Symbol('X');P=sp.Poly(X**13-X**12-1,X,domain=sp.QQ)
assert sp.Poly(X**13-X**12-1,X,modulus=19).is_irreducible
q=F(".859758");E=F("7.131");c=F("1.152");cg=F("1.25");Dr=E-1;Dm=F("2.12")
assert 1/bl<q and bh**13<E
assert cg*q**14<F(1,4) and 1+cg*q**14<c<bl
assert cg/bl**2<c/bl and 1+bl**(-21)<c
assert max(cg*q**d*(d-12) for d in range(14,160))<Dm
assert q*F(149,148)<1
for a in (1,13):
 for j in range(1,160//a+1):
  v=a*j;D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,160-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+14-a+t-12
   assert r/(1+r)*(e+D)<Dm
assert q**160*(160+1+Dr)<Dm
assert q*(162+Dr)/(161+Dr)<1
assert cg**2*bh**13<16 and cg/bl<F(3,2)
assert max(2*rr/F("1.9"),rr**13/(1-rr**13))+rr**14/(1-rr**14)<2
assert 2*eta/(1-eta)<104
assert 2*g1/(g1-1)<156 and 2*g2/(g2-1)<29
s=84;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(41,100)
assert (2+4*c*Dm/s)*c/F(41,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(41,100)<585
assert (1/(1-E/lam))*(1+585*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 587*c/(1-E/lam)+1/(1-E/lam)<700
assert 9*t<F(1,100)
assert 1-c/bl>F(1,110)
for s in (250,251):
 assert (1-c/bl)*bl**((s+13)//2)>s
 assert 700*s*s/bl**s<bl+1-Dm
 assert F(12,13)*s-13-Dr-E+bl+F(1,13)>1
assert bl**27-1>27
for d in range(27,350):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=12*((d-1)//13-1)
 assert den>Dmax,(d,den,Dmax)
d=350
assert (bl**d-1)*(1-eta**d)**8*(l1**d-1)**2*(l2**d-1)**2>d**13
assert bl>F(d+1,d)**13
s=3600
assert 156**10*110*(s+9)<s**10
assert 29**2*110*(s+9)<(6*s)**2
assert (s+104)**8*(2*s)**2*(7*s)**2<300*s**12
for j in range(s,s+45):assert bl**(j//45)>j
assert 350*s**12*(4*s*q**(s//2)+20*s*s*q**s)<1
assert 5**10*225*23*s**61*q**s<1
assert F(s+1,s)**61<bl
assert 78**10*s<s**10 and 15**2*s<s**2
assert (s+54)**8*(2*s+4)**4<100*s**12
assert 70200*s**14*q**s<1
print("PASS k13 exact root, deficit, rank, divisibility and tail constants")

