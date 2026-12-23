"""Exact k=11 candidate constants, degree-nine minimal field."""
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



centers=[(F("1.184276322"),F(0)),
 (F("-.895313919"),F(".276625776")),(F("-.895313919"),F("-.276625776")),
 (F("-.588523113"),F(".739937989")),(F("-.588523113"),F("-.739937989")),
 (F("-.070510416"),F(".961675885")),(F("-.070510416"),F("-.961675885")),
 (F(".962209287"),F(".480800943")),(F(".962209287"),F("-.480800943")),
 (F(".5"),F(".866025404")),(F(".5"),F("-.866025404"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(12):
  a=sc(pow(c0,11-j),comb(11,j))
  if j<=10:a=add(a,sc(pow(c0,10-j),-comb(10,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,12))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F("1.184275");bh=F("1.184278");rr=F(".938");eta=F(".965");gamma=F("1.076");gl=F("1.075")
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
for i in (1,2):assert mq(centers[i])<(rr-rad)**2 and 1-centers[i][0]-rad>F(18,10)
for i in range(1,7):assert mq(centers[i])<(eta-rad)**2
for i in (7,8):assert mq(centers[i])<(gamma-rad)**2 and mq(centers[i])>(gl+rad)**2
# unit pair are precisely the roots of cyclotomic factor, isolated by rational bounds
for i in (9,10):
 assert centers[i][0]==F(1,2) and (abs(centers[i][1])-rad)**2<F(3,4)<(abs(centers[i][1])+rad)**2
assert gamma**9<bl**4
X=sp.Symbol('X');P=sp.Poly(X**9-X**7-X**6+X**4+X**3-X-1,X,domain=sp.QQ)
assert P*sp.Poly(X**2-X+1,X,domain=sp.QQ)==sp.Poly(X**11-X**10-1,X,domain=sp.QQ)
assert sp.Poly(P.as_expr(),X,modulus=2).is_irreducible
q=F(".8444");E=F("6.427");c=F("1.167");cg=F("1.25");Dr=E-1
assert 1/bl<q and bh**11<E
assert cg*q**12<F(1,4) and 1+cg*q**12<c<bl
assert cg/bl**2<c/bl and 1+bl**(-17)<c
assert max(cg*q**d*(d-10) for d in range(12,120))<2
assert q*F(111,110)<1
for a in (1,11):
 for j in range(1,120//a+1):
  v=a*j;D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,120-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+12-a+t-10
   assert r/(1+r)*(e+D)<2
assert q**120*(120+1+Dr)<2
assert q*(122+Dr)/(121+Dr)<1
assert cg**2*bh**11<16 and cg/bl<F(3,2)
assert max(2*rr/F(18,10),rr**11/(1-rr**11))+rr**12/(1-rr**12)<2
assert 2*eta/(1-eta)<56
assert 2*gamma/(gamma-1)<29
s=71;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(40,100)
assert (2+4*c*2/s)*c/F(40,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(40,100)<480
assert (1/(1-E/lam))*(1+480*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 482*c/(1-E/lam)+1/(1-E/lam)<600
assert 9*t<F(1,100)
assert 1-c/bl>F(1,70)
for s in (200,201):
 assert (1-c/bl)*bl**((s+11)//2)>s
 assert 600*s*s/bl**s<bl-1
 assert F(10,11)*s-11-Dr-E+bl+F(1,11)>1
assert bl**23-1>23
for d in range(23,300):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=10*((d-1)//11-1)
 assert den>Dmax,(d,den,Dmax)
d=300
assert (bl**d-1)*(1-eta**d)**6*(gl**d-1)**2>d**9
assert bl>F(d+1,d)**9
s=2100
assert 29**9*(70*(s+8))**4<(3*s)**9
assert (s+56)**6*(4*s)**2<20*s**8
for j in range(s,s+33):assert bl**(j//33)>j
assert 21*s**8*(4*s*q**(s//2)+20*s*s*q**s)<1
assert 5**6*81*23*s**41*q**s<1
assert F(s+1,s)**41<bl
assert 15**9*s**4<s**9
assert (s+30)**6*(2*s+4)**2<100*s**8
assert 60200*s**10*q**s<1
print("PASS k11 exact degree-nine root, deficit, rank, divisibility and tail constants")

