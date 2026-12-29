"""Exact fixed-point interval rectangle integration, standard library Python 3."""
from math import factorial
S=10**30
class R:
 def __init__(self,l,h=None,raw=False):
  if raw:self.l,self.h=l,h
  else:self.l,self.h=l*S,(l if h is None else h)*S
  assert self.l<=self.h
 @staticmethod
 def frac(n,d):return R(n*S//d,-((-n*S)//d),True)
 def __add__(a,b):
  if not isinstance(b,R):b=R(b)
  return R(a.l+b.l,a.h+b.h,True)
 __radd__=__add__
 def __neg__(a):return R(-a.h,-a.l,True)
 def __sub__(a,b):return a+-b if isinstance(b,R) else a+R(-b)
 def __rsub__(a,b):return R(b)+-a
 def __mul__(a,b):
  if not isinstance(b,R):b=R(b)
  vals=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
  return R(min(vals)//S,-((-max(vals))//S),True)
 __rmul__=__mul__
 def inv(a):
  assert a.l*a.h>0
  return R(S*S//a.h,-((-S*S)//a.l),True)
 def __truediv__(a,b):
  if not isinstance(b,R):b=R(b)
  return a*b.inv()
 def sq(a):
  l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
  h=max(a.l*a.l,a.h*a.h)
  return R(l//S,-((-h)//S),True)
 def fmt(a):return (a.l/S,a.h/S)
class C:
 def __init__(self,r=0,i=0):
  self.r=r if isinstance(r,R) else R(r);self.i=i if isinstance(i,R) else R(i)
 def __add__(a,b):
  if not isinstance(b,C):b=C(b)
  return C(a.r+b.r,a.i+b.i)
 __radd__=__add__
 def __neg__(a):return C(-a.r,-a.i)
 def __sub__(a,b):
  if not isinstance(b,C):b=C(b)
  return a+-b
 def __mul__(a,b):
  if not isinstance(b,C):b=C(b)
  return C(a.r*b.r-a.i*b.i,a.r*b.i+a.i*b.r)
 __rmul__=__mul__
 def __truediv__(a,b):
  if isinstance(b,int):return C(a.r/b,a.i/b)
  if not isinstance(b,C):b=C(b)
  d=b.r.sq()+b.i.sq()
  assert d.l>0
  z=a*C(b.r,-b.i)
  return C(z.r/d,z.i/d)
 def fmt(a):return (a.r.fmt(),a.i.fmt())
def exp(z):
 # Divide by 128 so |Re(z)|+|Im(z)| <=1, evaluate 30-term exponential
 # Taylor with remainder <3/31! <1/S, enlarge each coordinate by 1/S.
 z=z/128
 assert max(abs(z.r.l),abs(z.r.h))+max(abs(z.i.l),abs(z.i.h))<=S
 term=out=C(1)
 for k in range(1,31):
  term=(term*z)/k;out=out+term
 assert 3*S<factorial(31)
 e=R(-1,1,True);out=out+C(e,e)
 for _ in range(7):out=out*out
 return out
def integrate(N):
 a=C(1,-1);c=C(R.frac(3,2),R.frac(7,2))
 out=C()
 for j in range(N):
  x=R(4*j*S//N,-((-4*(j+1)*S)//N),True)
  # x e^(-a x^2) e^(-cx) (1-e^(-4cx))/(1+e^(-6cx))
  z=c*C(x)
  f=C(x)*exp(-a*C(x.sq()))*exp(-z)*(C(1)-exp(-z*4))/(C(1)+exp(-z*6))
  out=out+f
 out=out*C(R.frac(4,N))
 # Tail |integral_4^infty| <= e^-16 < 1/10^6:
 # |g|<=2e^-1.5x for x>=4. e^16 > sum_{k=0}^{24}16^k/k! > 10^6.
 from fractions import Fraction
 assert sum(Fraction(16**k,factorial(k)) for k in range(25))>10**6
 tail=R(-S//10**6,S//10**6,True)
 out=out+C(tail,tail)
 print('N',N,'I interval',out.fmt(),'exact bounds scaled by',S,out.r.l,out.r.h,out.i.l,out.i.h, flush=True)
 return out
if __name__=='__main__':
 import sys
 N=int(sys.argv[1]) if len(sys.argv)>1 else 4096
 out=integrate(N)
 assert out.r.h<0 and out.i.h<0
 print('PASS: I lies strictly in third quadrant')
