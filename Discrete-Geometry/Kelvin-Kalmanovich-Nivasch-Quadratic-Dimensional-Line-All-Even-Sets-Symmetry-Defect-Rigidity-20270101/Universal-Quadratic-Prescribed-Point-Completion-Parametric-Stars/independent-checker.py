from fractions import Fraction as F
from math import gcd,lcm
from functools import reduce
from itertools import product,combinations
def params(a):
 A=a/(a+2);Q=(a+1)/(a-1);C=2*a+1
 return A,Q,C
def slopes(a):
 A,Q,C=params(a);x=[a,a+1,A,Q,C];return set(x+[1/z for z in x])
def points(d):
 av=[F(k) for k in (11,37,101,307,1009,3001,10007,30011)[:d]]
 assert all(len(slopes(a))==10 for a in av)
 assert all(not (slopes(a)&slopes(b)) for a,b in combinations(av,2))
 def V(p):
  x=[F(0)]*d
  for i,y in p:x[i]=y
  return tuple(x)
 out={V([(i,F(1))]) for i in range(d)}
 for h,a in enumerate(av):
  A,Q,C=params(a)
  for j in range(d):
   mag=(C,1/a,1/(a+1),1/A,1/Q) if h==j else (C,1/C)
   for r,s in product(mag,(-1,1)):out.add(V([(j,s*r)]))
   if h!=j:
    for (v,w),s,t in product(((1/(a+1),a/(a+1)),(1/a,(a+1)/a)),(-1,1),(-1,1)):out.add(V([(h,s*v),(j,t*w)]))
 assert len(out)==12*d*d-d
 D=reduce(lcm,(x.denominator for p in out for x in p),1)
 return [tuple(int(x*D) for x in p) for p in out]
def direction(v):
 g=reduce(gcd,v,0)
 if next(x for x in v if x)<0:g=-g
 return tuple(x//g for x in v)
for d in [2,4,6]:
 p=points(d);groups={}
 for i,j in combinations(range(len(p)),2):groups.setdefault(direction(tuple(a-b for a,b in zip(p[i],p[j]))),[]).append((i,j))
 bad=0
 for edges in groups.values():
  par={};rank=0
  def find(i):
   par.setdefault(i,i)
   while i!=par[i]:par[i]=par[par[i]];i=par[i]
   return i
  for i,j in edges:
   a,b=find(i),find(j)
   if a!=b:par[a]=b;rank+=1
  bad+=(len(p)-rank)%2
 print(d,len(p),len(groups),sum(map(len,groups.values())),bad)
 assert not bad

import random
def rational_points(d):
 av=[F(k) for k in (11,37,101,307,1009,3001,10007,30011)[:d]]
 assert all(len(slopes(a))==10 for a in av) and all(not (slopes(a)&slopes(b)) for a,b in combinations(av,2))
 def V(p):
  x=[F(0)]*d
  for i,y in p:x[i]=y
  return tuple(x)
 T=set()
 for h,a in enumerate(av):
  A,Q,C=params(a)
  for j in range(d):
   mag=(C,1/a,1/(a+1),1/A,1/Q) if h==j else (C,1/C)
   for r,s in product(mag,(-1,1)):T.add(V([(j,s*r)]))
   if h!=j:
    for (v,w),s,t in product(((1/(a+1),a/(a+1)),(1/a,(a+1)/a)),(-1,1),(-1,1)):T.add(V([(h,s*v),(j,t*w)]))
 U={V([(i,F(1))]) for i in range(d)}
 return av,T,U
def complete(P,c):
 n=len(P);d=len(c);m=2*n;av,T,U=rational_points(m)
 fixed=[tuple(F(p[j]-c[j])/(2*av[n+i]+1) for j in range(d)) for i,p in enumerate(P)]
 rnd=random.Random(1234+n+d);free=[tuple(F(rnd.randrange(-10**9,10**9)) for j in range(d)) for i in range(n)]
 M=fixed+free
 def fmap(x):
  return tuple(sum(x[i]*M[i][j] for i in range(m))+c[j] for j in range(d))
 S=list(map(fmap,T|U))
 assert len(set(S))==len(S) and all(tuple(map(F,p)) in S for p in P)
 den=reduce(lcm,(x.denominator for p in S for x in p),1);p=[tuple(int(x*den) for x in v) for v in S]
 groups={}
 for i,j in combinations(range(len(p)),2):groups.setdefault(direction(tuple(x-y for x,y in zip(p[i],p[j]))),[]).append((i,j))
 bad=0
 for edges in groups.values():
  par={};rank=0
  def find(i):
   par.setdefault(i,i)
   while i!=par[i]:
    par[i]=par[par[i]];i=par[i]
   return i
  for i,j in edges:
   a,b=find(i),find(j)
   if a!=b:par[a]=b;rank+=1
  bad+=(len(p)-rank)%2
 print(n,d,len(p),len(groups),sum(map(len,groups.values())),bad,flush=True)
 assert not bad
complete([(0,0),(2,0)],(0,1))
complete([(0,0),(2,0),(7,0)],(0,1))
complete([(0,0,0),(2,0,0),(0,7,0)],(1,2,1))
