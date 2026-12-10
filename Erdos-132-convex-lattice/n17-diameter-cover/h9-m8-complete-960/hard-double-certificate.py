"""Outward rational interval proof for the explicit alternating-turn hard hull.
This checks both d-circle intersections for every consecutive pair of hull sites.
It is conditional only on the algebraic normalized coordinate formula.
"""
from fractions import Fraction
from itertools import combinations
from math import isqrt

S=10**18
def down(n,d):return n//d
def up(n,d):return -((-n)//d)

class I:
 def __init__(self,l,h=None,raw=False):
  if raw:
   self.l,self.h=l,h
   assert l<=h
  else:
   l=Fraction(l);h=l if h is None else Fraction(h)
   self.l=down(l.numerator*S,l.denominator)
   self.h=up(h.numerator*S,h.denominator)
 def __add__(a,b):return I(a.l+b.l,a.h+b.h,True)
 def __neg__(a):return I(-a.h,-a.l,True)
 def __sub__(a,b):return a+-b
 def __mul__(a,b):
  z=[p*q for p in (a.l,a.h) for q in (b.l,b.h)]
  return I(down(min(z),S),up(max(z),S),True)
 def div(a,b):
  assert b.l>0
  z=[Fraction(x*S,y) for x in (a.l,a.h) for y in (b.l,b.h)]
  return I(min(v.numerator//v.denominator for v in z),max(up(v.numerator,v.denominator) for v in z),True)
 def sq(a):
  b=a*a
  if a.l<=0<=a.h:b.l=0
  return b
 def sqrt(a):
  assert a.l>=0
  l=isqrt(a.l*S); h=isqrt(a.h*S)
  return I(l,h+(h*h<a.h*S),True)
 def encl(a,digits=7):
  t=10**digits
  return [down(a.l*t,S),up(a.h*t,S)]
def zz(a=0,b=0):return (a if isinstance(a,I) else I(a),b if isinstance(b,I) else I(b))
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def scale(x,t):
 if not isinstance(t,I):t=I(t)
 return tuple(a*t for a in x)
def cm(x,y):return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def norm(x):return x[0].sq()+x[1].sq()

# V0=0,V1=1 along the physical diameter path, up to a rigid motion or reflection.
p=[4,0,5,1,6,2,7,3,8]
c=(I(21)+I(2)*I(3).sqrt()).div(I(26))
v=zz(c,(I(1)-c.sq()).sqrt())
v2=cm(v,v);v3=cm(v2,v)
u=scale(add(add(scale(v3,-78),scale(v2,213)),add(scale(v,-189),zz(79))),Fraction(1,26))
z=[zz() for _ in range(9)]
e=zz(1)
for j in range(8):
 z[p[j+1]]=add(z[p[j]],e)
 e=scale(cm(e,u if j%2==0 else v),-1)
word="257887652578876267887567881234123121"
rs={}
for (i,j),k in zip(combinations(range(9),2),word):
 r=norm(sub(z[i],z[j]))
 if k in rs:
  assert min(r.h,rs[k].h)>=max(r.l,rs[k].l)
 else:rs[k]=r
assert all(rs[str(k)].h<rs[str(k+1)].l for k in range(1,8))
d2=rs["7"];lowest=rs["1"]
print("least squared length bracket (1e-7 units):",lowest.encl())
for i in range(9):
 j=(i+1)%9
 t=sub(z[j],z[i]);m=scale(add(z[j],z[i]),Fraction(1,2))
 q=((-t[1]),t[0])
 q=scale(q,(d2.div(norm(t))-I(Fraction(1,4))).sqrt())
 for sg in (-1,1):
  x=add(m,scale(q,sg))
  candidates=[(k,norm(sub(x,z[k]))) for k in range(9) if k not in (i,j)]
  if sg==1:
   k,r=min(candidates,key=lambda z:z[1].h)
   assert 0<r.l<=r.h<lowest.l
   cert="below hull minimum"
  else:
   k,r=max(candidates,key=lambda z:z[1].l)
   assert r.l>S
   cert="above diameter"
  print(i,j,sg,k,r.encl(),cert)
print("0 of 18 candidate intersections can be an additional site.")
