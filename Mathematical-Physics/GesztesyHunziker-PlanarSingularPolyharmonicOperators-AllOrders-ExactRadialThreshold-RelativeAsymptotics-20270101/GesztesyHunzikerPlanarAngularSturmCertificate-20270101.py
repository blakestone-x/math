import sympy as s
from functools import lru_cache
from math import prod
X=s.Symbol('X')
@lru_cache(None)
def polys(m,l):
 D=[(2*l+4*j-2*m-2)**2-4*m*m for j in range(1,m+1)]
 r=s.Poly(1,X,domain=s.ZZ);i=s.Poly(0,X,domain=s.ZZ);x=s.Poly(X,X)
 for dj in D:
  r,i=r*(x+dj)-4*m*x*i,4*m*r+i*(x+dj)
 while i.degree()>0 and i.eval(0)==0:i=i.exquo(x)
 return D,r,i
def mag(D,m,x):
 return prod((x+d)**2+16*m*m*x for d in D)
cnt=0
for m in range(1,16):
 D,r,i=polys(m,0)
 if m==1:low=mag(D,m,s.Integer(0))
 else:
  roots=[(a,b) for (a,b),k in i.intervals(eps=s.Rational(1,10**6),inf=0) if b>0]
  assert roots
  a,b=max(roots,key=lambda ab:ab[1]);assert a>0
  # Sturm independent of interval algorithm: root at/above a and no positive intervals above b.
  assert i.count_roots(a,s.oo)>=1 and i.count_roots(b+1,s.oo)==0
  low=mag(D,m,a)
 nroots=0
 for l in range(1,4*m+1):
  D,r,i=polys(m,l)
  # Include y=0 when product is negative, irrespective of positive imaginary roots.
  if r.eval(0)<0: assert mag(D,m,s.Integer(0))<low
  n=i.count_roots(0,s.oo)
  if not n:continue
  nroots+=1
  assert mag(D,m,0)<low
  a=0;b=1
  while mag(D,m,b)<low:a,b=b,2*b
  while b-a>1:
   mid=(a+b)//2
   if mag(D,m,mid)<low:a=mid
   else:b=mid
  assert mag(D,m,a)<low
  assert i.count_roots(a,s.oo)==0,(m,l,a,b)
 print(m,nroots,"PASS",flush=True)
 cnt+=4*m
print("PASS",cnt,"exact angular cases via Sturm bounds and rational products",flush=True)
