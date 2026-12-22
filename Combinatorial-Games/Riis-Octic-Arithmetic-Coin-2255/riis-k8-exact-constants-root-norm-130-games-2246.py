"""Exact k=8 preliminary root, rank, deficit and norm constants."""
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

centers=[(F("1.232054631"),F(0)),(F("-.911592353"),F(0)),
 (F("-.615782306"),F(".687195751")),(F("-.615782306"),F("-.687195751")),
 (F(".103308984"),F(".956483604")),(F(".103308984"),F("-.956483604")),
 (F(".852242184"),F(".635262203")),(F(".852242184"),F("-.635262203"))]
rad=F(1,10**6)
for i,c0 in enumerate(centers):
 coeff=[]
 for j in range(9):
  a=sc(pow(c0,8-j),comb(8,j))
  if j<=7:a=add(a,sc(pow(c0,7-j),-comb(7,j)))
  if j==0:a=add(a,(F(-1),F(0)))
  coeff.append(a)
 assert max(abs(coeff[1][0]),abs(coeff[1][1]))*rad>ma(coeff[0])+sum(ma(coeff[j])*rad**j for j in range(2,9))
 for d0 in centers[:i]:assert mq(sub(c0,d0))>(2*rad)**2
bl=F(1232,1000);bh=F(123206,100000);rr=F(912,1000);eta=F(963,1000);gamma=F(1064,1000);gl=F(1062,1000)
assert centers[0][0]-rad>bl and centers[0][0]+rad<bh
assert mq(centers[1])<(rr-rad)**2
for i in range(2,6):assert mq(centers[i])<(eta-rad)**2
for i in (6,7):assert mq(centers[i])<(gamma-rad)**2 and mq(centers[i])>(gl+rad)**2
assert gamma**3<bl
X=sp.Symbol('X');P=sp.Poly(X**8-X**7-1,X,domain=sp.QQ)
assert sp.Poly(X**8-X**7-1,X,modulus=7).is_irreducible
q=F(812,1000);E=F(532,100);c=F(6,5);cg=F(5,4);Dr=E-1
assert 1/bl<q and bh**8<E
assert cg*q**9<F(1,4) and 1+cg*q**9<c<bl
assert cg/bl**2<c/bl and 1+bl**(-11)<c
assert max(cg*q**d*(d-7) for d in range(9,80))<2
assert q*F(74,73)<1
# pure longest border, total exposed weight v+t plus 9-a: exact deficit bound
for a in (1,8):
 for j in range(1,80//a+1):
  v=a*j
  D=Dr-F(j,1)/(bh**j-1) if a==1 else bh-1
  for t in range(max(0,80-v)):
   r=q**(v+t)*(1-(1/bh)**v);e=v+9-a+t-7
   assert r/(1+r)*(e+D)<2
assert q**80*(80+1+Dr)<2
assert q*(82+Dr)/(81+Dr)<1
assert cg*bh**4<3 and cg/bl<F(3,2)
assert max(rr,rr**8/(1-rr**8))+rr**9/(1-rr**9)<2
assert 2*eta/(1-eta)<53
assert 2*gamma/(gamma-1)<34
s=55;lam=bl**s;t=F(s,1)/lam
assert (1-c/bl)*lam-E>E+4*cg*E*s
assert (1-1/bl)*lam-E>E+4*E**2*s
x0=(1-2*E/lam-2*E**2*t)/(2*c);G=(1-E/lam)*x0-2*E*t
assert G>F(39,100)
assert (2+4*c*2/s)*c/F(39,100)<7
assert (2+4*E*Dr/s)*c*E**2/F(39,100)<325
assert (1/(1-E/lam))*(1+325*t)/(1-F(s,1)/(lam-E))<F(13,10)
assert 9*c/(1-E/lam)+1/(1-E/lam)<20
assert 327*c/(1-E/lam)+1/(1-E/lam)<450
assert 9*t<F(1,100)
assert 1-c/bl>F(1,40)
for s in (130,131):
 assert (1-c/bl)*bl**((s+8)//2)>s
 assert 450*s*s/bl**s<bl-1
 assert F(7,8)*s-8-Dr-E+bl+F(1,8)>1
assert bl**17-1>17
for d in range(17,200):
 B=sp.Poly(X**d-1,X,domain=sp.QQ).rem(P)
 inv=sp.invert(B,P)
 den=lcm(*(int(c0.q) for c0 in inv.all_coeffs()))
 Dmax=7*((d-1)//8-1)
 assert den>Dmax,(d,den,Dmax)
d=200
assert (bl**d-1)*(1-rr**d)*(1-eta**d)**4*(gl**d-1)**2>d**8
assert bl>F(d+1,d)**8
s=1400
assert 34**3*40*(s+6)<s**3
assert (s+4)*(s+53)**4*(2*s)**2<5*s**7
for j in range(s,s+30):assert bl**(j//30)>j
assert 6*s**7*(3*s*q**(s//2)+20*s*s*q**s)<1
assert 78125*23*s**35*q**s<1
assert F(s+1,s)**35<bl
assert 17**3*s<s**3
assert 45200*s**9*q**s<1
print("PASS k8 exact root, deficit, rank, divisibility and tail constants")

