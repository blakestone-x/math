#!/usr/bin/env python3
"""Exact square third-window local interval-cell obstruction."""
from itertools import combinations
from fractions import Fraction as F
from math import gcd, factorial
def N(a,b):return a*a+b*b
GRID=[(a,b) for a in range(-5,7) for b in range(-5,7)]
def scan(Rmax,threshold):
 C=set()
 def add(x,y,z,p):
  if z<0:x,y,z=-x,-y,-z
  if not(0<=x<z and 0<=y<z):return
  g=gcd(gcd(x,y),z);x,y,z=x//g,y//g,z//g
  r=N(x-z*p[0],y-z*p[1])
  if F(r,z*z)<=Rmax:C.add((x,y,z,r))
 for p in GRID:add(*p,1,p)
 for p,q in combinations(GRID,2):add(p[0]+q[0],p[1]+q[1],2,p)
 for p,q,r in combinations(GRID,3):
  dx,dy=2*(q[0]-p[0]),2*(q[1]-p[1]);ex,ey=2*(r[0]-p[0]),2*(r[1]-p[1])
  U,V=N(*q)-N(*p),N(*r)-N(*p)
  det=dx*ey-dy*ex
  if det:add(U*ey-dy*V,dx*V-U*ex,det,p)
 hi=[]
 for x,y,z,r in C:
  cnt=sum(N(x-z*a,y-z*b)<=r for a,b in GRID)
  if cnt>=threshold:hi.append((x,y,z,r,cnt))
 return len(C),sorted(hi)

assert scan(F(10104,1000),35)==(393,[(0,0,1,10,37)])
assert scan(F(10393,1000),36)==(451,[(0,0,1,10,37)])
assert scan(F(10681,1000),37)==(479,[(0,0,1,10,37)])
def coslower(deg):
 x=F(deg)*F(355,113)/180
 return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(6))
for u,v,c,ang in [(F(7512,1000),F(7512,1000),F(6467,10000),F(497,10)),
                  (F(7512,1000),F(6874,1000),F(6197,10000),F(517,10)),
                  (F(6874,1000),F(6874,1000),F(5919,10000),F(537,10)),
                  (F(7512,1000),F(7512,1000),F(7,10),F(45))]:
 assert coslower(ang)>c
 assert max(x*x+y*y-2*c*x*y for x in [F(626,100),u] for y in [F(626,100),v])<40
from math import isqrt
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import time
P=[(x,y) for x in range(-5,6) for y in range(-5,6) if 12<x*x+y*y<=18]
def check(A,B,S,D):
 R=(B*D*D).numerator//(B*D*D).denominator
 L=(S*S*D*D);L=-(-L.numerator//L.denominator)
 sep=4*A*D*D;sep=-(-sep.numerator//sep.denominator)
 dlim=isqrt(R)+2
 dom=[]
 for x,y in P:
  Q=set()
  for i in range(x*D-dlim,x*D+dlim+1):
   dx=max(i-x*D,x*D-i-1,0);u=max(abs(i),abs(i+1))
   for j in range(y*D-dlim,y*D+dlim+1):
    dy=max(j-y*D,y*D-j-1,0);v=max(abs(j),abs(j+1))
    if dx*dx+dy*dy<=R and u*u+v*v>=L: Q.add((i,j))
  dom.append(frozenset(Q))
 E=[{j for j in range(len(P)) if i!=j and not dom[i]&dom[j]} for i in range(len(P))]
 def compat(a,b):return (abs(a[0]-b[0])+1)**2+(abs(a[1]-b[1])+1)**2>=sep
 def propagate(G):
  G=[set(g) for g in G]
  changed=True
  while changed:
   changed=False
   for i in range(len(G)):
    for j in range(len(G)):
     if i==j:continue
     # Quick bounding box support: maximum dist over bounding rectangle can prune.
     if not G[j]:return None
     xl=min(x for x,y in G[j]);xh=max(x for x,y in G[j]);yl=min(y for x,y in G[j]);yh=max(y for x,y in G[j])
     g={x for x in G[i] if (max(abs(x[0]-xl),abs(x[0]-xh))+1)**2+(max(abs(x[1]-yl),abs(x[1]-yh))+1)**2>=sep}
     if not g:return None
     # exact arc consistency only when both small; box check remains safe
     if len(g)*len(G[j])<50000:
      g={x for x in g if any(compat(x,y)for y in G[j])}
      if not g:return None
     if len(g)<len(G[i]):G[i]=g;changed=True
  return G
 col=[-1]*len(P);nodes=0;leaves=0
 def rec(G,n):
  nonlocal nodes,leaves
  nodes+=1
  if n==len(P):
   leaves+=1
   def place(G):
    if not G:return []
    i=min(range(len(G)),key=lambda k:len(G[k]))
    for x in G[i]:
     J=[{y for y in g if compat(x,y)}for k,g in enumerate(G) if k!=i]
     if all(J):
      q=place(J)
      if q is not None:return [x]+q
    return None
   return place(G)
  i=max((i for i,c in enumerate(col) if c<0),key=lambda i:(len(set(col[j] for j in E[i] if col[j]>=0)),len(E[i])))
  used=set(col[j]for j in E[i] if col[j]>=0)
  for c in range(min(6,len(G)+1)):
   if c in used:continue
   J=[set(g)for g in G]
   if c==len(G):J.append(dom[i])
   else:J[c]&=dom[i]
   if not J[c]:continue
   J=propagate(J)
   if J is not None:
    col[i]=c
    q=rec(J,n+1)
    if q is not None:return q
    col[i]=-1
  return None
 t=time.time();sol=rec([],0);print(A,B,S,D,'nodes',nodes,'leaves',leaves,'sol',sol,'time',round(time.time()-t,3),flush=True)
 return sol
def lowroot(A):
 return F(isqrt((A*10**8).numerator//(A*10**8).denominator),10000)
def bands(step,D):
 # conservative split at threshold rational lower bounds:
 # k>=36 if R²>35/(2√3)<10.104, k>=37 if R²>36/(2√3)<10.393.
 lower=F(10)
 while lower<F(10681,1000):
  upper=min(lower+step,F(10681,1000))
  den=F(2) if lower<F(10104,1000) else F(447,100) if lower<F(10393,1000) else F(565,100)
  S=2*lowroot(lower)-(upper-10)/den
  S=F((S*1000).numerator//(S*1000).denominator,1000)
  assert check(lower,upper,S,D) is None
  lower=upper

print('MEB and angular checks PASS')
bands(F(2,100),20)
print('All 35 radius-squared bands excluded by exact box search.')
