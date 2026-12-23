"""Exact k=14 candidate constants, D_m<=2.25 and one-zero run case."""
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






centers=[(F("1.154493551"),F(0)),(F("-.949928400"),F(0)),
 (F("-.850425509"),F(".427561414")),(F("-.850425509"),F("-.427561414")),
 (F("-.571397837"),F(".768805130")),(F("-.571397837"),F("-.768805130")),
 (F("-.167311197"),F(".954351079")),(F("-.167311197"),F("-.954351079")),
 (F(".283681094"),F(".945312295")),(F(".283681094"),F("-.945312295")),
 (F(".697002452"),F(".740953174")),(F(".697002452"),F("-.740953174")),
 (F("1.006168421"),F(".383015657")),(F("1.006168421"),F("-.383015657"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(15):
  a=sc(pow(c0,14-j),comb(14,j))
  if j<=13:a=add(a,sc(pow(c0,13-j),-comb(13,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,15))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F("1.154492");bh=F("1.154495");rr=F(".950");eta=F(".987");g1=F("1.018");l1=F("1.017");g2=F("1.077");l2=F("1.076")
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
assert mq(centers[1])<(rr-rad)**2
for i in range(2,10):
 c0=centers[i];assert mq(c0)<(eta-rad)**2
 assert mq(sub((F(1),F(0)),c0))>(1+rad)**2
 assert mq(sub((F(1),F(0)),pow(c0,14)))>(F(1,2)+14*rad*eta**13)**2
for i in (10,11):assert mq(centers[i])<(g1-rad)**2 and mq(centers[i])>(l1+rad)**2
for i in (12,13):assert mq(centers[i])<(g2-rad)**2 and mq(centers[i])>(l2+rad)**2
assert g1**8<bl and g2**15<bl**8
X=sp.Symbol('X');P=sp.Poly(X**14-X**13-1,X,domain=sp.QQ)
assert sp.Poly(X**14-X**13-1,X,modulus=3).is_irreducible
q=F(".866182");E=F("7.474");c=F("1.146");cg=F("1.25");Dr=E-1;Dm=F("2.25")
assert 1/bl<q and bh**14<E
assert cg*q**15<F(1,4) and 1+cg*q**15<c<bl
assert cg/bl**2<c/bl and 1+bl**(-23)<c
assert max(cg*q**d*(d-13) for d in range(15,180))<Dm
assert q*F(168,167)<1
for a in (1,14):
 for j in range(1,180//a+1):
  v=a*j;D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,180-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+15-a+t-13
   assert r/(1+r)*(e+D)<Dm
assert q**180*(180+1+Dr)<Dm
assert q*(182+Dr)/(181+Dr)<1
assert cg*bh**7<4 and cg/bl<F(3,2)
assert max(rr,rr**14/(1-rr**14))+rr**15/(1-rr**15)<2
assert max(2*eta,4*eta**14)+eta**15/(1-eta**15)<9
assert 2*g1/(g1-1)<114 and 2*g2/(g2-1)<29
# one-zero mixed case: p^t(t+beta) decreases for t>=1
pp=q**14
assert pp*(1+bh)<F(3,10) and pp*(2+bh)/(1+bl)<1
s=91;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(42,100)
assert (2+4*c*Dm/s)*c/F(42,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(42,100)<635
assert (1/(1-E/lam))*(1+635*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 637*c/(1-E/lam)+1/(1-E/lam)<800
assert 9*t<F(1,100)
assert 1-c/bl>F(1,140)
for s in (320,321):
 assert (1-c/bl)*bl**((s+14)//2)>s
 assert 800*s*s/bl**s<1
 assert F(13,14)*s-14-Dr-E+bl+F(1,14)>1
assert bl**29-1>29
for d in range(29,400):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=13*((d-1)//14-1)
 assert den>Dmax,(d,den,Dmax)
d=400
assert (bl**d-1)*(1-rr**d)*(1-eta**d)**8*(l1**d-1)**2*(l2**d-1)**2>d**14
assert bl>F(d+1,d)**14
s=4500
assert 114**8*140*(s+10)<s**8
assert 29**15*(140*(s+10))**8<(8*s)**15
assert (s+4)*(s+18)**8*(2*s)**2*(9*s)**2<400*s**13
for j in range(s,s+48):assert bl**(j//48)>j
assert 500*s**13*(4*s*q**(s//2)+20*s*s*q**s)<1
assert 5**11*361*23*s**68*q**s<1
assert F(s+1,s)**68<bl
assert 57**8*s<s**8 and 15**15*s**8<s**15
assert (s+4)*(s+11)**8*(2*s+4)**4<100*s**13
assert 80200*s**15*q**s<1
print("PASS k14 exact root, deficit, rank, divisibility and tail constants")

