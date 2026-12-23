"""Exact k=12 candidate constants, two exterior conjugate pairs."""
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




centers=[(F("1.172950750"),F(0)),(F("-.941469617"),F(0)),
 (F("-.806724003"),F(".491348418")),(F("-.806724003"),F("-.491348418")),
 (F("-.438075769"),F(".848006511")),(F("-.438075769"),F("-.848006511")),
 (F(".067645973"),F(".970986259")),(F(".067645973"),F("-.970986259")),
 (F(".580342921"),F(".823210815")),(F(".580342921"),F("-.823210815")),
 (F(".981070312"),F(".443449454")),(F(".981070312"),F("-.443449454"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(13):
  a=sc(pow(c0,12-j),comb(12,j))
  if j<=11:a=add(a,sc(pow(c0,11-j),-comb(11,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,13))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F("1.172949");bh=F("1.172952");rr=F(".942");eta=F(".974");g1=F("1.008");l1=F("1.007");g2=F("1.077");l2=F("1.076")
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
assert mq(centers[1])<(rr-rad)**2
for i in range(2,8):assert mq(centers[i])<(eta-rad)**2
for i in (8,9):assert mq(centers[i])<(g1-rad)**2 and mq(centers[i])>(l1+rad)**2
for i in (10,11):assert mq(centers[i])<(g2-rad)**2 and mq(centers[i])>(l2+rad)**2
assert g1**16<bl and g2**2<bl
X=sp.Symbol('X');P=sp.Poly(X**12-X**11-1,X,domain=sp.QQ)
assert sp.Poly(X**12-X**11-1,X,modulus=5).is_irreducible
q=F(".852552");E=F("6.783");c=F("1.16");cg=F("1.25");Dr=E-1
assert 1/bl<q and bh**12<E
assert cg*q**13<F(1,4) and 1+cg*q**13<c<bl
assert cg/bl**2<c/bl and 1+bl**(-19)<c
assert max(cg*q**d*(d-11) for d in range(13,140))<2
assert q*F(130,129)<1
for a in (1,12):
 for j in range(1,140//a+1):
  v=a*j
  D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,140-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+13-a+t-11
   assert r/(1+r)*(e+D)<2
assert q**140*(140+1+Dr)<2
assert q*(142+Dr)/(141+Dr)<1
assert cg*bh**6<4 and cg/bl<F(3,2)
assert max(rr,rr**12/(1-rr**12))+rr**13/(1-rr**13)<2
assert 2*eta/(1-eta)<76
assert 2*g1/(g1-1)<253 and 2*g2/(g2-1)<29
s=78;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(41,100)
assert (2+4*c*2/s)*c/F(41,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(41,100)<525
assert (1/(1-E/lam))*(1+525*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 527*c/(1-E/lam)+1/(1-E/lam)<650
assert 9*t<F(1,100)
assert 1-c/bl>F(1,95)
for s in (230,231):
 assert (1-c/bl)*bl**((s+12)//2)>s
 assert 650*s*s/bl**s<bl-1
 assert F(11,12)*s-12-Dr-E+bl+F(1,12)>1
assert bl**25-1>25
for d in range(25,300):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=11*((d-1)//12-1)
 assert den>Dmax,(d,den,Dmax)
d=300
assert (bl**d-1)*(1-rr**d)*(1-eta**d)**6*(l1**d-1)**2*(l2**d-1)**2>d**12
assert bl>F(d+1,d)**12
s=3200
assert 253**16*95*(s+8)<s**16
assert 29**2*95*(s+8)<(6*s)**2
assert (s+4)*(s+76)**6*(2*s)**2*(7*s)**2<250*s**11
for j in range(s,s+42):assert bl**(j//42)>j
assert 300*s**11*(4*s*q**(s//2)+20*s*s*q**s)<1
assert 5**9*225*23*s**56*q**s<1
assert F(s+1,s)**56<bl
assert 127**16*s<s**16 and 15**2*s<s**2
assert (s+4)*(s+40)**6*(2*s+4)**4<100*s**11
assert 65200*s**13*q**s<1
print("PASS k12 exact root, deficit, rank, divisibility and tail constants")

