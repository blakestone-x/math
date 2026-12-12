"""Matching, all six step-two marks. Run Python 3 with assertions."""
from math import isqrt
S=2**40
class I:
 def __init__(self,l,r):
  assert l<=r
  self.l,self.r=l,r
 def __add__(x,y):
  return I(x.l+y.l,x.r+y.r)
 def __sub__(x,y):
  return I(x.l-y.r,x.r-y.l)
 def __mul__(x,y):
  v=[a*b for a in (x.l,x.r) for b in (y.l,y.r)]
  return I(min(v)//S,-(-max(v)//S))
 def rt(x):
  assert x.r>=0
  return I(isqrt(max(0,x.l)*S),1+isqrt(x.r*S))
def const(a,b=1):return I(a*S//b,-(-a*S//b))
one,two,three,half,r2=const(1),const(2),const(3),const(1,2),const(1,3)
r=r2.rt();g=three.rt()
def check(t):
 c=(one-t*t).rt()
 s=(g*c-t)*half
 b=(c+g*t)*half
 D=r*(g*c+t)
 if (D*D).l*100>=133*S:return 1
 L=[]
 def ring(x,y):
  w=(one-r2*x*x).rt()-r*y
  L.append(three*w*w)
  L.append(two*two*r2*x*x)
  for z in [y+g*x,y-g*x]: L.append(r2+w*w-r*w*z)
  return w
 u=ring(t,c);v=ring(s,b)
 L.append((u+v)*(u+v));L.append(u*u+v*v-u*v)
 if any(a.r*16384<S for a in L):return 2
 top=-1;n=0
 for a in sorted(L,key=lambda q:q.r):
  if a.l>top:
   n+=1;top=a.r
 if n>=8:return 3
 return 0
ct=[0]*4
def go(t,dep=0):
 k=check(t)
 if k or dep==24:
  ct[k]+=1
  return
 m=(t.l+t.r)//2
 go(I(t.l,m),dep+1);go(I(m,t.r),dep+1)
go(I(S//256,S//2))
print("diameter",ct[1],"minimum",ct[2],"rank",ct[3],"open",ct[0])
assert not ct[0]
