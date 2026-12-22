"""Exact k=9 candidate root, rank, deficit and norm constants."""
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


centers=[(F("1.213149723"),F(0)),
 (F("-.860820528"),F(".334352259")),(F("-.860820528"),F("-.334352259")),
 (F("-.416834007"),F(".841919773")),(F("-.416834007"),F("-.841919773")),
 (F(".269351938"),F(".940578401")),(F(".269351938"),F("-.940578401")),
 (F(".901727736"),F(".575312094")),(F(".901727736"),F("-.575312094"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(10):
  a=sc(pow(c0,9-j),comb(9,j))
  if j<=8:a=add(a,sc(pow(c0,8-j),-comb(8,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,10))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F(1213,1000);bh=F(1213151,1000000);rr=F(924,1000);eta=F(979,1000);gamma=F(1070,1000);gl=F(1069,1000)
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
for i in (1,2):assert mq(centers[i])<(rr-rad)**2 and 1-centers[i][0]-rad>F(18,10)
for i in range(1,7):assert mq(centers[i])<(eta-rad)**2
for i in (7,8):assert mq(centers[i])<(gamma-rad)**2 and mq(centers[i])>(gl+rad)**2
assert gamma**11<bl**4
X=sp.Symbol('X');P=sp.Poly(X**9-X**8-1,X,domain=sp.QQ)
assert sp.Poly(X**9-X**8-1,X,modulus=2).is_irreducible
q=F(825,1000);E=F(570,100);c=F(237,200);cg=F(5,4);Dr=E-1
assert 1/bl<q and bh**9<E
assert cg*q**10<F(1,4) and 1+cg*q**10<c<bl
assert cg/bl**2<c/bl and 1+bl**(-13)<c
assert max(cg*q**d*(d-8) for d in range(10,100))<2
assert q*F(93,92)<1
for a in (1,9):
 for j in range(1,100//a+1):
  v=a*j
  D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,100-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+10-a+t-8
   assert r/(1+r)*(e+D)<2
assert q**100*(100+1+Dr)<2
assert q*(102+Dr)/(101+Dr)<1
assert cg**2*bh**9<9 and cg/bl<F(3,2)
assert max(2*rr/F(18,10),rr**9/(1-rr**9))+rr**10/(1-rr**10)<2
assert 2*eta/(1-eta)<94
assert 2*gamma/(gamma-1)<31
s=59;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(39,100)
assert (2+4*c*2/s)*c/F(39,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(39,100)<380
assert (1/(1-E/lam))*(1+380*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 382*c/(1-E/lam)+1/(1-E/lam)<480
assert 9*t<F(1,100)
assert 1-c/bl>F(1,50)
for s in (160,161):
 assert (1-c/bl)*bl**((s+9)//2)>s
 assert 480*s*s/bl**s<bl-1
 assert F(8,9)*s-9-Dr-E+bl+F(1,9)>1
assert bl**19-1>19
for d in range(19,250):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=8*((d-1)//9-1)
 assert den>Dmax,(d,den,Dmax)
d=250
assert (bl**d-1)*(1-eta**d)**6*(gl**d-1)**2>d**9
assert bl>F(d+1,d)**9
s=2100
assert 31**11*(50*(s+6))**4<s**11
assert (s+94)**6*(2*s)**2<6*s**8
for j in range(s,s+33):assert bl**(j//33)>j
assert 7*s**8*(3*s*q**(s//2)+20*s*s*q**s)<1
assert 5**8*23*s**39*q**s<1
assert F(s+1,s)**39<bl
assert 16**11*s**4<s**11
assert (s+49)**6*(2*s+4)**2<100*s**8
assert 48200*s**10*q**s<1
print("PASS k9 exact root, deficit, rank, divisibility and tail constants")

