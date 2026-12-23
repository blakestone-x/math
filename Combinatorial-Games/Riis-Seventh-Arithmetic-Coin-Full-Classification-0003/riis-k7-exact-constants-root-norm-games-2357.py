"""Exact k7 candidate: root, rank, deficit and norm constants."""
from fractions import Fraction as F
from math import comb,lcm
import sympy as sp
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
centers=[(F("1.255422871"),F(0)),
 (F("-.798553200"),F(".421096600")),(F("-.798553200"),F("-.421096600")),
 (F("-.109347067"),F(".933579701")),(F("-.109347067"),F("-.933579701")),
 (F(".780188832"),F(".705328644")),(F(".780188832"),F("-.705328644"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(8):
  a=sc(pow(c0,7-j),comb(7,j))
  if j<=6:a=add(a,sc(pow(c0,6-j),-comb(6,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,8))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F("1.255421");bh=F("1.255425");rr=F(".904");eta=F(".941");gamma=F("1.053");gl=F("1.051")
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
for i in (1,2):
 assert mq(centers[i])<(rr-rad)**2
 assert mq(sub((F(1),F(0)),centers[i]))>(F("1.8")+rad)**2
for i in range(1,5):assert mq(centers[i])<(eta-rad)**2
for i in (5,6):assert mq(centers[i])<(gamma-rad)**2 and mq(centers[i])>(gl+rad)**2
assert gamma**4<bl
X=sp.Symbol('X');P=sp.Poly(X**7-X**6-1,X,domain=sp.QQ)
assert sp.Poly(X**7-X**6-1,X,modulus=2).is_irreducible
q=F(".796547");E=F("4.916");c=F("1.21");cg=F("1.25");Dr=E-1
assert 1/bl<q and bh**7<E
assert cg*q**8<F(1,4) and 1+cg*q**8<c<bl
assert cg<bl and cg/bl**2<c/bl and 1+bl**(-10)<c
assert max(cg*q**d*(d-6) for d in range(8,80))<2
assert q*F(75,74)<1
for a in (1,7):
 for j in range(1,80//a+1):
  v=a*j
  D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,80-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+8-a+t-6
   assert r/(1+r)*(e+D)<2
assert q**80*(80+1+Dr)<2 and q*(82+Dr)/(81+Dr)<1
assert cg**2*bh**7<9
assert cg/bl<F(3,2)
assert max(2*rr/F("1.8"),rr**7/(1-rr**7))+rr**8/(1-rr**8)<2
assert 2*eta/(1-eta)<32
assert 2*gamma/(gamma-1)<40
s=52;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(39,100)
assert (2+4*c*2/s)*c/F(39,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(39,100)<280
assert (1/(1-E/lam))*(1+280*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 282*c/(1-E/lam)+1/(1-E/lam)<380
assert 9*t<F(1,100)
assert 1-c/bl>F(1,30)
for s in (115,116):
 assert (1-c/bl)*bl**((s+7)//2)>s
 assert 380*s*s/bl**s<bl-1
 assert F(6,7)*s-7-Dr-E+bl+F(1,7)>1
assert bl**15-1>15
for d in range(15,180):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=6*((d-1)//7-1)
 assert den>Dmax,(d,den,Dmax)
d=180
assert (bl**d-1)*(1-eta**d)**4*(gl**d-1)**2>d**7
assert bl>F(d+1,d)**7
s=1000
assert 40**4*30*(s+5)<s**4
assert (s+32)**4*(2*s)**2<5*s**6
for j in range(s,s+27):assert bl**(j//27)>j
assert 6*s**6*(3*s*q**(s//2)+20*s*s*q**s)<1
assert 15625*23*s**30*q**s<1
assert F(s+1,s)**30<bl
assert 20**4*s<s**4
assert 38200*s**8*q**s<1
print("PASS k7 exact root, deficit, rank, divisibility and tail constants")

