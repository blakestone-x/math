#!/usr/bin/env python3
"""Rational enclosures of two explicit admissible seven-area competitors."""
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
 '.1087199713579615431371767568233035319586',
 '.1988198800399212409957757209385915333354',
 '.3286534067768005534794277905368060822351',
 '.3433190531242343889321237409701066348676')))
pre=[[-265026,459786,13228,-3241580],
     [77745,766129,-680597,-37024],
     [-274819,1010502,2047661,-392009],
     [959794,-655835,586578,1459]]
R=F(1,10**30)

def residual(rad):
 d,l,r,h=[Jet(I(x-rad,x+rad),[I(int(i==j)) for j in range(4)]) for i,x in enumerate(center)]
 g=Jet(pi/6)-d
 s=S(d);k=C(d)
 b=r*s/2
 a=b+l*(s+k*z3)/2
 c=l*(s*z3-k)/2
 p=b+h*C(g)
 length=4*l+2*r+4*h+1-2*a
 out=[c+h*S(g)-F(1,2),
      2*c*(a+b)+4*l*l*B(d)-2*r*r*B(2*d)-F(1,7),
      (b+p)*(F(1,2)-c)+2*h*h*B(g)+r*r*B(2*d)-F(1,7),
      g*l*r-d*h*(r+2*l)]
 return out,[t.v for t in (a,b,c,p,d,l,r,h,g,length)]

def straight():
 b=F(173,1000);c=F(159,1000)
 a=F(1,14)/c-b;p=F(1,7)/(F(1,2)-c)-b
 assert 0<b<a<F(1,2) and 0<c<F(1,2) and b<p<F(1,2)
 assert 2*c*(a+b)==(b+p)*(F(1,2)-c)==F(1,7)
 length=4*sqrt_bound(c*c+(a-b)**2)+4*b+4*sqrt_bound((p-b)**2+(F(1,2)-c)**2)+1-2*a
 assert length.within('3.292','3.293')
 print('PASS: rational straight competitor, 3.292 < length < 3.293.')

def circular():
 f0=residual(F(0))[0]
 f,v=residual(R)
 q=F(1,10000)
 for i,row in enumerate(pre):
  v0=sum(a*t.v for a,t in zip(row,f0))/10**6
  assert v0.mag()<F(1,10**35)
  norm=sum((int(i==j)-sum(a*t.g[j] for a,t in zip(row,f))/10**6).mag() for j in range(4))
  assert norm<q
 assert F(1,10**35)+q*R<R
 limits=[('0.272','0.273'),('0.164','0.165'),('0.166','0.167'),('0.234','0.235'),
         ('0.108','0.109'),('0.198','0.199'),('0.328','0.329'),('0.343','0.344'),
         ('0.414','0.416'),('3.280726464272935999978909','3.280726464272935999978910')]
 assert all(t.within(a,b) for t,(a,b) in zip(v,limits))
 assert v[2].lo-v[6].hi*v[4].hi>F('.12')
 print('PASS: contraction < 1/10000 on radius 1e-30; positive lengths and embedding margins.')
 print('Circular competitor:',limits[-1][0],'< length <',limits[-1][1])

if __name__=='__main__':
 if not __debug__:raise RuntimeError('Do not disable assertions')
 straight();circular()
