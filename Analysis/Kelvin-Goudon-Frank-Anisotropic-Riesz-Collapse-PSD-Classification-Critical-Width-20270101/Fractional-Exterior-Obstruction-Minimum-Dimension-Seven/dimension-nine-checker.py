"""Exact rational/dyadic certificate for Goudon §7.5: N=9, s=3/4."""
from fractions import Fraction as F
from math import comb, isqrt
from itertools import repeat
# h(x), M_h/gamma0(x), even polynomials in coordinate x (ascending powers)
H=[F(434681,640000),0,-F(1165437,40000),0,F(118893373,320000),0,-F(17537727,16000),0,F(119420529,128000)]
M=[F(15458906129,12585600000),0,-F(2068079597,524400000),0,F(31503669659,2097600000),0,-F(4651121783,157320000),0,F(161322469,8832000)]
r=F(11,10); d=1-r*r; s=F(3,4)
def mul(p,q):
 a=[F(0)]*(len(p)+len(q)-1)
 for i,u in enumerate(p):
  for j,v in enumerate(q): a[i+j]+=u*v
 return a
def bern(p):
 n=len(p)-1
 return [sum((F(comb(i,j),comb(n,j))*p[j] for j in range(i+1)),F(0)) for i in range(n+1)]
def split(b):
 left=[b[0]]; right=[b[-1]]
 while len(b)>1:
  b=[(u+v)/2 for u,v in zip(b,b[1:])]
  left.append(b[0]);right.append(b[-1])
 return left,right[::-1]
def leaves(b,depth):
 if depth==0:yield b
 else:
  l,r=split(b)
  yield from leaves(l,depth-1);yield from leaves(r,depth-1)
for label,p in [('h',H),('M/gamma0',M)]:
 low=min(min(b) for b in leaves(bern(p),8))
 assert low>F(1,100), (label,low)
 print(label,'certified >1/100, lower≈',float(low))
# independently verify exact normalized harmonic coefficient relationship
def add(p,q):return [(p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q)))]
def sc(p,a):return [a*v for v in p]
g=[F(1)];gg=[0,F(7)];C=[g,gg]
for n in range(1,8):
 g,gg=gg,sc(add(sc([0]+gg,2*(n+F(7,2))),sc(g,-(n+6))),F(1,n+1));C.append(gg)
co=[F(1),F(6757,1000),F(6134,1000),F(42818,1000),F(123241,1000)]
p=[0];q=[0];factor=F(1)
for j in range(5):
 z=sc(C[2*j],co[j]/sum(C[2*j]))
 p=add(p,z);q=add(q,sc(z,factor))
 factor*=-(F(3,4)+j)/(F(15,4)+j)
assert p==H and q==M
# P(x)=h(x)*(1-x^2)^3 >=0, exact interior-polynomial contribution.
P=mul(H,[1,0,-3,0,3,0,-1])
q=mul(P,[d,0,2*s*r*r]);I=sum((v/F(i+1) for i,v in enumerate(q)),F(0))
assert I==F(10261,93750)>0
# Exact dyadic upper fourth root via integer square root twice.
SCALE=10**12
def root4_hi(x):
 assert x>=0
 if not x:return F(0)
 N=(x.numerator*SCALE**4)//x.denominator
 k=isqrt(isqrt(N)); return F(k+1,SCALE)
def ceil_scale(x): return -((-x.numerator*SCALE)//x.denominator)
# B = integral[-1,1](1-v^2)^(1/4)dv, decreasing on [0,1].
n=2**14
Bhi=2*sum((root4_hi(1-F(j,n)**2) for j in range(n)),F(0))/n
# c_s = pi*sqrt(2)/4; Archimedes pi>223/71 and sqrt(2)>7071/5000.
clo=F(223,71)*F(7071,5000)/4
assert F(7071,5000)**2<2
# For t>sqrt(-d), G(t,d)=a^(3/4)*sqrt(t)*B * E sqrt(1-v*sqrt(a)/t),
# a=t*t+d; v density proportional (1-v^2)^(1/4).
# E sqrt(1-z*v) <= 1 - sum_{k=1}^4 bk*z^(2k), with bk>0.
def binom_frac(a,k):
 q=F(1)
 for j in range(k):q*= (a-j)/F(j+1)
 return q
mom=F(1);bs=[]
for k in range(1,5):
 mom*=(F(1,2)+k-1)/(F(7,4)+k-1)
 bs.append(-binom_frac(F(1,2),2*k)*mom)
assert all(v>0 for v in bs)
print('I=',I,'B upper≈',float(Bhi),'c lower≈',float(clo),'b=',bs)
for depth in (10,11,12,13,14):
 n=2**depth;total=0
 for i,b in enumerate(leaves(bern(P),depth)):
  t1=r*F(i,n);t2=r*F(i+1,n);a2=t2*t2+d
  if a2<=0:continue
  y=0 if t1*t1+d<=0 else 1+d/(t1*t1)
  Q=1-sum((v*y**k for k,v in enumerate(bs,1)),F(0))
  # a^3/4 sqrt(t) = fourth root(a^3 t^2), increasing in t
  U=max(b)*root4_hi(a2**3*t2*t2)*Q
  assert U>=0
  total+=ceil_scale(U)
 Jhi=F(total,SCALE*n)
 gap=Bhi*Jhi-clo*I
 print('depth',depth,'J upper≈',float(Jhi),'gap upper≈',float(gap),flush=True)
 if gap< -F(1,10000):
  print('EXACT negative certificate:', gap,'< -1/10000')
  break
else: raise AssertionError('no negative bound')
