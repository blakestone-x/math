"""Rational certificate, N=7, s=3/4 (Riesz p=11/2), r=21/20."""
from fractions import Fraction as F
from math import comb, isqrt, lcm
N=7;s=F(3,4);r=F(21,20);d=1-r*r
co=[F(i,10**6) for i in [1000000,-204560,-2220404,17817720,-2404571,16532089,59939843,-24197069,96877988]]
def add(p,q):return [(p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q)))]
def sc(p,a):return [a*v for v in p]
def mul(p,q):
 a=[F(0)]*(len(p)+len(q)-1)
 for i,u in enumerate(p):
  for j,v in enumerate(q):a[i+j]+=u*v
 return a
def bern(p):
 n=len(p)-1
 return [sum((F(comb(i,j),comb(n,j))*p[j] for j in range(i+1)),F(0)) for i in range(n+1)]
def int_bern(p):
 a=bern(p);D=lcm(*(x.denominator for x in a));return [int(x*D) for x in a],D
def split(b):
 # Store all split coefficients after multiplying by 2^degree.
 n=len(b)-1;l=[b[0]<<n];r=[b[-1]<<n]
 for k in range(1,n+1):
  b=[u+v for u,v in zip(b,b[1:])]
  l.append(b[0]<<(n-k));r.append(b[-1]<<(n-k))
 return l,r[::-1]
def leaves(b,depth):
 if depth==0:yield b
 else:
  l,r=split(b)
  yield from leaves(l,depth-1);yield from leaves(r,depth-1)
# Exact Gegenbauer poly recurrence: C0=1,C1=2lambda*x
lam=F(N-2,2);g=[F(1)];gg=[0,2*lam];C=[g,gg]
for n in range(1,2*len(co)-2):
 g,gg=gg,sc(add(sc([0]+gg,2*(n+lam)),sc(g,-(n+2*lam-1))),F(1,n+1));C.append(gg)
H=[0];M=[0];factor=F(1)
for j in range(len(co)):
 z=sc(C[2*j],co[j]/sum(C[2*j]))
 H=add(H,z);M=add(M,sc(z,factor))
 factor*=-(s+j)/(F(N,2)-s+j)
for label,p in [('h',H),('M/gamma0',M)]:
 b,D=int_bern(p);dep=9
 low=F(min(min(bb) for bb in leaves(b,dep)),D<<(dep*(len(b)-1)))
 assert low>F(1,1000),(label,low)
 print(label,'certified >1/1000, lower≈',float(low),flush=True)
P=mul(H,[1,0,-2,0,1]);q=mul(P,[d,0,2*s*r*r]);I=sum((v/F(i+1) for i,v in enumerate(q)),F(0))
assert I==F(615053,9375000)>0
# root4_hi: rational outward bound using integer square roots.
SCALE=10**14
def root4_hi(x):
 assert x>=0
 if not x:return F(0)
 N=(x.numerator*SCALE**4)//x.denominator
 return F(isqrt(isqrt(N))+1,SCALE)
def ceil_scale(x):return -((-x.numerator*SCALE)//x.denominator)
# Machin formula; alternating sums with even number of terms give lower bounds.
def atan(z,n):return sum(((-1)**k*z**(2*k+1)/F(2*k+1) for k in range(n)),F(0))
pilo=16*atan(F(1,5),12)-4*atan(F(1,239),5)
sqrt2lo=F(141421356237309,10**14);assert sqrt2lo**2<2
clo=pilo*sqrt2lo/4
n=2**15
Bhi=2*sum((root4_hi(1-F(j,n)**2) for j in range(n)),F(0))/n
def binom_frac(a,k):
 q=F(1)
 for j in range(k):q*= (a-j)/F(j+1)
 return q
mom=F(1);bs=[]
for k in range(1,9):
 mom*=(F(1,2)+k-1)/(F(7,4)+k-1)
 bs.append(-binom_frac(F(1,2),2*k)*mom)
assert all(v>0 for v in bs)
print('I=',I,'B upper≈',float(Bhi),'c lower≈',float(clo),flush=True)
b,D=int_bern(P);degree=len(b)-1
for depth in (10,11,12,13,14,15):
 n=2**depth;total=0;DD=(D<<(depth*degree))*(degree+1)*n
 for i,bb in enumerate(leaves(b,depth)):
  t1=r*F(i,n);t2=r*F(i+1,n);a2=t2*t2+d
  if a2<=0:continue
  y=0 if t1*t1+d<=0 else 1+d/(t1*t1)
  Q=1-sum((v*y**k for k,v in enumerate(bs,1)),F(0))
  # integrate P exactly on each leaf using the mean of Bernstein coefficients.
  Ip=F(sum(bb),DD);assert Ip>=0
  U=Ip*root4_hi(a2**3*t2*t2)*Q;assert U>=0
  total+=ceil_scale(U)
 Jhi=F(total,SCALE);gap=Bhi*Jhi-clo*I
 print('depth',depth,'J upper≈',float(Jhi),'gap upper≈',float(gap),flush=True)
 if gap< -F(1,100000):
  print('EXACT negative certificate:',gap,'< -1/100000');break
else:raise AssertionError('no negative bound')
