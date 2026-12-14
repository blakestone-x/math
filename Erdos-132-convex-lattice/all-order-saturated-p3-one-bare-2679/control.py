from fractions import Fraction as F
from math import factorial, isqrt
from itertools import combinations
from functools import lru_cache

def I(x): return x if isinstance(x,tuple) else (F(x),F(x))
def add(x,y):
 a,b=I(x);c,d=I(y);return a+c,b+d
def neg(x):
 a,b=I(x);return -b,-a
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 a,b=I(x);c,d=I(y);p=(a*c,a*d,b*c,b*d);return min(p),max(p)
def rec(x):
 a,b=I(x);assert a>0;return 1/b,1/a
def root(x):
 a,b=I(x);assert a>=0
 D=10**12
 def lo(z):return isqrt((z.numerator*D*D)//z.denominator)
 return F(lo(a),D),F(lo(b)+1,D)
def sq(x):return mul(x,x)
def atan(x,N=26):
 s=sum((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(N))
 z=s+(-1)**N*x**(2*N+1)/F(2*N+1)
 return min(s,z),max(s,z)
P=sub(mul(16,atan(F(1,5))),mul(4,atan(F(1,239))))
assert P[0]>F(31,10)
T=mul(F(1,22),P)
def cosbounds(x,N=18):
 s=sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(N))
 z=s+(-1)**N*x**(2*N)/factorial(2*N)
 return min(s,z),max(s,z)
@lru_cache(None)
def C(k):
 a,b=mul(k,T);assert 0<=a<=b<F(31,10)
 return cosbounds(b)[0],cosbounds(a)[1]
R=rec(mul(2,C(3)))
D=mul(mul(2,R),C(1))
C2=C(2)
r=sub(root(sub(1,mul(sq(R),sub(1,sq(C2))))),mul(R,C2))
assert F(54,100)<R[0]<=R[1]<F(56,100) and F(46,100)<r[0]<=r[1]<F(1,2)
N=11; gaps=(2,6,10)
pts=[('O',i,R) for i in range(N) if i not in gaps]+[('I',i,r) for i in gaps]
Ds=Us=0;lows=[]
for (name,i,u),(name2,j,v) in combinations(pts,2):
 h=(5*(i-j))%N; h=min(h,N-h)
 q=sub(add(sq(u),sq(v)),mul(mul(2,mul(u,v)),C(4*h)))
 ix=min((i-j)%N,(j-i)%N)
 if name==name2=='O' and ix==1:
  Ds+=1; assert q[0]<=sq(D)[1] and sq(D)[0]<=q[1]
 elif (name==name2=='O' and ix==3) or (name!=name2 and ix==1):
  Us+=1;assert q[0]<=1<=q[1]
 else:
  assert q[0]>0 and q[1]<1;lows.append(q)
assert Ds==5 and Us==12 and len(lows)==38
dlo,dhi=F(9196,10000),F(9197,10000)
mlo,mhi=F(2971,10000),F(2973,10000)
assert max(x[0] for x in lows)>dlo*dlo and max(x[1] for x in lows)<dhi*dhi
assert min(x[0] for x in lows)>mlo*mlo and min(x[1] for x in lows)<mhi*mhi
assert 1-dlo*dlo<D[0]**2-1 and (1-dlo*dlo)/mlo+mhi<1
print('11-site k=3 control, exact 5 diameters and 12 units; 38 other pairs strictly below unit.')
print('0.9196<d<0.9197, 0.2971<m<0.2973, delta<p and strict original ratio <1.')
