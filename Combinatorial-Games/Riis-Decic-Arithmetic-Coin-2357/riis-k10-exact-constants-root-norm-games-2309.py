"""Exact k=10 candidate root, rank, deficit and norm constants."""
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



centers=[(F("1.197491434"),F(0)),(F("-.929570128"),F(0)),
 (F("-.737196188"),F(".575222570")),(F("-.737196188"),F("-.575222570")),
 (F("-.232159208"),F(".924424140")),(F("-.232159208"),F("-.924424140")),
 (F(".398627915"),F(".906913117")),(F(".398627915"),F("-.906913117")),
 (F(".936766828"),F(".524312122")),(F(".936766828"),F("-.524312122"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(11):
  a=sc(pow(c0,10-j),comb(10,j))
  if j<=9:a=add(a,sc(pow(c0,9-j),-comb(9,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,11))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F("1.19749");bh=F("1.197493");rr=F(".930");eta=F(".991");gamma=F("1.074");gl=F("1.073")
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
assert mq(centers[1])<(rr-rad)**2
for i in range(2,8):
 c0=centers[i]
 assert mq(c0)<(eta-rad)**2
 assert mq(sub((F(1),F(0)),c0))>(1+rad)**2
 assert mq(sub((F(1),F(0)),pow(c0,10)))>(F(1,2)+10*rad*eta**9)**2
for i in (8,9):assert mq(centers[i])<(gamma-rad)**2 and mq(centers[i])>(gl+rad)**2
assert gamma**5<bl**2
X=sp.Symbol('X');P=sp.Poly(X**10-X**9-1,X,domain=sp.QQ)
assert sp.Poly(X**10-X**9-1,X,modulus=17).is_irreducible
q=F(".835081");E=F("6.064");c=F("1.175");cg=F("1.25");Dr=E-1
assert 1/bl<q and bh**10<E
assert cg*q**11<F(1,4) and 1+cg*q**11<c<bl
assert cg/bl**2<c/bl and 1+bl**(-15)<c
assert max(cg*q**d*(d-9) for d in range(11,100))<2
assert q*F(92,91)<1
for a in (1,10):
 for j in range(1,100//a+1):
  v=a*j
  D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,100-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+11-a+t-9
   assert r/(1+r)*(e+D)<2
assert q**100*(100+1+Dr)<2
assert q*(102+Dr)/(101+Dr)<1
assert cg*bh**5<4 and cg/bl<F(3,2)
assert max(rr,rr**10/(1-rr**10))+rr**11/(1-rr**11)<2
assert max(2*eta,4*eta**10)+eta**11/(1-eta**11)<15
assert 2*gamma/(gamma-1)<30
s=65;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(40,100)
assert (2+4*c*2/s)*c/F(40,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(40,100)<425
assert (1/(1-E/lam))*(1+425*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 427*c/(1-E/lam)+1/(1-E/lam)<550
assert 9*t<F(1,100)
assert 1-c/bl>F(1,55)
for s in (180,181):
 assert (1-c/bl)*bl**((s+10)//2)>s
 assert 550*s*s/bl**s<bl-1
 assert F(9,10)*s-10-Dr-E+bl+F(1,10)>1
assert bl**21-1>21
for d in range(21,300):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=9*((d-1)//10-1)
 assert den>Dmax,(d,den,Dmax)
d=300
assert (bl**d-1)*(1-rr**d)*(1-eta**d)**6*(gl**d-1)**2>d**10
assert bl>F(d+1,d)**10
s=2200
assert 30**5*(55*(s+7))**2<(2*s)**5
assert (s+4)*(s+30)**6*(3*s)**2<12*s**9
for j in range(s,s+36):assert bl**(j//36)>j
assert 13*s**9*(4*s*q**(s//2)+20*s*s*q**s)<1
assert 5**7*49*23*s**44*q**s<1
assert F(s+1,s)**44<bl
assert 15**5*s**2<s**5
assert (s+4)*(s+17)**6*(2*s+4)**2<100*s**9
assert 55200*s**11*q**s<1
print("PASS k10 exact root, deficit, rank, divisibility and tail constants")

