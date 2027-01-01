from fractions import Fraction as F
from math import comb, factorial, isqrt
from functools import reduce
def poch(a,k):
 return reduce(lambda x,j:x*(a+j),range(k),F(1))
def C(m,L):
 p=[F(0)]*(m+1)
 for j in range(m//2+1):
  i=m-2*j;p[i]=(-1)**j*poch(L,m-j)*2**i/(factorial(j)*factorial(i))
 return [x/sum(p) for x in p]
def mul(a,b):
 p=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):p[i+j]+=x*y
 return p
def build(N,co):
 H=[F(0)]*(2*len(co)-1);M=H[:]
 for j,a in enumerate(co):
  ratio=(-1)**j*poch(F(3,4),j)/poch(F(N,2)-F(3,4),j)
  for i,x in enumerate(C(2*j,F(N-2,2))):
   H[i]+=a*x;M[i]+=a*x*ratio
 return H,M
def positivity(p,dep,limit):
 n=len(p)-1;m=2**dep
 # Convert by direct shift and scale before Bernstein conversion, not split.
 low=None
 for k in range(m):
  # All powers of x=(k+y)/m.
  a=[sum((p[j]*comb(j,i)*F(k**(j-i),m**j) for j in range(i,n+1)),F(0)) for i in range(n+1)]
  bmin=min(sum((a[j]*F(comb(i,j),comb(n,j)) for j in range(i+1)),F(0)) for i in range(n+1))
  assert bmin>limit
  if low is None or bmin<low:low=bmin
 return low
def ev(p,x):
 y=F(0)
 for a in p[::-1]:y=y*x+a
 return y
S=10**14
def rt4(x):
 if not x:return F(0)
 return F(isqrt(isqrt(x.numerator*S**4//x.denominator))+1,S)
def ceil(x):
 return -((-x.numerator*S)//x.denominator)
B=2*sum((rt4(1-F(j,2**16)**2) for j in range(2**16)),F(0))/2**16
def at(z,n):return sum(((-1)**i*z**(2*i+1)/F(2*i+1) for i in range(n)),F(0))
sqrtlo=F(1414213,1000000);assert sqrtlo**2<2
c=(16*at(F(1,5),10)-4*at(F(1,239),3))*sqrtlo/4
def binfrac(a,n):return reduce(lambda x,j:x*(a-j)/F(j+1),range(n),F(1))
for N,co,R,K,dep in [
 (7,[F(i,10**6) for i in [1000000,-204560,-2220404,17817720,-2404571,16532089,59939843,-24197069,96877988]],F(21,20),8,9),
 (9,[F(i,1000) for i in [1000,6757,6134,42818,123241]],F(11,10),4,8)
]:
 H,M=build(N,co)
 lo=F(1,1000 if N==7 else 100)
 lH=positivity(H,dep,lo);lM=positivity(M,dep,lo)
 m=(N-3)//2;weight=[F(0)]*(2*m+1)
 for i in range(m+1):weight[2*i]=(-1)**i*comb(m,i)
 P=mul(H,weight);d=1-R**2
 I=sum((a*(d/F(i+1)+F(3,2)*R**2/F(i+3)) for i,a in enumerate(P)),F(0))
 assert I==({7:F(615053,9375000),9:F(10261,93750)}[N])
 Pint=[F(0)]+[x/F(i+1) for i,x in enumerate(P)]
 n=2**12;bv=[-binfrac(F(1,2),2*k)*poch(F(1,2),k)/poch(F(7,4),k) for k in range(1,K+1)]
 total=0;prev=F(0)
 for i in range(n):
  ell=F(i,n);u=F(i+1,n);now=ev(Pint,u);mass=now-prev;prev=now
  assert mass>=0
  t2=R*u;t1=R*ell;a=t2*t2+d
  if a<=0:continue
  y=F(0) if t1*t1+d<=0 else 1+d/(t1*t1)
  q=1-sum((b*y**j for j,b in enumerate(bv,1)),F(0))
  v=mass*rt4(a**3*t2*t2)*q;assert v>=0;total+=ceil(v)
 J=F(total,S); gap=B*J-c*I
 assert gap<-F(1,100000 if N==7 else 10000)
 print(N,'H/M lower',float(lH),float(lM),'I',I,'B upper',float(B),'c lower',float(c),'gap',float(gap),flush=True)
print('PASS direct harmonic sum, local power-to-Bernstein, exact antiderivative masses')
