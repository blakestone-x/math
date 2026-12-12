"""Six hull vertices, five hull d-pairs, four diameters. SymPy 1.14."""
import sympy as S
x,y=S.symbols('x y')
k=x*x+3*y*y
p=k+1-2*x
q=k+1-x-3*y
g=k-1
f=S.factor(k*p*q-g*g)

from itertools import combinations
from collections import defaultdict
def dist(P,Q):
    return ((P[0]-Q[0])**2+3*(P[1]-Q[1])**2)
def hull(x,y):
    k=x*x+3*y*y
    p=k+1-2*x
    q=k+1-x-3*y
    g=k-1
    h=S.Rational(1,2)
    return [(S.Integer(1),S.Integer(0)),(x,y),(h,h),(g*(x-1)/p,g*y/p),(S.Integer(0),S.Integer(0)),(g*(x-h)/q,g*(y-h)/q)]
from sympy.polys.fields import field
K,X0,Y0=field('x,y',S.QQ)
H=[(K(u),K(v)) for u,v in hull(X0,Y0)]
sides=[dist(H[i],H[(i+1)%6]) for i in range(6)]

def junction(j):
   a,b=H[j]
   c,d=H[(j+1)%6]
   P,Q=(a+c)/2,(b+d)/2
   M,N=3*(b-d),c-a
   r=(1/sides[j]-S.Rational(1,4))/3
   L=[(z,0) for z in sides]
   for i,(u,v) in enumerate(H):
       if i not in (j,(j+1)%6):
           L.append(((dist((P,Q),(u,v))+1-sides[j]/4),(2*(P-u)*M+6*(Q-v)*N)))
   return L,r
def rank(edges):
   a=list(range(10))
   for i,j in edges:
      r=a[i]
      a=[a[j] if t==r else t for t in a]
   return 10-len(set(a))
def equations(j):
   L,r=junction(j)
   out=defaultdict(set)
   for i,b in combinations(range(10),2):
      u=(L[i][0]-L[b][0]);v=(L[i][1]-L[b][1])
      n=(u*u-r*v*v if v else u).numer.as_expr()
      if n==0: out[0].add((i,b));continue
      for poly,e in S.factor_list(n,x,y)[1]:
         out[poly].add((i,b))
   return out
from functools import lru_cache
@lru_cache(None)
def result(poly,z):
   w=y if z==x else x
   R=S.Poly(S.resultant(f,poly,w),z)
   assert not R.is_zero
   return [t for t,_ in R.factor_list()[1]]
def filtered(eq,z):
   ident=eq.get(0,set())
   assert rank(ident)<3
   sets=defaultdict(set)
   for poly,E in eq.items():
      if poly:
         for t in result(poly,z):sets[t]|=E
   cand={t for t,E in sets.items() if rank(E|ident)>=3}
   print(str(z),'projected / rank-qualified factors and qualified degree sum:',len(sets),len(cand),sum(p.degree() for p in cand))
   return cand
from math import isqrt
class Box:
 def __init__(self,l,h=None):
  self.l=S.Rational(l)
  self.h=S.Rational(l if h is None else h)
  assert self.l<=self.h
 def __add__(self,b):
  b=box(b)
  return Box(self.l+b.l,self.h+b.h)
 __radd__=__add__
 def __neg__(self):return Box(-self.h,-self.l)
 def __sub__(self,b):return self+-box(b)
 def __rsub__(self,b):return box(b)+-self
 def __mul__(self,b):
  b=box(b)
  u=[a*v for a in (self.l,self.h) for v in (b.l,b.h)]
  return Box(min(u),max(u))
 __rmul__=__mul__
 def __truediv__(self,b):
  b=box(b)
  assert b.l*b.h>0
  return self*Box(1/b.h,1/b.l)
 def __rtruediv__(self,b):return box(b)/self
 def __pow__(self,n):
  a=Box(1)
  for _ in range(n):a=a*self
  return a
 def sqrt(self):
  assert self.l>=0
  u=10**25
  return Box(S.Rational(isqrt(int(self.l*u*u)),u),S.Rational(1+isqrt(int(self.h*u*u)),u))
