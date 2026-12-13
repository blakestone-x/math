#!/usr/bin/env python3
"""Rational enclosures of two equal-area eight-face tree constructions."""
from math import factorial,isqrt
from fractions import Fraction as F

class I:
 def __init__(self,a,b=None):
  self.lo=F(a); self.hi=F(a if b is None else b)
  assert self.lo<=self.hi
 def __neg__(self):
  return I(-self.hi,-self.lo)
 def __add__(self,x):
  if not isinstance(x,I):x=I(x)
  return I(self.lo+x.lo,self.hi+x.hi)
 __radd__=__add__
 def __sub__(self,x):return self+(-x)
 def __rsub__(self,x):return -self+x
 def __mul__(self,x):
  if not isinstance(x,I):x=I(x)
  a,b=self.lo,self.hi;c,d=x.lo,x.hi
  z=(a*c,a*d,b*c,b*d)
  return I(min(z),max(z))
 __rmul__=__mul__
 def __truediv__(self,n):return self*F(1,n)
 def mag(self):return max(abs(self.lo),abs(self.hi))
 def within(self,a,b):return F(a)<self.lo<=self.hi<F(b)

class Jet:
 def __init__(self,v,grad=None):
  self.v=v if isinstance(v,I) else I(v)
  self.g=grad if grad is not None else [I(0)]*4
 def __neg__(self):return Jet(-self.v,[-x for x in self.g])
 def __add__(self,x):
  if not isinstance(x,Jet):x=Jet(x)
  return Jet(self.v+x.v,[u+v for u,v in zip(self.g,x.g)])
 __radd__=__add__
 def __sub__(self,x):return self+(-x)
 def __rsub__(self,x):return -self+x
 def __mul__(self,x):
  if not isinstance(x,Jet):x=Jet(x)
  return Jet(self.v*x.v,[u*x.v+v*self.v for u,v in zip(self.g,x.g)])
 __rmul__=__mul__
 def __truediv__(self,n):return self*F(1,n)

def sqrt_bound(x):
 x=F(x)
 d=10**50
 n=isqrt(x.numerator*d*d//x.denominator)
 return I(F(n,d),F(n+1,d))

def atan_inv(n):
 # Alternating through k=35; first omitted term positive.
 a=sum(F((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(36))
 return I(a,a+F(1,73*n**73))

pi=16*atan_inv(5)-4*atan_inv(239)
z3=sqrt_bound(3)

def trig(t,typ):
 assert t.v.mag()<=1 and all(v.mag()<=2 for v in t.g)
 offset={'S':1,'C':2,'B':3}[typ]
 mult=2 if typ=='B' else 1
 x=t*t
 s=Jet(0)
 for k in reversed(range(18)):
  s=s*x+F((-1)**k,mult*factorial(2*k+offset))
 if typ!='S':s=s*t
 e=F(3,factorial(36))
 return s+Jet(I(-e,e),[I(-e,e)]*4)

def S(t):return trig(t,'S')
def C(t):return trig(t,'C')
def B(t):return trig(t,'B')

center=list(map(F,(
 '.1453534282380257263178248652183719335684',
 '.2108087418346057487001498142245371476553',
 '.3336218992018355709323835681770124175003',
 '.3271878023558503447668540085200067092108')))
pre=[[-334328,100855,827114,-4306459],
     [3446,404438,1471779,-487786],
     [1014556,-340415,-1229469,325759],
     [-127672,-1024232,-45137,-249712]]
R=F(1,10**30)

def residual(rad):
 d,l,u,v=[Jet(I(x-rad,x+rad),[I(int(i==j)) for j in range(4)]) for i,x in enumerate(center)]
 g=Jet(pi/6)-d
 s=S(d);k=C(d)
 c=l*(s*z3-k)/2
 b=F(1,2)-v*s
 a=b-l*(s+k*z3)/2
 p=b-u*C(g)
 q=c-v*k
 length=2*a+4*(l+u+v)
 out=[c+u*S(g)-F(1,2),
      (p+b)*(F(1,2)-c)+(a+b)*c-2*u*u*B(g)-2*l*l*B(d)-F(1,8),
      (q+c)*(F(1,2)-b)+(b-a)*c+2*(l*l-v*v)*B(d)-F(1,8),
      g*l*v-d*u*(l+v)]
 return out,[t.v for t in (a,b,c,p,q,d,l,u,v,g,length)]

def straight():
 a,b,c=F(51,1000),F(165,1000),F(171,1000)
 t=F(1,2);m=F(1,8)
 p=(m-(a+b)*c)/(t-c)-b
 q=(m-(b-a)*c)/(t-b)-c
 assert 0<a<p<b<t and 0<q<c<t
 assert (p+b)*(t-c)+(a+b)*c==(q+c)*(t-b)+(b-a)*c==m
 L=2*a+4*(sqrt_bound((b-a)**2+c*c)+sqrt_bound((p-b)**2+(t-c)**2)
          +sqrt_bound((q-c)**2+(t-b)**2))
 assert L.within('3.60783','3.60784')
 print('Straight tree: 3.60783 < length < 3.60784.')

def circular():
 f0=residual(F(0))[0]
 f,v=residual(R)
 for i,row in enumerate(pre):
  v0=sum(a*t.v for a,t in zip(row,f0))/10**6
  assert v0.mag()<F(1,10**35)
  norm=sum((int(i==j)-sum(a*t.g[j] for a,t in zip(row,f))/10**6).mag() for j in range(4))
  assert norm<F(1,10000)
 assert F(1,10**35)+R/10000<R
 limits=[('.055','.056'),('.173','.174'),('.174','.175'),('.111','.112'),('.150','.151'),
         ('.145','.146'),('.210','.211'),('.333','.334'),('.327','.328'),('.378','.379'),
         ('3.597842892054345519790824','3.597842892054345519790825')]
 assert all(t.within(a,b) for t,(a,b) in zip(v,limits))
 assert ((v[-1]+4)*sqrt_bound(8)).within('21.48994','21.48995')
 print('PASS: contraction < 1/10000 on radius 1e-30; positive lengths and embedding margins.')
 print('Circular tree:',limits[-1][0],'< length <',limits[-1][1])
 print('Unit-cell convention: 21.48994 < total < 21.48995.')

if __name__=='__main__':
 if not __debug__:raise RuntimeError('Do not disable assertions')
 straight();circular()
