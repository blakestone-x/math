"""Dyadic outward bounds for the marked hinge. S is the common denominator."""
from math import isqrt
from collections import Counter
C=Counter()
S=1<<40
class I:
 def __init__(self,a,b):self.a=a;self.b=b
 def __add__(self,y):return I(self.a+y.a,self.b+y.b)
 def __sub__(self,y):return I(self.a-y.b,self.b-y.a)
 def __mul__(self,y):
  t=(self.a*y.a,self.b*y.b,self.b*y.a,self.a*y.b)
  return I(min(t)//S,-(-max(t)//S))
 def __truediv__(self,y):
  assert self.a>=0 and y.a>0
  return I(self.a*S//y.b,-(-self.b*S//y.a))
 def half(self):return I(self.a//2,-(-self.b//2))
 def square(self):return I((min(self.a*self.a,self.b*self.b) if self.a*self.b>0 else 0)//S,-(-max(self.a*self.a,self.b*self.b)//S))
 def sqrt(self):return I(isqrt(max(0,self.a*S)),isqrt(self.b*S)+1)
 def cut(self):
  m=(self.a+self.b)//2
  return (I(self.a,m),I(m,self.b))
def c(a):return I(a*S,a*S)
def l(x):return (c(1)-x.square().half().half()).sqrt()
def rec(a,b,d=0):
 p=a*b
 if p.a*1000>335*S or p.b*64<S:return 'bound'
 m=p/(c(2)+p+(c(4)+c(4)*p-p.square()).sqrt()).sqrt()
 if m.b<S//128 or m.a*1000>176*S:return 'bound'
 L=l(a-b)
 A=(a+b).half();B=(a-b).half()
 t=l(m)+m
 u=(t*A+m.half()*L)/(c(1)+p)
 v=(t*L-m.half()*A)/(c(1)+p)
 X=m*u;Z=m*v
 Q=A+Z;R=L-X;H=L-l(b)
 r=[m.square(),a.square(),b.square(),(a-Q).square()+R.square(),(B-Q).square()+(L-R).square(),(X-a).square()+Z.square(),(X-B).square()+(Z-L).square(),(X-a.half()).square()+(Z-H).square(),a.square().half().half()+H.square(),(Q-a.half()).square()+(R-H).square()]
 if any(x.b<max(S//16384,r[0].a) or x.a>=S for x in r):return 'bound'
 n=0;v=-1
 for x in sorted(r,key=lambda x:x.b):
  if x.a>v:n+=1;v=x.b
 if n>=8:return 'rank'
 assert d<36
 if a.b-a.a>=b.b-b.a:
  for z in a.cut():C[rec(z,b,d+1)]+=1
 else:
  for z in b.cut():C[rec(a,z,d+1)]+=1
 return 'branch'
q=I(S//64,S)
C[rec(q,q)]+=1
assert C['branch']+1==C['rank']+C['bound']==10921
print('opposite',sorted(C.items()))