def box(b):return b if isinstance(b,Box) else Box(b)

def d2(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
def count(X):
    end=None;n=0
    for a in sorted(X,key=lambda s:s.h):
        if end is None or a.l>end:
            n+=1;end=a.h
    return n
def unit(A,C,side):
    r=(1/d2(A,C)-Box(1)/4).sqrt()*side
    return (A[0]+C[0])/2-r*(C[1]-A[1]),(A[1]+C[1])/2+r*(C[0]-A[0])

def projected(eq,z):
   return [Box(a,b) for t in filtered(eq,z) for (a,b),m in t.intervals(inf=0,sup=2,eps=S.Rational(1,10**35))]
def possible(X,Y,j):
   k=X*X+3*Y*Y
   p=k+1-2*X
   q=k+1-X-3*Y
   W=k*p*q-(k-1)**2
   if W.l>0 or W.h<0:return
   if X.h<=0 or Y.h<=0 or (X-Y).h<=0 or k.h<=1 or p.l>=1 or q.l>=1:return
   H=[(box(u),box(v)*Box(3).sqrt()) for u,v in hull(X,Y)]
   L=[d2(H[i],H[(i+1)%6]) for i in range(6)]
   if any(u.l>=1 for u in L):return
   def turn(A,C,E):
      return (C[0]-A[0])*(E[1]-A[1])-(C[1]-A[1])*(E[0]-A[0])
   if any(turn(A,C,E).h<=0 for A,C,E in combinations(H,3)):return
   J=[unit(H[i],H[(i+1)%6],1) for i in range(6)]
   R=[[d2(J[i],H[m]) for m in range(6) if m not in (i,(i+1)%6)] for i in range(6)]
   if any(u.l>=1 for u in R[j]) or count(L+R[j])>7:return
   firsts.append(j)
   for i in range(6):
      if i==j:continue
      known=L+R[j]+R[i]+[d2(J[i],J[j])]
      if any(z.l>=1 for z in known) or count(known)>7:continue
      pairs.append((j,i))
      extra(H,known,i,j)
def extra(H,known,i,j):
   base=[]
   for a in sorted(known,key=lambda s:s.h):
      if not base or a.l>base[-1].h:
          base.append(a)
   assert len(base)==7
   A=H[next(u for u in range(6) if u not in (i,(i+1)%6,j,(j+1)%6))]
   C,E=[P for P in H if P is not A][:2]
   m,h=C[0]-A[0],C[1]-A[1]
   q,s=E[0]-A[0],E[1]-A[1]
   det=m*s-q*h
   palette=base+[Box(1)]
   n=0
   for a in palette:
      for b in palette:
         u=(1+d2(A,C)-a)/2
         v=(1+d2(A,E)-b)/2
         Q=A[0]+(u*s-v*h)/det,A[1]+(v*m-u*q)/det
         ds=d2(A,Q)
         if ds.l>1 or ds.h<1:continue
         if any(all(t.l>r.h or t.h<r.l for r in palette) for t in (d2(P,Q) for P in H)):continue
         n+=1
   print('pair',j,i,'additional spokes surviving 64 assignments:',n)
   assert n==0
firsts=[]; pairs=[]
def full():
   for j in (0,2,3):
      eq=equations(j)
      print('J',j)
      xs,ys=projected(eq,x),projected(eq,y)
      print('isolating boxes in [0,2]^2:',len(xs),'x',len(ys))
      for X in sorted(xs,key=lambda b:b.l):
         for Y in sorted(ys,key=lambda b:b.l): possible(X,Y,j)
      print('one-junction boxes:',firsts.count(j))
   assert firsts==[0]*3+[2]+[3]*4
   assert pairs==[(0,1),(3,4)]
   print('all two-junction boxes excluded')
full()

