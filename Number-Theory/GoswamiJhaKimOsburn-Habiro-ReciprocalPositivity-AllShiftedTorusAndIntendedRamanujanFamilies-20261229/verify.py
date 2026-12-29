from fractions import Fraction as F
from math import factorial
from itertools import product
def quotient(a,b):
 out=[]
 for j,x in enumerate(a):
  out.append(x-sum(b[i]*out[j-i] for i in range(1,j+1)))
 return out
def seriesX(m,l,n=14):
 h=2*m+1;L=l+1
 a=[F((-1)**j*(2*L)**(2*j),factorial(2*j+1)) for j in range(n+1)]
 b=[F((-1)**j*h**(2*j),factorial(2*j)) for j in range(n+1)]
 c=quotient(a,b)
 D=[factorial(2*j+1)*c[j]/(8*h)**j for j in range(n+1)]
 return L,F((h-2*L)**2,8*h),D
def seriesG(k,n=14):
 h=2*k+1
 a=[F((-1)**j,2**(2*j)*factorial(2*j)) for j in range(n+1)]
 b=[F((-1)**j*h**(2*j),2**(2*j)*factorial(2*j)) for j in range(n+1)]
 c=quotient(a,b)
 D=[factorial(2*j)*c[j]/h**j for j in range(n+1)]
 return 1,F(k*k,h),D
def reciprocal(s):
 C,lam,D=s;out=[F(C)];poly=[F(1)]
 delta=lam-lam.numerator//lam.denominator
 for j in range(1,len(D)):
  assert D[j]>=F(j*(j+1),2)*D[j-1]-j*delta*D[j-1]
  p=[F(0)]*(len(poly)+1)
  for i,v in enumerate(poly):
   p[i]+=v*(lam-j+1);p[i+1]+=v
  poly=p
  out.append(C*sum(a*b for a,b in zip(poly,D))/factorial(j))
 return out
X5=[
[1,5,25,180,1725,20538,291571,4801844],
[2,9,45,330,3195,38286,545949,9020385],
[3,12,60,446,4350,52374,749294,12410001],
[4,14,70,525,5145,62139,890925,14779290],
[5,15,75,565,5550,67134,963578,15997212]]
for l,expected in enumerate(X5):assert reciprocal(seriesX(5,l))[:len(expected)]==expected
# The published Table 7 row k=1 differs from literal (3.18) already at x².
# Confirm against the exact finite coefficient extraction of sum q^n(q;q²)_n for k=1.
from math import comb
def qpower(r,N):
 return [F(1) if j==0 else F((-1)**j*comb(r+j-1,j)) if r else F(0) for j in range(N+1)]
def conv(a,b,N):
 return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(N+1)]
N=14;direct=[F(0)]*(N+1);poch=[F(1)]+[F(0)]*N
for n in range(N+1):
 if n:
  f=[-v for v in qpower(2*n-1,N)];f[0]+=1;poch=conv(poch,f,N)
 z=conv(qpower(n,N),poch,N)
 direct=[a+b for a,b in zip(direct,z)]
assert direct==reciprocal(seriesG(1,N)) and direct[2]==1
print('Literal G_1 reciprocal begins', [int(x)for x in direct[:9]], '; paper Table 7 has coefficient [x²]=3 instead of 1')
count=0
for m in range(1,15):
 for l in range(m):
  o=reciprocal(seriesX(m,l))
  assert all(v>0 and v.denominator==1 for v in o);count+=len(o)
for k in range(1,15):
 o=reciprocal(seriesG(k))
 assert all(v>0 and v.denominator==1 for v in o);count+=len(o)
print('PASS exact rational reciprocal moments and source Table 5 plus literal G_1 direct extraction; positivity/integrality',count,'coefficients')
# Independent finite extraction of AKL §5.2 defining multisums:
# coefficients of Gaussian binomials at q² by Pascal recurrence.
from functools import lru_cache
@lru_cache(None)
def gaussian(n,r):
 if r==0 or n==r:return (1,)
 a=gaussian(n-1,r);b=(0,)*(2*(n-r))+gaussian(n-1,r-1)
 return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def directG(k,N):
 def polyq(poly):
  out=[F(0)]*(N+1)
  for r,c in enumerate(poly):
   out=[a+c*b for a,b in zip(out,qpower(r,N))]
  return out
 @lru_cache(None)
 def chain(j,n):
  if j==0:return [F(1)]+[F(0)]*N
  out=[F(0)]*(N+1)
  for r in range(n+1):
   z=conv(qpower(2*r*r+2*r,N),polyq(gaussian(n,r)),N)
   z=conv(z,chain(j-1,r),N)
   out=[a+b for a,b in zip(out,z)]
  return out
 out=[F(0)]*(N+1);poch=[F(1)]+[F(0)]*N
 for n in range(N+1):
  if n:
   f=[-v for v in qpower(2*n-1,N)];f[0]+=1;poch=conv(poch,f,N)
  z=conv(conv(qpower(n,N),poch,N),chain(k-1,n),N)
  out=[a+b for a,b in zip(out,z)]
 return out
for k in range(1,6):
 o=directG(k,8)
 assert o==reciprocal(seriesG(k,8))
 print('AKL G',k,'first nine',list(map(int,o)))
