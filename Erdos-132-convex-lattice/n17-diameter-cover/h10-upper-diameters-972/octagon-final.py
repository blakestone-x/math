"""Exact outward-rounded occupancy test for the octagonal residual hull."""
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


from pathlib import Path
from itertools import combinations
from itertools import product
import json
def check(word,A):
 w=word
 R={(a,b):int(r) for (a,b),r in zip(combinations(range(10),2),w)}
 R.update({(b,a):v for (a,b),v in tuple(R.items())})
 R.update({(a,a):0 for a in range(10)})
 assert len(w)==45
 for d in range(1,5):
  assert len({R[a,A[(k+d)%8]] for k,a in enumerate(A)})==1
 i,j,k=(A[e] for e in (0,2,4))
 assert R[i,k]==8
 h=I(2).sqrt().div(I(4));a=I(Fraction(1,2))-h;b=I(Fraction(1,2))+h
 z=dict(zip(A,[zz(0,0),zz(a,-h),zz(Fraction(1,2),Fraction(-1,2)),
          zz(b,-h),zz(1,0),zz(b,h),zz(Fraction(1,2),Fraction(1,2)),zz(a,h)]))
 for x in sorted(set(range(10))-set(A)):
  h1,h2=next((q,r) for q,r in combinations(A,2) if R[x,q]==R[x,r]==8)
  t=sub(z[h2],z[h1]);mi=scale(add(z[h2],z[h1]),Fraction(1,2))
  off=scale((-t[1],t[0]),(I(1).div(norm(t))-I(Fraction(1,4))).sqrt())
  cand=[X for X in (add(mi,off),sub(mi,off)) if all(norm(sub(X,z[v])).l<=S for v in A)]
  assert len(cand)==1, (w,x,len(cand))
  z[x]=cand[0]
 q={0:I(0),8:I(1)}
 for (a,b) in combinations(range(10),2):
  s=R[a,b];d=norm(sub(z[a],z[b]))
  if s not in q:q[s]=d
  assert max(d.l,q[s].l)<=min(d.h,q[s].h)
 if word=="135886531247887422478874245787234781247135242":
  assert q[6].l>q[7].h
  print(word,"reversed ranks 6 and 7:",q[6].encl(),q[7].encl())
  return
 assert all(q[k].h<q[k+1].l for k in range(8))
 def meet(a,b):return max(a.l,b.l)<=min(a.h,b.h)
 known={(R[h,i],R[h,k],R[h,j]) for h in range(10)}
 out=[];reasons=[0]*11
 for g in product(range(1,9),repeat=3):
  if g in known: reasons[10]+=1;continue
  a,b,c=(q[x] for x in g)
  x=(a-b+I(1)).div(I(2))
  y=c-a+x-I(Fraction(1,2))
  X=zz(x,y); fail=0
  if any(not meet(norm(sub(X,z[h])),q[r]) for h,r in zip((i,k,j),g)):
   reasons[0]+=1;continue
  for h in range(10):
   D0=norm(sub(X,z[h]))
   if not any(meet(D0,opt) for opt in q.values()):
    reasons[h]+=1;fail=1;break
  if not fail:out.append((g,tuple(t.encl() for t in X)))
 print(word,'rank intervals in units 1e-7:',[q[k].encl() for k in range(1,9)])
 assert not out and sum(reasons)==8**3
 print('All 512 positive-rank triples either force a known point or violate an exact interval; no additional site.')

check("257887652257888752567887245678124571346125142", [0,1,2,3,4,6,8,9])
check("135886531247887422478874245787234781247135242", [1,2,3,4,5,7,8,9])
check("247887432247887642467887234788124671356234121",[0,1,2,3,4,6,7,9])
